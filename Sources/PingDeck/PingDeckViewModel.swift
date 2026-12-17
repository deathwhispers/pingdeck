import Foundation
import SwiftUI
import PingCore

/// 表格中的一行
public typealias PingTableRow = TargetRow
public struct TargetRow: Identifiable, Sendable {
    public let id: UUID
    public let target: PingTarget
    public let stats: PingStats

    public init(id: UUID, target: PingTarget, stats: PingStats) {
        self.id = id
        self.target = target
        self.stats = stats
    }
}

/// 分组筛选胶囊的数据
public struct GroupSummary: Identifiable, Sendable {
    public var id: String { name }
    /// 分组名；空字符串代表默认分组
    public let name: String
    public let count: Int
    public let color: GroupColor?

    public init(name: String, count: Int, color: GroupColor?) {
        self.name = name
        self.count = count
        self.color = color
    }
}

/// 分组折叠分段
public struct TargetGroupSection: Identifiable, Sendable {    public var id: String { groupName }
    public let groupName: String // 空字符串对应未分组/默认分组
    public let rows: [PingTableRow]
    public let aliveCount: Int
    public let problemCount: Int
    public let totalCount: Int
    public let isCollapsed: Bool

    public init(
        groupName: String,
        rows: [PingTableRow],
        aliveCount: Int,
        problemCount: Int,
        totalCount: Int,
        isCollapsed: Bool
    ) {
        self.groupName = groupName
        self.rows = rows
        self.aliveCount = aliveCount
        self.problemCount = problemCount
        self.totalCount = totalCount
        self.isCollapsed = isCollapsed
    }
}

/// 表格排序：字段 + 方向
struct SortSpec: Equatable {
    enum Field: String, CaseIterable {
        case target
        case group
        case status
        case last
        case average
        case minimum
        case maximum
        case loss
        case lastResponse
        case enabled
    }

    var field: Field
    var ascending: Bool

    static let `default` = SortSpec(field: .target, ascending: true)
}

/// 当前要呈现的弹窗
///
/// 只用一个 sheet 承载弹窗，避免多个 `.sheet` 修饰符挂在同一视图上互相抢占。
enum AppSheet: Identifiable {
    case addTargets
    case lanScan
    case settings

    var id: String {
        switch self {
        case .addTargets: return "addTargets"
        case .lanScan: return "lanScan"
        case .settings: return "settings"
        }
    }
}

struct AppAlert: Identifiable {
    let id = UUID()
    let title: String
    let message: String
}

/// 批量导入时的处理方式
enum ImportMode {
    /// 保留现有目标，追加新目标
    case append
    /// 丢弃现有目标，用导入内容整体替换
    case replace
}

final class PingDeckViewModel: ObservableObject {
    @Published private(set) var targets: [PingTarget] = []
    @Published private(set) var stats: [UUID: PingStats] = [:]
    /// 每个目标最近 200 条探测样本，仅内存保留
    @Published private(set) var samples: [UUID: [PingSample]] = [:]
    /// 分组名到颜色的映射；空分组名（默认分组）不参与
    @Published private(set) var groupColors: [String: GroupColor] = [:]
    @Published private(set) var isRunning = false
    @Published var selection: Set<UUID> = [] {
        didSet {
            if selection.count != 1 {
                detailExpanded = false
            }
        }
    }
    /// 底部明细面板是否展开
    @Published var detailExpanded = false
    /// 清空全部目标前的确认弹窗
    @Published var confirmingClearAllTargets = false
    @Published var sheet: AppSheet?
    @Published var alert: AppAlert?
    /// 本机可扫描的 IPv4 网卡
    @Published private(set) var lanScanInterfaces: [LANInterface] = []
    /// 当前扫描结果，按 IP 升序
    @Published private(set) var lanScanHosts: [LANHost] = []
    @Published private(set) var lanScanProgress: LANScanProgress?
    @Published private(set) var isLANScanning = false
    @Published var sort: SortSpec = .default {
        didSet { rowsCache = nil }
    }
    @Published public var selectedGroupFilter: String? = nil
    @Published public var isGroupedView: Bool = false
    @Published public var collapsedGroups: Set<String> = []
    @Published var settings: PingSettings = .default {
        didSet {
            guard settings != oldValue else { return }
            engine.updateSettings(Self.engineSettings(from: settings))
            scheduleSave()
        }
    }

