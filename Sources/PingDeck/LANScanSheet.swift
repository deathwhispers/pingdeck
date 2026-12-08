import SwiftUI
import PingCore

/// 局域网扫描面板：自动识别本机网卡，扫描网段内 IP 的占用情况，
/// 并支持把选中的已占用地址直接加入监控目标
struct LANScanSheet: View {
    @EnvironmentObject private var model: PingDeckViewModel

    @State private var subnetText = ""
    @State private var filter: IPFilter = .all
    @State private var selection: Set<String> = []

    private enum IPFilter: String, CaseIterable, Identifiable {
        case all
        case used
        case unused

        var id: String { rawValue }

        var title: String {
            switch self {
            case .all: return String(localized: L10n.lanScanFilterAll)
            case .used: return String(localized: L10n.lanScanFilterUsed)
            case .unused: return String(localized: L10n.lanScanFilterUnused)
            }
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(L10n.lanScanTitle)
                .font(.headline)

            subnetSection

            if let message = validationMessage {
                Text(message)
                    .font(.caption)
                    .foregroundStyle(.orange)
            } else {
                Text(L10n.lanScanMethodHelp)
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }

            filterBar

            if model.lanScanHosts.isEmpty {
                Text(L10n.lanScanEmptyHint)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                resultsTable
            }

            footerBar
        }
        .padding(20)
        .frame(width: 760, height: 620)
        .onAppear {
            model.refreshLANInterfaces()
            if subnetText.isEmpty, let first = model.lanScanInterfaces.first {
                subnetText = first.networkCIDR ?? first.addressCIDR
            }
        }
        .onDisappear {
            model.stopLANScan()
        }
        .onChange(of: filter) { _, _ in
            let visible = Set(visibleHosts.map(\.id))
            selection.formIntersection(visible)
        }
    }

    // MARK: - 网段输入

    private var subnet: IPv4Subnet? {
        if case .success(let value) = IPv4Subnet.parse(subnetText) { return value }
        return nil
    }

    private var validationMessage: String? {
        switch IPv4Subnet.parse(subnetText) {
        case .success:
            return nil
        case .failure(let error):
            return error.message
        }
    }

    private var subnetSection: some View {
        HStack(alignment: .bottom, spacing: 8) {
            VStack(alignment: .leading, spacing: 4) {
                Text(L10n.lanScanSubnetLabel)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                HStack(spacing: 6) {
                    TextField(
                        String(localized: L10n.lanScanSubnetPlaceholder),
                        text: $subnetText
                    )
                    .textFieldStyle(.roundedBorder)
                    .font(.system(.body, design: .monospaced))
                    .disabled(model.isLANScanning)

                    interfaceMenu
                }
            }

            Button {
                if model.isLANScanning {
                    model.stopLANScan()
                } else if let subnet {
                    selection.removeAll()
                    model.startLANScan(subnet: subnet)
                }
            } label: {
                Label(
                    model.isLANScanning
                        ? String(localized: L10n.lanScanStop)
                        : String(localized: L10n.lanScanStart),
                    systemImage: model.isLANScanning ? "stop.fill" : "play.fill"
                )
                .foregroundStyle(model.isLANScanning ? Color.red : Color.green)
            }
            .disabled(!model.isLANScanning && subnet == nil)
        }
    }

    /// 本机网卡快捷填充
    private var interfaceMenu: some View {
        Menu {
            if model.lanScanInterfaces.isEmpty {
                Button(String(localized: L10n.lanScanNoInterface)) {}
                    .disabled(true)
            } else {
                ForEach(model.lanScanInterfaces) { item in
                    Button {
                        subnetText = item.networkCIDR ?? item.addressCIDR
                    } label: {
                        if item.isScannable {
                            Text(verbatim: "\(item.name) · \(item.networkCIDR ?? item.addressCIDR)")
                        } else {
                            Text(String(localized: L10n.lanScanInterfaceTooLarge("\(item.name) · \(item.addressCIDR)")))
                        }
                    }
                    .disabled(!item.isScannable)
                }
            }
        } label: {
            Image(systemName: "chevron.down.circle")
        }
        .menuStyle(.borderlessButton)
        .fixedSize()
        .disabled(model.isLANScanning)
        .help(String(localized: L10n.lanScanInterfaceMenuHelp))
    }

    // MARK: - 筛选与进度

