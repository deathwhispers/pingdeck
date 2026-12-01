import XCTest
import PingCore
@testable import PingDeck

final class SelectionTests: XCTestCase {
    private func makeModel(_ hosts: [String]) -> PingDeckViewModel {
        let configuration = AppConfiguration(targets: hosts.map { PingTarget(host: $0) })
        return PingDeckViewModel(configuration: configuration, store: InMemoryConfigStore())
    }

    func testSelectAllAndClearSelection() {
        let model = makeModel(["a.com", "b.com", "c.com"])

        model.selectAll()
        XCTAssertEqual(model.selection.count, 3)

        model.clearSelection()
        XCTAssertTrue(model.selection.isEmpty)
    }

    func testRemoveTargetsRemovesOnlySelected() {
        let model = makeModel(["a.com", "b.com", "c.com"])
        let ids = model.targets.map { $0.id }

        model.removeTargets(ids: Set([ids[0], ids[2]]))

        XCTAssertEqual(model.targets.map { $0.host }, ["b.com"])
        XCTAssertTrue(model.selection.isEmpty)
    }

    /// 批量删除后，选中集合不能残留已删除的 id
    func testRemoveTargetsDropsStaleSelection() {
        let model = makeModel(["a.com", "b.com"])
        let ids = model.targets.map { $0.id }

        model.selection = Set(ids)
        model.removeTargets(ids: [ids[0]])

        XCTAssertEqual(model.selection, [ids[1]])
    }

    /// 导出全部：不受选中影响
    func testAllEntriesIgnoreSelection() {
        let model = makeModel(["a.com", "b.com", "c.com"])
        let ids = model.targets.map { $0.id }
        model.selection = [ids[1]]

        XCTAssertEqual(model.allEntries.count, 3)
    }

    /// 导出选中：只包含选中的行
    func testSelectedEntriesContainOnlySelectedRows() {
        let model = makeModel(["a.com", "b.com", "c.com"])
        let ids = model.targets.map { $0.id }
        model.selection = [ids[1]]

        XCTAssertEqual(model.selectedEntries.count, 1)
        XCTAssertEqual(model.selectedEntries.first?.target.host, "b.com")
    }
}

private final class FailingConfigStore: ConfigStoring {
    func load() -> AppConfiguration { AppConfiguration() }

    func save(_ configuration: AppConfiguration) throws {
        throw NSError(domain: "FailingConfigStore", code: 1)
    }
}

final class SettingsSheetTests: XCTestCase {
    /// 菜单里的“设置…”与工具栏按钮共用同一个 sheet 状态
    func testOpenSettingsSheetPresentsSettings() {
        let model = PingDeckViewModel(
            configuration: AppConfiguration(),
            store: InMemoryConfigStore()
        )

        model.openSettingsSheet()

        guard case .settings? = model.sheet else {
            return XCTFail("期望呈现设置 sheet，实际为 \(String(describing: model.sheet))")
        }
    }

    func testApplyLanguageSavesAndRelaunches() {
        let suiteName = "ViewModelLanguageTests-\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: suiteName)!
        defer { defaults.removePersistentDomain(forName: suiteName) }

        let store = InMemoryConfigStore()
        var didRelaunch = false
        let model = PingDeckViewModel(
            configuration: AppConfiguration(),
            store: store,
            languageDefaults: defaults,
            relaunch: { didRelaunch = true }
        )

        XCTAssertTrue(model.applyLanguage(.english, relaunch: true))

        XCTAssertEqual(model.settings.language, .english)
        XCTAssertEqual(defaults.stringArray(forKey: "AppleLanguages"), ["en"])
        XCTAssertEqual(store.saved?.settings.language, .english)
        XCTAssertTrue(didRelaunch)
        XCTAssertNil(model.alert)
    }

    func testApplyLanguageLaterSavesWithoutRelaunch() {
        let suiteName = "ViewModelLanguageLaterTests-\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: suiteName)!
        defer { defaults.removePersistentDomain(forName: suiteName) }

        let store = InMemoryConfigStore()
        var didRelaunch = false
        let model = PingDeckViewModel(
            configuration: AppConfiguration(),
            store: store,
            languageDefaults: defaults,
            relaunch: { didRelaunch = true }
        )

        XCTAssertTrue(model.applyLanguage(.japanese, relaunch: false))

        XCTAssertEqual(model.settings.language, .japanese)
        XCTAssertEqual(defaults.stringArray(forKey: "AppleLanguages"), ["ja"])
        XCTAssertEqual(store.saved?.settings.language, .japanese)
        XCTAssertFalse(didRelaunch)
        XCTAssertNil(model.alert)
    }