    private let engine = PingEngine()
    private let lanScanner = LANScanner()
    /// 扫描结果中 IP 到数组下标的映射，避免每个结果都线性查找
    private var lanHostIndex: [String: Int] = [:]
    private let store: ConfigStoring
    private let languageDefaults: UserDefaults
    private let relaunch: () -> Void
    private var pendingStats: [UUID: PingStats] = [:]
    private var pendingSamples: [UUID: [PingSample]] = [:]
    private var pendingLANHosts: [String: LANHost] = [:]
    private var rowsCache: [TargetRow]?
    private var flushTimer: Timer?
    private var saveTimer: Timer?
    private var lanHostFlushTimer: Timer?
    static let sampleLimit = 200
    private lazy var timeFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "zh_CN")
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        return formatter
    }()

    init(
        configuration: AppConfiguration? = nil,
        store: ConfigStoring = FileConfigStore(),
        languageDefaults: UserDefaults = .standard,
        relaunch: @escaping () -> Void = AppRelauncher.relaunch
    ) {
        self.store = store
        self.languageDefaults = languageDefaults
        self.relaunch = relaunch
        let configuration = configuration ?? store.load()
        targets = configuration.targets
        settings = configuration.settings
        groupColors = configuration.groupColors
        engine.setTargets(targets)

        engine.onStats = { [weak self] id, value in
            DispatchQueue.main.async {
                self?.enqueue(id: id, stats: value)
            }
        }
        engine.onSample = { [weak self] id, sample in
            DispatchQueue.main.async {
                self?.enqueueSample(id: id, sample: sample)
            }
        }
        engine.onError = { [weak self] issue in
            DispatchQueue.main.async {
                self?.alert = AppAlert(
                    title: String(localized: L10n.alertErrorTitle),
                    message: issue.message
                )
            }
        }
        engine.updateSettings(Self.engineSettings(from: settings))

        lanScanner.onHost = { [weak self] host in
            DispatchQueue.main.async {
                self?.applyLANHost(host)
            }
        }
        lanScanner.onProgress = { [weak self] progress in
            DispatchQueue.main.async {
                self?.lanScanProgress = progress
            }
        }
        lanScanner.onFinish = { [weak self] in
            DispatchQueue.main.async {
                self?.flushLANHosts()
                self?.isLANScanning = false
            }
        }
    }

    convenience init(configStore: ConfigStoring) {
        self.init(configuration: nil, store: configStore)
    }

    deinit {
        flushTimer?.invalidate()
        saveTimer?.invalidate()
        lanHostFlushTimer?.invalidate()
    }

    // MARK: - 派生数据

    var rows: [TargetRow] {
        if let cached = rowsCache { return cached }
        let list = targets.map { TargetRow(id: $0.id, target: $0, stats: stats[$0.id] ?? PingStats()) }
            .sorted(by: compareRows)
        rowsCache = list
        return list
    }

    public var filteredRows: [PingTableRow] {
        guard let filter = selectedGroupFilter else {
            return rows
        }
        return rows.filter { $0.target.group == filter }
    }

    public var availableGroups: [String] {
        let groups = targets.map(\.group).filter { !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
        return Array(Set(groups)).sorted()
    }

    /// 顶部筛选胶囊使用的分组摘要：具名分组按名称排序，默认分组排在最后
    public var groupSummaries: [GroupSummary] {
        var counts: [String: Int] = [:]
        for target in targets {
            counts[target.group, default: 0] += 1
        }
        let named = counts.keys.filter { !$0.isEmpty }.sorted()
        let ordered = counts.keys.contains("") ? named + [""] : named
        return ordered.map { name in
            GroupSummary(
                name: name,
                count: counts[name] ?? 0,
                color: groupColor(for: name)
            )
        }
    }

    /// 分组颜色；默认分组或未设置时返回 nil
    func groupColor(for group: String) -> GroupColor? {
        guard !group.isEmpty else { return nil }
        return groupColors[group]
    }

    /// 设置或清除分组颜色；空分组名忽略，nil 表示清除
    func setGroupColor(_ color: GroupColor?, for group: String) {
        guard !group.isEmpty else { return }
        if let color {
            guard groupColors[group] != color else { return }
            groupColors[group] = color
        } else {
            guard groupColors[group] != nil else { return }
            groupColors.removeValue(forKey: group)
        }
        scheduleSave()
    }

    public var groupedSections: [TargetGroupSection] {
        var groupedRows: [String: [PingTableRow]] = [:]
        for row in filteredRows {
            groupedRows[row.target.group, default: []].append(row)
        }

        if groupedRows.isEmpty {
            return []
        }

        let namedKeys = groupedRows.keys.filter { !$0.isEmpty }.sorted()
        var resultKeys = namedKeys
        if groupedRows.keys.contains("") {
            resultKeys.append("")
        }

        return resultKeys.map { name in
            let groupRows = groupedRows[name] ?? []
            let alive = groupRows.filter { $0.stats.status == .alive }.count
            let problem = groupRows.filter {
                $0.stats.status == .timeout || $0.stats.status == .unreachable || $0.stats.status == .error
            }.count
            let total = groupRows.count
            let isCollapsed = collapsedGroups.contains(name)
            return TargetGroupSection(
                groupName: name,
                rows: groupRows,
                aliveCount: alive,
                problemCount: problem,
                totalCount: total,
                isCollapsed: isCollapsed
            )
        }
    }

    public func toggleGroupCollapse(_ groupName: String) {
        if collapsedGroups.contains(groupName) {
            collapsedGroups.remove(groupName)
        } else {
            collapsedGroups.insert(groupName)
        }
    }

    public func collapseAllGroups() {
        collapsedGroups.formUnion(targets.map(\.group))
    }

    public func expandAllGroups() {
        collapsedGroups.removeAll()
    }

    /// 按当前排序规则比较两行
    private func compareRows(_ left: TargetRow, _ right: TargetRow) -> Bool {
        let ordering: ComparisonResult
        switch sort.field {
        case .target:
            ordering = left.target.host.localizedStandardCompare(right.target.host)
        case .group:
            ordering = left.target.group.localizedStandardCompare(right.target.group)
        case .status:
            ordering = ordered(left.stats.status.sortRank, right.stats.status.sortRank)
        case .last:
            ordering = ordered(left.stats.lastLatency, right.stats.lastLatency)
        case .average:
            ordering = ordered(left.stats.averageLatency, right.stats.averageLatency)
        case .minimum:
            ordering = ordered(left.stats.minLatency, right.stats.minLatency)
        case .maximum:
            ordering = ordered(left.stats.maxLatency, right.stats.maxLatency)
        case .loss:
            ordering = ordered(left.stats.lossRate, right.stats.lossRate)
        case .lastResponse:
            ordering = ordered(left.stats.lastResponseAt, right.stats.lastResponseAt)
        case .enabled:
            ordering = ordered(left.target.enabled ? 1 : 0, right.target.enabled ? 1 : 0)
        }

        if ordering == .orderedSame {
            return left.target.host.localizedStandardCompare(right.target.host) == .orderedAscending
        }
        return sort.ascending ? ordering == .orderedAscending : ordering == .orderedDescending
    }

    /// 空值一律排在后面，不随升降序翻转
    private func ordered<T: Comparable>(_ left: T?, _ right: T?) -> ComparisonResult {
        switch (left, right) {
        case (nil, nil): return .orderedSame
        case (nil, _): return .orderedDescending
        case (_, nil): return .orderedAscending
        case let (left?, right?):
            if left == right { return .orderedSame }
            return left < right ? .orderedAscending : .orderedDescending
        }
    }

    var aliveCount: Int {
        rows.filter { $0.stats.status == .alive }.count
    }

    /// 启用的目标数量
    var enabledTargetCount: Int {
        targets.filter { $0.enabled }.count
    }

    /// 超出并发上限、需要排队的目标数量
    var queuedTargetCount: Int {
        max(0, enabledTargetCount - settings.maxConcurrent)
    }

    var problemCount: Int {
        rows.filter { $0.stats.status == .timeout || $0.stats.status == .unreachable || $0.stats.status == .error }.count
    }

    /// 所有在线目标的平均延迟（毫秒），无在线目标时为 nil
    var averageAliveLatency: Double? {
        let aliveRows = rows.filter { $0.stats.status == .alive }
        let validRtts = aliveRows.compactMap { $0.stats.averageLatency ?? $0.stats.lastLatency }
        guard !validRtts.isEmpty else { return nil }
        return validRtts.reduce(0, +) / Double(validRtts.count)
    }

    /// 状态异常（超时、不可达、错误）的前 5 个目标
    var recentProblemRows: [PingTableRow] {
        rows.filter { row in
            row.stats.status == .timeout || row.stats.status == .unreachable || row.stats.status == .error
        }
        .sorted { $0.stats.status.sortRank < $1.stats.status.sortRank }
        .prefix(5)
        .map { $0 }
    }

    /// 菜单栏标题显示文本（例如 "在线 42  离线 3"）
    var menuBarTitle: String {
        String(localized: L10n.menuBarSummary(aliveCount, problemCount))
    }

    var totalSent: Int {
        rows.reduce(0) { $0 + $1.stats.sent }
    }

    func formattedTime(_ date: Date?) -> String {
        guard let date else { return "-" }
        return timeFormatter.string(from: date)
    }

    // MARK: - 目标管理

    /// 添加单个目标或网段；网段会展开为多个目标并返回解析结果
    @discardableResult
    public func addTargets(
        host: String,
        note: String,
        enabled: Bool,
        group: String = ""
    ) -> BulkImportParser.Result {
        let result = BulkImportParser.parse(
            host: host,
            note: note,
            group: group,
            existing: Set(targets.map { $0.host.lowercased() })
        )
        guard !result.entries.isEmpty else { return result }

        var updated = targets
        for entry in result.entries {
            updated.append(PingTarget(
                host: entry.host,
                note: entry.note,
                enabled: enabled,
                group: entry.group
            ))
        }
        applyTargets(updated)
        return result
    }

    public func addTarget(
        host: String,
        note: String = "",
        enabled: Bool = true,
        group: String = ""
    ) {
        addTargets(host: host, note: note, enabled: enabled, group: group)
    }

    public func updateTarget(
        id: UUID,
        host: String,
        note: String,
        enabled: Bool,
        group: String = ""
    ) {
        var updated = targets
        guard let index = updated.firstIndex(where: { $0.id == id }) else { return }
        updated[index].host = host
        updated[index].note = note
        updated[index].enabled = enabled
        updated[index].group = group
        applyTargets(updated)
    }

    public func updateTarget(_ target: PingTarget) {
        var updated = targets
        guard let index = updated.firstIndex(where: { $0.id == target.id }) else { return }
        updated[index] = target
        applyTargets(updated)
    }

    func removeTargets(ids: Set<UUID>) {
        let updated = targets.filter { !ids.contains($0.id) }
        selection.formIntersection(Set(updated.map { $0.id }))
        applyTargets(updated)
    }

    /// 清空全部目标（与「清空结果」不同：这里连目标本身也删掉）
    func clearAllTargets() {
        clearSelection()
        applyTargets([])
        stats = [:]
        rowsCache = nil
    }

    func setEnabled(id: UUID, enabled: Bool) {
        var updated = targets
        guard let index = updated.firstIndex(where: { $0.id == id }) else { return }
        updated[index].enabled = enabled
        applyTargets(updated)
    }

    private func applyTargets(_ updated: [PingTarget]) {
        targets = updated
        rowsCache = nil
        let validIDs = Set(updated.map(\.id))
        samples = samples.filter { validIDs.contains($0.key) }
        pendingSamples = pendingSamples.filter { validIDs.contains($0.key) }
        if let filter = selectedGroupFilter,
           !updated.contains(where: { $0.group == filter }) {
            selectedGroupFilter = nil
        }
        engine.setTargets(updated)
        scheduleSave()
    }

    // MARK: - 选中状态

    /// 选中由 List 的原生语义维护（点击 / ⌘ 点击 / ⇧ 点击），这里只提供全选与清空
    func selectAll() {
        selection = Set(targets.map { $0.id })
    }

    func clearSelection() {
        selection.removeAll()
    }

    /// 当前明细面板对应的目标；仅在恰好选中一个目标时存在
    var detailRow: PingTableRow? {
        guard selection.count == 1, let id = selection.first else { return nil }
        return rows.first { $0.id == id }
    }

    func samples(for id: UUID) -> [PingSample] {
        samples[id] ?? []
    }

    func toggleDetailExpanded() {
        detailExpanded.toggle()
    }

    /// 双击表格行：选中该目标并直接展开明细面板
    func showDetail(for id: UUID) {
        selection = [id]
        detailExpanded = true
    }

    func clearSamples(for id: UUID) {
        samples[id] = []
        pendingSamples[id] = []
    }

    /// 导出全部目标（不受选中影响）
    var allEntries: [ExportEntry] {
        rows.map { ExportEntry(target: $0.target, stats: $0.stats) }
    }

    /// 只导出选中的目标
    var selectedEntries: [ExportEntry] {
        rows.filter { selection.contains($0.id) }
            .map { ExportEntry(target: $0.target, stats: $0.stats) }
    }

    // MARK: - 弹窗

    func openAddTargetsSheet() {
        sheet = .addTargets
    }

    func openNewTargetSheet() {
        sheet = .addTargets
    }

    func openSettingsSheet() {
        sheet = .settings
    }

    // MARK: - 局域网扫描

    func openLANScanSheet() {
        refreshLANInterfaces()
        // 每次打开都从空白结果开始，避免旧结果与当前网段输入不一致
        if !isLANScanning {
            lanHostFlushTimer?.invalidate()
            lanHostFlushTimer = nil
            pendingLANHosts.removeAll()
            lanScanHosts = []
            lanScanProgress = nil
            lanHostIndex = [:]
        }
        sheet = .lanScan
    }

    /// 重新读取本机活动网卡
    func refreshLANInterfaces() {
        lanScanInterfaces = LANInterfaceProvider.activeIPv4Interfaces()
    }

    /// 开始扫描一个网段；结果会先以「扫描中」占位，随后逐条更新
    func startLANScan(subnet: IPv4Subnet) {
        let addresses = subnet.hostAddresses
        guard !addresses.isEmpty else { return }

        lanHostFlushTimer?.invalidate()
        lanHostFlushTimer = nil
        pendingLANHosts.removeAll()
        lanScanHosts = addresses.map { LANHost(ip: $0) }
        lanHostIndex = Dictionary(uniqueKeysWithValues: addresses.enumerated().map { ($1, $0) })
        lanScanProgress = LANScanProgress(completed: 0, total: addresses.count)
        isLANScanning = true
        lanScanner.start(subnet: subnet)
    }

    func stopLANScan() {
        // 状态统一由扫描器的 onFinish 回调更新，避免停止后立刻开始新扫描时
        // 迟到的结束回调把新扫描误标为已停止。
        lanScanner.stop()
    }

    /// 关闭扫描面板时一并停止仍在进行的扫描
    func closeLANScanSheet() {
        stopLANScan()
        closeSheet()
    }

    private func applyLANHost(_ host: LANHost) {
        guard let index = lanHostIndex[host.ip], lanScanHosts.indices.contains(index) else { return }
        guard lanScanHosts[index] != host else { return }
        pendingLANHosts[host.ip] = host
        guard lanHostFlushTimer == nil else { return }
        lanHostFlushTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: false) { [weak self] _ in
            self?.flushLANHosts()
        }
    }

    private func flushLANHosts() {
        lanHostFlushTimer?.invalidate()
        lanHostFlushTimer = nil
        guard !pendingLANHosts.isEmpty else { return }

        var updated = lanScanHosts
        var changed = false
        for (ip, host) in pendingLANHosts {
            guard let index = lanHostIndex[ip],
                  updated.indices.contains(index),
                  updated[index] != host else { continue }
            updated[index] = host
            changed = true
        }
        pendingLANHosts.removeAll()
        if changed {
            lanScanHosts = updated
        }
    }

    /// 把扫描到的 IP 加入监控目标；已存在的目标会跳过。
    /// 是否立即开始探测由调用方决定（扫描面板在添加后统一启动）。
    @discardableResult
    func addLANHostsToTargets(_ ips: [String]) -> (added: Int, skipped: Int) {
        var updated = targets
        var seen = Set(updated.map { $0.host.lowercased() })
        var added = 0
        var skipped = 0

        for ip in ips {
            let key = ip.lowercased()
            guard !key.isEmpty else { continue }
            guard !seen.contains(key) else {
                skipped += 1
                continue
            }
            seen.insert(key)
            updated.append(PingTarget(host: ip))
            added += 1
        }

        guard added > 0 else { return (0, skipped) }
        applyTargets(updated)
        return (added, skipped)
    }

    func openBulkImportSheet() {
        sheet = .addTargets
    }

    /// 将当前所有目标格式化为可编辑的多行文本
    func exportTargetsAsEditableText() -> String {
        targets.map { t in
            var parts = [t.host]
            if !t.note.isEmpty || !t.group.isEmpty {
                parts.append(t.note)
            }
            if !t.group.isEmpty {
                parts.append(t.group)
            }
            return parts.joined(separator: ", ")
        }.joined(separator: "\n")
    }

    /// 全量重载目标并立即重新开始探测
    @discardableResult
    func replaceAllTargetsAndStart(
        _ text: String,
        defaultGroup: String = ""
    ) -> BulkImportParser.Result {
        let result = BulkImportParser.parse(
            text,
            existing: [],
            defaultGroup: defaultGroup
        )
        guard !result.entries.isEmpty else { return result }

        let newTargets = result.entries.map { entry in
            PingTarget(
                host: entry.host,
                note: entry.note,
                enabled: true,
                group: entry.group.isEmpty ? defaultGroup : entry.group
            )
        }

        applyTargets(newTargets)
        clearResults()
        start()
        return result
    }

    /// 应用添加目标时选择的探测参数；越界值会被收敛到允许范围
    func applyProbeSettings(interval: Double, timeout: Double, packetSize: Int) {
        var updated = settings
        updated.interval = PingSettings.clampInterval(interval)
        updated.timeout = PingSettings.clampTimeout(timeout)
        updated.packetSize = PingSettings.clampPacketSize(packetSize)
        settings = updated
    }

    @discardableResult
    func applyLanguage(_ language: AppLanguage, relaunch shouldRelaunch: Bool) -> Bool {
        guard settings.language != language else { return true }
        let previous = settings.language
        settings.language = language
        guard saveNow() else {
            settings.language = previous
            return false
        }
        LanguagePreference.apply(language, defaults: languageDefaults)
        if shouldRelaunch {
            relaunch()
        }
        return true
    }

    func closeSheet() {
        sheet = nil
    }

    // MARK: - 批量导入

    /// 预览批量导入结果，不改动目标列表
    func previewBulkImport(
        _ text: String,
        mode: ImportMode = .append,
        defaultGroup: String = ""
    ) -> BulkImportParser.Result {
        // 替换模式不与现有目标去重，因为现有目标本来就会被丢弃
        let existing = mode == .append ? Set(targets.map { $0.host.lowercased() }) : []
        return BulkImportParser.parse(
            text,
            existing: existing,
            defaultGroup: defaultGroup
        )
    }

    /// 执行批量导入，返回可导入条目与被跳过的行
    @discardableResult
    func importTargets(
        _ text: String,
        mode: ImportMode = .append,
        defaultGroup: String = ""
    ) -> BulkImportParser.Result {
        let result = previewBulkImport(
            text,
            mode: mode,
            defaultGroup: defaultGroup
        )
        guard !result.entries.isEmpty else { return result }
        var updated = mode == .append ? targets : []
        for entry in result.entries {
            updated.append(PingTarget(
                host: entry.host,
                note: entry.note,
                enabled: true,
                group: entry.group
            ))
        }
        clearSelection()
        applyTargets(updated)
        return result
    }

    /// 按导入方式应用目标并立即开始探测。
    /// 替换会丢弃现有目标与结果；追加保留现有目标、结果与历史记录。
    @discardableResult
    func importTargetsAndStart(
        _ text: String,
        mode: ImportMode,
        defaultGroup: String = ""
    ) -> BulkImportParser.Result {
        switch mode {
        case .replace:
            return replaceAllTargetsAndStart(
                text,
                defaultGroup: defaultGroup
            )
        case .append:
            let result = importTargets(
                text,
                mode: .append,
                defaultGroup: defaultGroup
            )
            if !result.entries.isEmpty {
                start()
            }
            return result
        }
    }

    // MARK: - 运行控制

    func start() {
        adjustConcurrencyForStart()
        engine.start()
        isRunning = true
    }

    /// 启动时把并发数提升到启用目标数，避免大量目标排队等待轮换。
    /// 只升不降；超过上限的部分继续按轮换周期探测。
    func adjustConcurrencyForStart() {
        let enabled = enabledTargetCount
        let desired = min(enabled, PingSettings.maxConcurrentLimit)
        guard desired > settings.maxConcurrent else { return }

        let previous = settings.maxConcurrent
        settings.maxConcurrent = desired

        let message: String
        if enabled > desired {
            message = String(
                localized: L10n.alertConcurrencyAtLimit(
                    enabled,
                    previous,
                    desired,
                    PingSettings.maxConcurrentLimit
                )
            )
        } else {
            message = String(
                localized: L10n.alertConcurrencyBelowLimit(enabled, previous, desired)
            )
        }
        alert = AppAlert(title: String(localized: L10n.alertConcurrencyTitle), message: message)
    }

    func stop() {
        engine.stop()
        isRunning = false
    }

    func toggleRun() {
        isRunning ? stop() : start()
    }

    func refresh() {
        guard isRunning else {
            start()
            return
        }
        engine.refresh()
    }

    func clearResults() {
        engine.clearStats()
        stats = [:]
        samples = [:]
        pendingSamples.removeAll()
        rowsCache = nil
    }

    /// 供测试或内部更新目标的统计结果
    func setStats(for id: UUID, _ newStats: PingStats) {
        stats[id] = newStats
        rowsCache = nil
    }

    // MARK: - 统计刷新

    private func enqueue(id: UUID, stats value: PingStats) {
        pendingStats[id] = value
        scheduleFlush()
    }

    /// 引擎回调在主线程写入待发布样本，由 0.25 秒节流统一合并
    func enqueueSample(id: UUID, sample: PingSample) {
        pendingSamples[id, default: []].append(sample)
        scheduleFlush()
    }

    /// 立即合并待发布的统计与样本（测试与内部清理使用）
    func flushPendingUpdates() {
        flushTimer?.invalidate()
        flushTimer = nil
        flushStats()
    }

    private func scheduleFlush() {
        guard flushTimer == nil else { return }
        let timer = Timer(timeInterval: 0.25, repeats: false) { [weak self] _ in
            self?.flushStats()
        }
        RunLoop.main.add(timer, forMode: .common)
        flushTimer = timer
    }

    private func flushStats() {
        flushTimer = nil
        guard !pendingStats.isEmpty || !pendingSamples.isEmpty else { return }

        if !pendingStats.isEmpty {
            var updated = stats
            for (id, value) in pendingStats {
                updated[id] = value
            }
            pendingStats.removeAll()
            stats = updated
            rowsCache = nil
        }

        if !pendingSamples.isEmpty {
            var updated = samples
            for (id, values) in pendingSamples {
                var list = updated[id] ?? []
                list.append(contentsOf: values)
                if list.count > Self.sampleLimit {
                    list.removeFirst(list.count - Self.sampleLimit)
                }
                updated[id] = list
            }
            pendingSamples.removeAll()
            samples = updated
        }
    }

    // MARK: - 配置保存

    private func scheduleSave() {
        saveTimer?.invalidate()
        let timer = Timer(timeInterval: 0.5, repeats: false) { [weak self] _ in
            self?.saveNow()
        }
        RunLoop.main.add(timer, forMode: .common)
        saveTimer = timer
    }

    @discardableResult
    func saveNow() -> Bool {
        saveTimer?.invalidate()
        saveTimer = nil
        do {
            try store.save(AppConfiguration(targets: targets, settings: settings, groupColors: groupColors))
            return true
        } catch {
            alert = AppAlert(
                title: String(localized: L10n.alertSaveFailedTitle),
                message: error.localizedDescription
            )
            return false
        }
    }

    private static func engineSettings(from settings: PingSettings) -> PingEngine.Settings {
        PingEngine.Settings(
            interval: settings.interval,
            timeout: settings.timeout,
            packetSize: settings.packetSize,
            maxConcurrent: settings.maxConcurrent,
            rotationInterval: settings.rotationInterval
        )
    }
}