    private var filterBar: some View {
        HStack(spacing: 12) {
            Picker(String(localized: L10n.lanScanFilterAll), selection: $filter) {
                ForEach(IPFilter.allCases) { item in
                    Text(item.title).tag(item)
                }
            }
            .pickerStyle(.segmented)
            .labelsHidden()
            .frame(width: 240)

            if let progress = model.lanScanProgress, progress.total > 0 {
                ProgressView(value: progress.fraction)
                    .frame(maxWidth: 180)
                Text(String(localized: L10n.lanScanProgress(progress.completed, progress.total)))
                    .font(.caption)
                    .monospacedDigit()
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
    }

    private var visibleHosts: [LANHost] {
        switch filter {
        case .all:
            return model.lanScanHosts
        case .used:
            return model.lanScanHosts.filter(\.isUsed)
        case .unused:
            return model.lanScanHosts.filter { $0.status == .unused }
        }
    }

    // MARK: - 结果表格

    private var resultsTable: some View {
        Table(visibleHosts, selection: $selection) {
            TableColumn(String(localized: L10n.lanScanColumnIp)) { host in
                Text(host.ip)
                    .font(.system(.body, design: .monospaced))
            }
            .width(min: 130, ideal: 150)

            TableColumn(String(localized: L10n.tableColumnStatus)) { host in
                HStack(spacing: 6) {
                    Circle()
                        .fill(statusColor(host.status))
                        .frame(width: 7, height: 7)
                    Text(statusTitle(host.status))
                }
            }
            .width(min: 80, ideal: 100)

            TableColumn(String(localized: L10n.lanScanColumnLatency)) { host in
                Text(host.latencyMs.map { String(format: "%.1f ms", $0) } ?? "-")
                    .monospacedDigit()
                    .foregroundStyle(host.latencyMs == nil ? .secondary : .primary)
            }
            .width(min: 70, ideal: 90)

            TableColumn(String(localized: L10n.lanScanColumnMac)) { host in
                Text(host.mac ?? "-")
                    .font(.system(.body, design: .monospaced))
                    .foregroundStyle(host.mac == nil ? .secondary : .primary)
            }
            .width(min: 120, ideal: 160)
        }
    }

    private func statusTitle(_ status: LANHostStatus) -> String {
        switch status {
        case .pending: return String(localized: L10n.lanScanStatusPending)
        case .inUse: return String(localized: L10n.lanScanStatusUsed)
        case .unused: return String(localized: L10n.lanScanStatusUnused)
        }
    }

    private func statusColor(_ status: LANHostStatus) -> Color {
        switch status {
        case .pending: return .secondary
        case .inUse: return .green
        case .unused: return .secondary.opacity(0.5)
        }
    }

    // MARK: - 底部操作

    private var usedCount: Int {
        model.lanScanHosts.filter(\.isUsed).count
    }

    private var unusedCount: Int {
        model.lanScanHosts.filter { $0.status == .unused }.count
    }

    private var selectedUsedIPs: [String] {
        model.lanScanHosts
            .filter { $0.isUsed && selection.contains($0.id) }
            .map(\.ip)
    }

    private var footerBar: some View {
        HStack(spacing: 12) {
            Text(String(localized: L10n.lanScanSummary(usedCount, unusedCount)))
                .font(.callout)
                .foregroundStyle(.secondary)

            Spacer()

            Button(String(localized: L10n.lanScanSelectAllUsed)) {
                filter = .used
                selection = Set(model.lanScanHosts.filter(\.isUsed).map(\.id))
            }
            .disabled(usedCount == 0)

            Button(String(localized: L10n.commonDone)) {
                model.closeLANScanSheet()
            }

            Button(addButtonTitle) {
                addSelectedHosts()
            }
            .keyboardShortcut(.defaultAction)
            .disabled(selectedUsedIPs.isEmpty)
            .help(String(localized: L10n.lanScanAddHelp))
        }
    }

    private var addButtonTitle: String {
        selectedUsedIPs.isEmpty
            ? String(localized: L10n.lanScanAddSelectedNone)
            : String(localized: L10n.lanScanAddSelected(selectedUsedIPs.count))
    }

    private func addSelectedHosts() {
        let ips = selectedUsedIPs
        guard !ips.isEmpty else { return }
        let result = model.addLANHostsToTargets(ips)
        model.closeLANScanSheet()

        guard result.added > 0 else {
            model.alert = AppAlert(
                title: String(localized: L10n.lanScanAlertNoNewTitle),
                message: String(localized: L10n.lanScanAlertNoNewMessage)
            )
            return
        }

        model.start()

        var message = String(localized: L10n.lanScanAlertAddedMessage(result.added))
        if result.skipped > 0 {
            message += String(localized: L10n.lanScanAlertAddedSkipped(result.skipped))
        }
        model.alert = AppAlert(
            title: String(localized: L10n.lanScanAlertAddedTitle),
            message: message
        )
    }
}