    func testApplyLanguageDoesNotRelaunchWhenSaveFails() {
        let suiteName = "ViewModelLanguageFailureTests-\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: suiteName)!
        defer { defaults.removePersistentDomain(forName: suiteName) }

        var didRelaunch = false
        let model = PingDeckViewModel(
            configuration: AppConfiguration(),
            store: FailingConfigStore(),
            languageDefaults: defaults,
            relaunch: { didRelaunch = true }
        )

        XCTAssertFalse(model.applyLanguage(.english, relaunch: true))

        XCTAssertEqual(model.settings.language, .system)
        XCTAssertFalse(didRelaunch)
        XCTAssertNotNil(model.alert)
    }
}

final class ClearAllTargetsTests: XCTestCase {
    func testClearAllTargetsRemovesEverything() {
        let configuration = AppConfiguration(targets: [PingTarget(host: "a.com"), PingTarget(host: "b.com")])
        let model = PingDeckViewModel(configuration: configuration, store: InMemoryConfigStore())
        model.selectAll()

        model.clearAllTargets()

        XCTAssertTrue(model.targets.isEmpty)
        XCTAssertTrue(model.selection.isEmpty)
    }
}

final class BulkImportModeTests: XCTestCase {
    private func makeModel(_ hosts: [String]) -> PingDeckViewModel {
        let configuration = AppConfiguration(targets: hosts.map { PingTarget(host: $0) })
        return PingDeckViewModel(configuration: configuration, store: InMemoryConfigStore())
    }

    /// 导入 CIDR 网段会展开为一个个独立目标
    func testImportingCIDRExpandsTargets() {
        let model = makeModel([])

        let result = model.importTargets("10.0.0.0/24", mode: .append)

        XCTAssertEqual(result.entries.count, 256)
        XCTAssertEqual(model.targets.count, 256)
        XCTAssertEqual(model.targets.first?.host, "10.0.0.0")
        XCTAssertEqual(model.targets.last?.host, "10.0.0.255")
    }

    /// 追加模式：保留现有目标，只在末尾加新的
    func testAppendModeKeepsExistingTargets() {
        let model = makeModel(["old.com"])

        let result = model.importTargets("new.com", mode: .append)

        XCTAssertEqual(result.entries.count, 1)
        XCTAssertEqual(model.targets.map { $0.host }, ["old.com", "new.com"])
    }

    /// 追加模式：与现有目标重复的行会被跳过
    func testAppendModeSkipsDuplicates() {
        let model = makeModel(["old.com"])

        let result = model.importTargets("old.com\nnew.com", mode: .append)

        XCTAssertEqual(result.entries.count, 1)
        XCTAssertEqual(result.rejected.count, 1)
        XCTAssertEqual(model.targets.map { $0.host }, ["old.com", "new.com"])
    }

    /// 替换模式：丢弃现有目标，只保留导入内容
    func testReplaceModeDiscardsExistingTargets() {
        let model = makeModel(["old.com", "older.com"])

        let result = model.importTargets("new.com", mode: .replace)

        XCTAssertEqual(result.entries.count, 1)
        XCTAssertEqual(model.targets.map { $0.host }, ["new.com"])
    }

    /// 替换模式下不与现有目标去重（现有目标本来就会被丢弃）
    func testReplaceModeDoesNotDeduplicateAgainstExisting() {
        let model = makeModel(["old.com"])

        let result = model.importTargets("old.com", mode: .replace)

        XCTAssertEqual(result.entries.count, 1)
        XCTAssertTrue(result.rejected.isEmpty)
        XCTAssertEqual(model.targets.map { $0.host }, ["old.com"])
    }

    /// 追加并开跑：保留现有目标，新一批目标使用本次录入的分组
    func testImportTargetsAndStartInAppendModeKeepsExistingAndAppliesBatchDefaults() {
        let model = makeModel(["127.0.0.1"])

        let result = model.importTargetsAndStart(
            "127.0.0.2",
            mode: .append,
            defaultGroup: "Batch2"
        )

        XCTAssertEqual(result.entries.count, 1)
        XCTAssertEqual(model.targets.map(\.host), ["127.0.0.1", "127.0.0.2"])
        XCTAssertEqual(model.targets.last?.group, "Batch2")
        XCTAssertTrue(model.isRunning)
    }

