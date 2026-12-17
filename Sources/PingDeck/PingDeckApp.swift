import SwiftUI
import AppKit
import PingCore

/// 直接用 `swift run` 启动时进程没有 App Bundle，需要手动激活才能显示窗口
final class AppDelegate: NSObject, NSApplicationDelegate {
    private var appearanceObservation: NSKeyValueObservation?

    func applicationWillFinishLaunching(_ notification: Notification) {
        let configuration = FileConfigStore().load()
        LanguagePreference.apply(configuration.settings.language)
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        // 已经有实例在跑时激活它并退出自己，避免出现两个窗口、两套配置互相覆盖
        if Self.activateRunningInstance() {
            NSApp.terminate(nil)
            return
        }

        NSApp.setActivationPolicy(.regular)
        if #available(macOS 14.0, *) {
            NSApp.activate()
        } else {
            NSApp.activate(ignoringOtherApps: true)
        }

        applyAppearanceIcon()
        // 系统浅色/深色切换时同步 Dock 与 App Switcher 图标
        appearanceObservation = NSApp.observe(\.effectiveAppearance, options: [.new]) { [weak self] _, _ in
            DispatchQueue.main.async {
                self?.applyAppearanceIcon()
            }
        }
    }

    func applicationWillTerminate(_ notification: Notification) {
        NotchWindowController.shared.stop()
    }

    deinit {
        appearanceObservation?.invalidate()
    }

    private func applyAppearanceIcon() {
        let isDark = NSApp.effectiveAppearance.bestMatch(from: [.aqua, .darkAqua]) == .darkAqua
        let name = isDark ? "AppIcon-Dark" : "AppIcon-Light"
        guard let url = Bundle.main.url(forResource: name, withExtension: "png"),
              let image = NSImage(contentsOf: url) else { return }
        NSApp.applicationIconImage = image
    }

    /// 返回 true 表示已存在其它实例，本进程应当退出
    private static func activateRunningInstance() -> Bool {
        let bundleID = Bundle.main.bundleIdentifier ?? "com.pingdeck.app"
        let current = NSRunningApplication.current
        let others = NSRunningApplication.runningApplications(withBundleIdentifier: bundleID)
            .filter { $0 != current && !$0.isTerminated }
        guard let existing = others.first else { return false }
        existing.activate(options: [.activateAllWindows])
        return true
    }

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        false
    }

    func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
        let targetWindow = WindowCloseInterceptor.shared.mainWindow ?? sender.windows.first(where: { !$0.isStatusBarWindow && !($0 is NSPanel) })
        if !flag || (targetWindow?.isVisible == false) {
            if let targetWindow {
                targetWindow.makeKeyAndOrderFront(nil)
                if #available(macOS 14.0, *) {
                    sender.activate()
                } else {
                    sender.activate(ignoringOtherApps: true)
                }
                return true
            }
        }
        return true
    }
}

@main
struct PingDeckApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var delegate
    @StateObject private var model = PingDeckViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .background(WindowAccessor { window in
                    WindowCloseInterceptor.shared.setup(for: window, model: model)
                })
                .onAppear {
                    NotchWindowController.shared.start(with: model)
                }
                .environmentObject(model)
                .preferredColorScheme(model.settings.appearance.colorScheme)
                .frame(minWidth: 1000, minHeight: 560)
        }
        .defaultSize(width: 1280, height: 760)
        .commands {
            // App 菜单中的“设置…”项，⌘, 打开现有设置 sheet
            CommandGroup(replacing: .appSettings) {
                Button {
                    model.openSettingsSheet()
                } label: {
                    Text(L10n.menuSettings)
                }
                .keyboardShortcut(",", modifiers: .command)
            }
            // 编辑菜单：取消选中，便于恢复「保存全部」的默认范围
            CommandGroup(after: .pasteboard) {
                Divider()
                Button(String(localized: L10n.selectionClear)) {
                    model.clearSelection()
                }
                .keyboardShortcut("a", modifiers: [.command, .shift])
                .disabled(model.selection.isEmpty)
            }
            // 文件菜单：保存结果（⌘S，自动按选中决定范围）与显式的全部/所选导出
            CommandGroup(replacing: .saveItem) {
                Button(String(localized: L10n.toolbarSave)) {
                    ExportSavePanel.present(scope: .automatic, model: model)
                }
                .keyboardShortcut("s", modifiers: .command)
                .disabled(model.targets.isEmpty)

                Divider()

                Button(String(localized: L10n.toolbarExportAll(model.targets.count))) {
                    ExportSavePanel.present(scope: .all, model: model)
                }
                .disabled(model.targets.isEmpty)

                Button(String(localized: L10n.toolbarExportSelected(model.selection.count))) {
                    ExportSavePanel.present(scope: .selection, model: model)
                }
                .disabled(model.selection.isEmpty)
            }
        }

        MenuBarExtra {
            MenuBarPanelView(
                model: model,
                onOpenMainWindow: {
                    let window = WindowCloseInterceptor.shared.mainWindow ?? NSApp.windows.first(where: { !$0.isStatusBarWindow && !($0 is NSPanel) })
                    if let window {
                        window.makeKeyAndOrderFront(nil)
                        if #available(macOS 14.0, *) {
                            NSApp.activate()
                        } else {
                            NSApp.activate(ignoringOtherApps: true)
                        }
                    }
                },
                onOpenSettings: {
                    let window = WindowCloseInterceptor.shared.mainWindow ?? NSApp.windows.first(where: { !$0.isStatusBarWindow && !($0 is NSPanel) })
                    if let window {
                        window.makeKeyAndOrderFront(nil)
                        if #available(macOS 14.0, *) {
                            NSApp.activate()
                        } else {
                            NSApp.activate(ignoringOtherApps: true)
                        }
                    }
                    model.openSettingsSheet()
                }
            )
        } label: {
            MenuBarLabelView(model: model)
        }
        .menuBarExtraStyle(.window)
    }
}

private extension AppearanceMode {
    /// nil 表示跟随系统
    var colorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light: return .light
        case .dark: return .dark
        }
    }
}
