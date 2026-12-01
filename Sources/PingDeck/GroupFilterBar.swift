import SwiftUI
import PingCore

/// 顶部分组过滤胶囊栏与视图切换栏
struct GroupFilterBar: View {
    @EnvironmentObject private var model: PingDeckViewModel

    var body: some View {
        HStack(spacing: 8) {
            // "全部分组" 过滤胶囊
            allFilterPill

            // 各分组过滤胶囊
            ForEach(model.groupSummaries) { summary in
                groupFilterPill(summary)
            }

            Spacer()

            if model.isGroupedView {
                Button {
                    model.expandAllGroups()
                } label: {
                    Label(String(localized: L10n.expandAllGroups), systemImage: "chevron.down.2")
                }
                .buttonStyle(.plain)
                .font(.caption)
                .help(String(localized: L10n.expandAllGroups))

                Button {
                    model.collapseAllGroups()
                } label: {
                    Label(String(localized: L10n.collapseAllGroups), systemImage: "chevron.up.2")
                }
                .buttonStyle(.plain)
                .font(.caption)
                .help(String(localized: L10n.collapseAllGroups))

                Divider().frame(height: 14)
            }

            Picker("", selection: $model.isGroupedView) {
                Label(String(localized: L10n.viewModeFlat), systemImage: "rectangle.grid.1x2")
                    .tag(false)
                Label(String(localized: L10n.viewModeGrouped), systemImage: "square.stack.3d.up")
                    .tag(true)
            }
            .pickerStyle(.segmented)
            .labelsHidden()
            .fixedSize()
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(Color(nsColor: .windowBackgroundColor))
    }

    private var allFilterPill: some View {
        let isSelected = model.selectedGroupFilter == nil
        return Button {
            model.selectedGroupFilter = nil
        } label: {
            HStack(spacing: 4) {
                Text(L10n.filterAllGroups)
                Text("\(model.targets.count)")
                    .monospacedDigit()
                    .foregroundStyle(isSelected ? Color.white.opacity(0.9) : Color.secondary)
            }
            .font(.caption)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(
                Capsule()
                    .fill(isSelected ? Color.accentColor : Color.secondary.opacity(0.12))
            )
            .foregroundStyle(isSelected ? Color.white : Color.primary)
        }
        .buttonStyle(.plain)
    }

    private func groupFilterPill(_ summary: GroupSummary) -> some View {
        let isSelected = model.selectedGroupFilter == summary.name
        let fill = summary.color?.color ?? Color.accentColor
        let selectedText: Color = summary.color == .yellow ? .black : .white
        return Button {
            if isSelected {
                model.selectedGroupFilter = nil
            } else {
                model.selectedGroupFilter = summary.name
            }
        } label: {
            HStack(spacing: 5) {
                if let color = summary.color {
                    Circle()
                        .fill(isSelected ? selectedText.opacity(0.9) : color.color)
                        .frame(width: 8, height: 8)
                }
                Text(summary.name.isEmpty ? String(localized: L10n.groupDefaultName) : summary.name)
                    .font(.caption)
                    .lineLimit(1)
                Text("\(summary.count)")
                    .font(.caption)
                    .monospacedDigit()
                    .foregroundStyle(isSelected ? selectedText.opacity(0.9) : Color.secondary)
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(
                Capsule()
                    .fill(isSelected ? fill : Color.secondary.opacity(0.12))
            )
            .overlay(
                Capsule()
                    .strokeBorder(
                        isSelected ? Color.clear : (summary.color?.color.opacity(0.3) ?? Color.clear),
                        lineWidth: 1
                    )
            )
            .foregroundStyle(isSelected ? selectedText : Color.primary)
        }
        .buttonStyle(.plain)
        .help(summary.name.isEmpty ? String(localized: L10n.groupDefaultName) : summary.name)
    }
}