    /// 替换并开跑：丢弃现有目标，只保留本次录入内容
    func testImportTargetsAndStartInReplaceModeDropsExisting() {
        let model = makeModel(["127.0.0.1"])

        let result = model.importTargetsAndStart(
            "127.0.0.2",
            mode: .replace,
            defaultGroup: "Batch3"
        )

        XCTAssertEqual(result.entries.count, 1)
        XCTAssertEqual(model.targets.map(\.host), ["127.0.0.2"])
        XCTAssertEqual(model.targets.first?.group, "Batch3")
        XCTAssertTrue(model.isRunning)
    }
}

/// 启动时的目标同步
final class StartWithLoadedConfigurationTests: XCTestCase {
    /// 从配置加载的目标必须在启动时同步给引擎，否则点「开始」不会发起任何探测
    func testStartProbesTargetsLoadedFromConfiguration() {
        let loopback = PingTarget(host: "127.0.0.1")
        let configuration = AppConfiguration(
            targets: [loopback],
            settings: PingSettings(interval: 0.3, timeout: 1, maxConcurrent: 2, rotationInterval: 0)
        )
        let model = PingDeckViewModel(configuration: configuration, store: InMemoryConfigStore())

        model.start()
        let deadline = Date().addingTimeInterval(5)
        while Date() < deadline {
            if let stats = model.stats[loopback.id], stats.received > 0 { break }
            RunLoop.main.run(until: Date().addingTimeInterval(0.1))
        }
        model.stop()

        XCTAssertGreaterThan(
            model.stats[loopback.id]?.received ?? 0, 0,
            "从配置加载的目标在点击开始后应开始探测"
        )
    }
}

/// 「添加」弹窗的网段展开
final class AddTargetsTests: XCTestCase {
    private func makeModel(_ hosts: [String]) -> PingDeckViewModel {
        let configuration = AppConfiguration(targets: hosts.map { PingTarget(host: $0) })
        return PingDeckViewModel(configuration: configuration, store: InMemoryConfigStore())
    }

    func testAddTargetsExpandsRangeAndAppliesEnabled() {
        let model = makeModel([])

        let result = model.addTargets(host: "10.0.0.1-3", note: "机房 A", enabled: false)

        XCTAssertEqual(result.entries.count, 3)
        XCTAssertEqual(model.targets.count, 3)
        XCTAssertTrue(model.targets.allSatisfy { $0.note == "机房 A" && !$0.enabled })
    }

    func testAddTargetsSkipsDuplicates() {
        let model = makeModel(["10.0.0.1"])

        let result = model.addTargets(host: "10.0.0.1-3", note: "", enabled: true)

        XCTAssertEqual(result.entries.map(\.host), ["10.0.0.2", "10.0.0.3"])
        XCTAssertEqual(model.targets.map(\.host), ["10.0.0.1", "10.0.0.2", "10.0.0.3"])
    }

    func testAddTargetsRejectsFullyDuplicateRange() {
        let model = makeModel(["10.0.0.1", "10.0.0.2"])

        let result = model.addTargets(host: "10.0.0.1-2", note: "", enabled: true)

        XCTAssertTrue(result.entries.isEmpty)
        XCTAssertEqual(model.targets.count, 2)
        XCTAssertEqual(result.rejected.first?.reason, .duplicate)
    }
}

/// 启动时自动匹配并发数
final class ConcurrencyAdjustmentTests: XCTestCase {
    private func makeModel(hosts: [String], concurrent: Int, disabled: Set<Int> = []) -> PingDeckViewModel {
        let targets = hosts.enumerated().map { index, host in
            PingTarget(host: host, enabled: !disabled.contains(index))
        }
        let configuration = AppConfiguration(
            targets: targets,
            settings: PingSettings(maxConcurrent: concurrent)
        )
        return PingDeckViewModel(configuration: configuration, store: InMemoryConfigStore())
    }

    func testAdjustRaisesConcurrencyToEnabledTargetCount() {
        let hosts = (1...20).map { "10.0.0.\($0)" }
        let model = makeModel(hosts: hosts, concurrent: 4)

        model.adjustConcurrencyForStart()

        XCTAssertEqual(model.settings.maxConcurrent, 20)
        XCTAssertNotNil(model.alert)
    }

    func testAdjustCapsAtLimit() {
        let hosts = (0..<600).map { "10.0.\($0 / 256).\($0 % 256)" }
        let model = makeModel(hosts: hosts, concurrent: 16)

        model.adjustConcurrencyForStart()

        XCTAssertEqual(model.settings.maxConcurrent, PingSettings.maxConcurrentLimit)
    }

    func testAdjustIgnoresDisabledTargets() {
        let hosts = (1...20).map { "10.0.0.\($0)" }
        let model = makeModel(hosts: hosts, concurrent: 4, disabled: Set(0..<5))

        model.adjustConcurrencyForStart()

        XCTAssertEqual(model.settings.maxConcurrent, 15)
    }

    func testAdjustDoesNotLowerConcurrency() {
        let model = makeModel(hosts: ["1.1.1.1"], concurrent: 64)

        model.adjustConcurrencyForStart()

        XCTAssertEqual(model.settings.maxConcurrent, 64)
        XCTAssertNil(model.alert)
    }

    func testQueuedCountReflectsTargetsBeyondConcurrency() {
        let hosts = (1...20).map { "10.0.0.\($0)" }
        let model = makeModel(hosts: hosts, concurrent: 4)

        XCTAssertEqual(model.enabledTargetCount, 20)
        XCTAssertEqual(model.queuedTargetCount, 16)
    }
}

final class MenuBarMetricsTests: XCTestCase {
    func testMenuBarTitleAndMetrics() {
        let store = InMemoryConfigStore()
        let model = PingDeckViewModel(configStore: store)

        // 添加 2 个目标
        model.addTargets(host: "1.1.1.1", note: "DNS1", enabled: true)
        model.addTargets(host: "1.0.0.1", note: "DNS2", enabled: true)

        // 默认未探测前
        XCTAssertEqual(model.aliveCount, 0)
        XCTAssertEqual(model.problemCount, 0)
        XCTAssertEqual(model.recentProblemRows.count, 0)
        XCTAssertNil(model.averageAliveLatency)

        // 验证格式化文本生成
        let title = model.menuBarTitle
        XCTAssertFalse(title.isEmpty)
    }

    func testAverageAliveLatencyCalculation() {
        let store = InMemoryConfigStore()
        let model = PingDeckViewModel(configStore: store)

        model.addTargets(host: "1.1.1.1", note: "", enabled: true)
        model.addTargets(host: "8.8.8.8", note: "", enabled: true)
        let ids = model.targets.map(\.id)

        var stats1 = PingStats()
        stats1.recordSuccess(10.0, at: Date(), seq: 1)
        stats1.recordSuccess(20.0, at: Date(), seq: 2) // average: 15.0

        var stats2 = PingStats()
        stats2.recordSuccess(35.0, at: Date(), seq: 1) // average: 35.0

        model.setStats(for: ids[0], stats1)
        model.setStats(for: ids[1], stats2)

        XCTAssertEqual(model.aliveCount, 2)
        XCTAssertEqual(model.averageAliveLatency, 25.0) // (15 + 35) / 2
    }

    func testRecentProblemRowsFiltersAndSortsAndCapsAtFive() {
        let store = InMemoryConfigStore()
        let model = PingDeckViewModel(configStore: store)

        for i in 1...7 {
            model.addTargets(host: "10.0.0.\(i)", note: "Node\(i)", enabled: true)
        }
        let ids = model.targets.map(\.id)

        var errorStats = PingStats()
        errorStats.recordFailure("host invalid")

        var timeoutStats = PingStats()
        timeoutStats.recordTimeout(seq: 1)

        var unreachableStats = PingStats()
        unreachableStats.recordUnreachable("no route", seq: 1)

        var aliveStats = PingStats()
        aliveStats.recordSuccess(5.0, at: Date(), seq: 1)

        model.setStats(for: ids[0], timeoutStats)      // rank 2
        model.setStats(for: ids[1], unreachableStats)  // rank 3
        model.setStats(for: ids[2], errorStats)        // rank 4
        model.setStats(for: ids[3], timeoutStats)      // rank 2
        model.setStats(for: ids[4], unreachableStats)  // rank 3
        model.setStats(for: ids[5], timeoutStats)      // rank 2
        model.setStats(for: ids[6], aliveStats)        // alive (not problem)

        XCTAssertEqual(model.problemCount, 6)
        let recent = model.recentProblemRows
        XCTAssertEqual(recent.count, 5, "最多截取 5 个异常节点")
        // 前 3 个应为 timeout (rank 2)
        XCTAssertEqual(recent[0].stats.status, .timeout)
        XCTAssertEqual(recent[1].stats.status, .timeout)
        XCTAssertEqual(recent[2].stats.status, .timeout)
    }
}

final class TargetGroupingAndTagsTests: XCTestCase {
    private func makeModel(targets: [PingTarget]) -> PingDeckViewModel {
        let configuration = AppConfiguration(targets: targets)
        return PingDeckViewModel(configuration: configuration, store: InMemoryConfigStore())
    }

    /// 1. 测试 selectedGroupFilter 按分组过滤
    func testSelectedGroupFilter() {
        let t1 = PingTarget(host: "1.1.1.1", group: "Prod")
        let t2 = PingTarget(host: "2.2.2.2", group: "Prod")
        let t3 = PingTarget(host: "3.3.3.3", group: "Dev")
        let t4 = PingTarget(host: "4.4.4.4", group: "")
        let model = makeModel(targets: [t1, t2, t3, t4])

        // 默认不过滤
        XCTAssertNil(model.selectedGroupFilter)
        XCTAssertEqual(model.filteredRows.count, 4)

        // 过滤 Prod
        model.selectedGroupFilter = "Prod"
        XCTAssertEqual(model.filteredRows.count, 2)
        XCTAssertTrue(model.filteredRows.allSatisfy { $0.target.group == "Prod" })

        // 过滤不存在的分组
        model.selectedGroupFilter = "Missing"
        XCTAssertEqual(model.filteredRows.count, 0)

        // 过滤默认分组
        model.selectedGroupFilter = ""
        XCTAssertEqual(model.filteredRows.count, 1)
        XCTAssertEqual(model.filteredRows.first?.target.group, "")

        // 重置为 nil
        model.selectedGroupFilter = nil
        XCTAssertEqual(model.filteredRows.count, 4)
    }

    /// 目标变化后，已不存在的分组筛选自动复位
    func testGroupFilterResetsWhenGroupDisappears() {
        let t1 = PingTarget(host: "1.1.1.1", group: "Prod")
        let model = makeModel(targets: [t1])
        model.selectedGroupFilter = "Prod"

        model.removeTargets(ids: [t1.id])

        XCTAssertNil(model.selectedGroupFilter)
    }

    /// 2. 测试 groupedSections 正确分组与组内在线/异常统计、排序规则
    func testGroupedSectionsGroupingAndStats() {
        let t1 = PingTarget(host: "a.com", group: "Production")
        let t2 = PingTarget(host: "b.com", group: "Production")
        let t3 = PingTarget(host: "c.com", group: "Staging")
        let t4 = PingTarget(host: "d.com", group: "") // 未分组
        let model = makeModel(targets: [t1, t2, t3, t4])

        var aliveStats = PingStats()
        aliveStats.recordSuccess(10.0, at: Date(), seq: 1)

        var timeoutStats = PingStats()
        timeoutStats.recordTimeout(seq: 1)

        var unreachableStats = PingStats()
        unreachableStats.recordUnreachable("no route", seq: 1)

        model.setStats(for: t1.id, aliveStats)
        model.setStats(for: t2.id, timeoutStats)
        model.setStats(for: t3.id, aliveStats)
        model.setStats(for: t4.id, unreachableStats)

        let sections = model.groupedSections
        // 分组排序：Production, Staging, "" (未分组排在最后)
        XCTAssertEqual(sections.count, 3)
        XCTAssertEqual(sections.map(\.groupName), ["Production", "Staging", ""])

        // Production: 2 targets, 1 alive, 1 problem
        let prod = sections[0]
        XCTAssertEqual(prod.groupName, "Production")
        XCTAssertEqual(prod.totalCount, 2)
        XCTAssertEqual(prod.aliveCount, 1)
        XCTAssertEqual(prod.problemCount, 1)
        XCTAssertFalse(prod.isCollapsed)

        // Staging: 1 target, 1 alive, 0 problem
        let staging = sections[1]
        XCTAssertEqual(staging.groupName, "Staging")
        XCTAssertEqual(staging.totalCount, 1)
        XCTAssertEqual(staging.aliveCount, 1)
        XCTAssertEqual(staging.problemCount, 0)

        // Empty group: 1 target, 0 alive, 1 problem
        let empty = sections[2]
        XCTAssertEqual(empty.groupName, "")
        XCTAssertEqual(empty.totalCount, 1)
        XCTAssertEqual(empty.aliveCount, 0)
        XCTAssertEqual(empty.problemCount, 1)
    }

    /// 3. 测试只有未分组目标时的 groupedSections
    func testGroupedSectionsWithOnlyEmptyGroup() {
        let t1 = PingTarget(host: "a.com", group: "")
        let t2 = PingTarget(host: "b.com", group: "")
        let model = makeModel(targets: [t1, t2])

        let sections = model.groupedSections
        XCTAssertEqual(sections.count, 1)
        XCTAssertEqual(sections.first?.groupName, "")
        XCTAssertEqual(sections.first?.totalCount, 2)
    }

    /// 4. 测试折叠/展开分组逻辑
    func testToggleAndCollapseAllAndExpandAll() {
        let t1 = PingTarget(host: "a.com", group: "G1")
        let t2 = PingTarget(host: "b.com", group: "G2")
        let t3 = PingTarget(host: "c.com", group: "")
        let model = makeModel(targets: [t1, t2, t3])

        XCTAssertTrue(model.collapsedGroups.isEmpty)
        XCTAssertFalse(model.groupedSections[0].isCollapsed)

        // 单个切换
        model.toggleGroupCollapse("G1")
        XCTAssertTrue(model.collapsedGroups.contains("G1"))
        XCTAssertTrue(model.groupedSections[0].isCollapsed)

        model.toggleGroupCollapse("G1")
        XCTAssertFalse(model.collapsedGroups.contains("G1"))
        XCTAssertFalse(model.groupedSections[0].isCollapsed)

        // 全部折叠
        model.collapseAllGroups()
        XCTAssertTrue(model.collapsedGroups.contains("G1"))
        XCTAssertTrue(model.collapsedGroups.contains("G2"))
        XCTAssertTrue(model.collapsedGroups.contains(""))
        XCTAssertTrue(model.groupedSections.allSatisfy(\.isCollapsed))

        // 全部展开
        model.expandAllGroups()
        XCTAssertTrue(model.collapsedGroups.isEmpty)
        XCTAssertTrue(model.groupedSections.allSatisfy { !$0.isCollapsed })
    }

    /// 5. 测试 availableGroups 与 groupSummaries
    func testAvailableGroupsAndSummaries() {
        let t1 = PingTarget(host: "a.com", group: "Beta")
        let t2 = PingTarget(host: "b.com", group: "Alpha")
        let t3 = PingTarget(host: "c.com", group: "Beta")
        let t4 = PingTarget(host: "d.com", group: "")
        let t5 = PingTarget(host: "e.com", group: "   ")
        let configuration = AppConfiguration(
            targets: [t1, t2, t3, t4, t5],
            groupColors: ["Beta": .green]
        )
        let model = PingDeckViewModel(configuration: configuration, store: InMemoryConfigStore())

        // availableGroups: 字母序排序，去重，排除空字符串和全空白
        XCTAssertEqual(model.availableGroups, ["Alpha", "Beta"])

        // groupSummaries: 具名分组按名称排序，默认分组排最后
        XCTAssertEqual(model.groupSummaries.map(\.name), ["   ", "Alpha", "Beta", ""])
        XCTAssertEqual(model.groupSummaries.map(\.count), [1, 1, 2, 1])
        XCTAssertEqual(model.groupSummaries.first { $0.name == "Beta" }?.color, .green)
        XCTAssertNil(model.groupSummaries.first { $0.name == "Alpha" }?.color)
        XCTAssertNil(model.groupSummaries.first { $0.name == "" }?.color)
    }

    /// 6. 测试 addTargets 与 updateTarget 支持分组
    func testAddTargetAndUpdateTargetWithGroup() {
        let model = makeModel(targets: [])

        model.addTargets(host: "1.1.1.1", note: "DNS", enabled: true, group: "Infra")
        XCTAssertEqual(model.targets.count, 1)
        XCTAssertEqual(model.targets[0].group, "Infra")

        let id = model.targets[0].id
        model.updateTarget(id: id, host: "1.1.1.1", note: "DNS-Updated", enabled: true, group: "Core")
        XCTAssertEqual(model.targets[0].note, "DNS-Updated")
        XCTAssertEqual(model.targets[0].group, "Core")

        var modified = model.targets[0]
        modified.group = "Edge"
        model.updateTarget(modified)
        XCTAssertEqual(model.targets[0].group, "Edge")
    }

    /// 分组颜色可设置、清除并写入配置；空分组名不参与
    func testSetAndClearGroupColorPersists() {
        let store = InMemoryConfigStore()
        let model = PingDeckViewModel(
            configuration: AppConfiguration(targets: [PingTarget(host: "a.com", group: "Prod")]),
            store: store
        )

        model.setGroupColor(.blue, for: "Prod")
        XCTAssertEqual(model.groupColor(for: "Prod"), .blue)

        model.setGroupColor(nil, for: "Prod")
        XCTAssertNil(model.groupColor(for: "Prod"))

        model.setGroupColor(.red, for: "")
        XCTAssertNil(model.groupColor(for: ""))

        model.setGroupColor(.purple, for: "Prod")
        model.saveNow()
        XCTAssertEqual(store.saved?.groupColors, ["Prod": .purple])
    }
}

final class DetailHistoryTests: XCTestCase {
    private func makeModel(_ hosts: [String]) -> PingDeckViewModel {
        let configuration = AppConfiguration(targets: hosts.map { PingTarget(host: $0) })
        return PingDeckViewModel(configuration: configuration, store: InMemoryConfigStore())
    }

    func testSamplesKeepOnlyLatest200() {
        let model = makeModel(["a.com"])
        let id = model.targets[0].id

        for index in 0..<205 {
            model.enqueueSample(
                id: id,
                sample: PingSample(seq: index, outcome: .reply, latencyMs: 1)
            )
        }
        model.flushPendingUpdates()

        let samples = model.samples(for: id)
        XCTAssertEqual(samples.count, 200)
        XCTAssertEqual(samples.first?.seq, 5)
        XCTAssertEqual(samples.last?.seq, 204)
    }

    func testClearResultsClearsSamples() {
        let model = makeModel(["a.com"])
        let id = model.targets[0].id
        model.enqueueSample(id: id, sample: PingSample(outcome: .timeout))
        model.flushPendingUpdates()

        model.clearResults()

        XCTAssertTrue(model.samples(for: id).isEmpty)
    }

    func testRemovingTargetDropsSamples() {
        let model = makeModel(["a.com", "b.com"])
        let id = model.targets[0].id
        model.enqueueSample(id: id, sample: PingSample(outcome: .timeout))
        model.flushPendingUpdates()

        model.removeTargets(ids: [id])

        XCTAssertTrue(model.samples(for: id).isEmpty)
    }

    func testDetailRowRequiresSingleSelection() {
        let model = makeModel(["a.com", "b.com"])
        let ids = model.targets.map(\.id)

        model.selection = Set(ids)
        XCTAssertNil(model.detailRow)

        model.selection = [ids[1]]
        XCTAssertEqual(model.detailRow?.target.host, "b.com")
    }

    func testSelectionChangeCollapsesDetail() {
        let model = makeModel(["a.com", "b.com"])
        let ids = model.targets.map(\.id)
        model.selection = [ids[0]]
        model.detailExpanded = true

        model.selection = Set(ids)

        XCTAssertFalse(model.detailExpanded)
    }

    func testShowDetailSelectsRowAndExpands() {
        let model = makeModel(["a.com", "b.com"])
        let ids = model.targets.map(\.id)
        model.selection = [ids[0]]

        model.showDetail(for: ids[1])

        XCTAssertEqual(model.selection, [ids[1]])
        XCTAssertEqual(model.detailRow?.target.host, "b.com")
        XCTAssertTrue(model.detailExpanded)
    }

    func testShowDetailFromMultiSelectionExpandsSingleRow() {
        let model = makeModel(["a.com", "b.com"])
        let ids = model.targets.map(\.id)
        model.selection = Set(ids)

        model.showDetail(for: ids[0])

        XCTAssertEqual(model.selection, [ids[0]])
        XCTAssertEqual(model.detailRow?.target.host, "a.com")
        XCTAssertTrue(model.detailExpanded)
    }

    func testClearSamplesOnlyClearsRequestedTarget() {
        let model = makeModel(["a.com", "b.com"])
        let first = model.targets[0].id
        let second = model.targets[1].id
        model.enqueueSample(id: first, sample: PingSample(outcome: .timeout))
        model.enqueueSample(id: second, sample: PingSample(outcome: .timeout))
        model.flushPendingUpdates()

        model.clearSamples(for: first)

        XCTAssertTrue(model.samples(for: first).isEmpty)
        XCTAssertEqual(model.samples(for: second).count, 1)
    }
}

final class UnifiedAddTargetsTests: XCTestCase {
    private func makeModel(targets: [PingTarget] = []) -> PingDeckViewModel {
        let configuration = AppConfiguration(targets: targets)
        return PingDeckViewModel(configuration: configuration, store: InMemoryConfigStore())
    }

    func testExportTargetsAsEditableText() {
        let t1 = PingTarget(host: "1.1.1.1", note: "DNS", enabled: true, group: "IDC1")
        let t2 = PingTarget(host: "8.8.8.8", note: "", enabled: true, group: "")
        let model = makeModel(targets: [t1, t2])

        let text = model.exportTargetsAsEditableText()
        XCTAssertTrue(text.contains("1.1.1.1, DNS, IDC1"))
        XCTAssertTrue(text.contains("8.8.8.8"))
    }

    func testReplaceAllTargetsAndStart() {
        let t1 = PingTarget(host: "old.com")
        let model = makeModel(targets: [t1])

        let input = """
        1.1.1.1, Cloudflare, Prod
        2.2.2.2
        """
        let result = model.replaceAllTargetsAndStart(input)

        XCTAssertEqual(result.entries.count, 2)
        XCTAssertEqual(model.targets.count, 2)
        XCTAssertEqual(model.targets[0].host, "1.1.1.1")
        XCTAssertEqual(model.targets[0].note, "Cloudflare")
        XCTAssertEqual(model.targets[0].group, "Prod")
        XCTAssertEqual(model.targets[1].host, "2.2.2.2")
        XCTAssertTrue(model.isRunning)
    }
}

final class ProbeSettingsTests: XCTestCase {
    private func makeModel() -> PingDeckViewModel {
        PingDeckViewModel(configuration: AppConfiguration(), store: InMemoryConfigStore())
    }

    func testApplyProbeSettingsUpdatesSettings() {
        let model = makeModel()

        model.applyProbeSettings(interval: 2.5, timeout: 3.5, packetSize: 1200)

        XCTAssertEqual(model.settings.interval, 2.5)
        XCTAssertEqual(model.settings.timeout, 3.5)
        XCTAssertEqual(model.settings.packetSize, 1200)
    }

    func testApplyProbeSettingsClampsOutOfRangeValues() {
        let model = makeModel()

        model.applyProbeSettings(interval: 0.01, timeout: 99, packetSize: 1)

        XCTAssertEqual(model.settings.interval, PingSettings.intervalRange.lowerBound)
        XCTAssertEqual(model.settings.timeout, PingSettings.timeoutRange.upperBound)
        XCTAssertEqual(model.settings.packetSize, PingSettings.packetSizeRange.lowerBound)

        model.applyProbeSettings(interval: 99, timeout: 0.01, packetSize: 100_000)

        XCTAssertEqual(model.settings.interval, PingSettings.intervalRange.upperBound)
        XCTAssertEqual(model.settings.timeout, PingSettings.timeoutRange.lowerBound)
        XCTAssertEqual(model.settings.packetSize, PingSettings.packetSizeRange.upperBound)
    }

    func testApplyProbeSettingsPersists() {
        let store = InMemoryConfigStore()
        let model = PingDeckViewModel(configuration: AppConfiguration(), store: store)

        model.applyProbeSettings(interval: 3, timeout: 4, packetSize: 900)
        XCTAssertTrue(model.saveNow())

        XCTAssertEqual(store.saved?.settings.interval, 3)
        XCTAssertEqual(store.saved?.settings.timeout, 4)
        XCTAssertEqual(store.saved?.settings.packetSize, 900)
    }
}


