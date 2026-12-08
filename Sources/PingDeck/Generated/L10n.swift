// Auto-generated from Sources/PingDeck/Resources/Localizable.xcstrings.
// Run scripts/generate-localization-symbols.sh after changing the catalog.
// Do not edit manually.

import Foundation

private nonisolated let l10nBundle = Foundation.Bundle.module
private nonisolated let l10nBundleDescription = LocalizedStringResource.BundleDescription.atURL(l10nBundle.bundleURL)

enum L10n {
    /**
     Add targets: save group color button
     
     Localized string for key “add.saveGroupColor” in table “Localizable.xcstrings”.
     */
    static var addSaveGroupColor: LocalizedStringResource {
        LocalizedStringResource("add.saveGroupColor", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Add target alert fallback message
     
     Localized string for key “alert.addFailed.defaultMessage” in table “Localizable.xcstrings”.
     */
    static var alertAddFailedDefaultMessage: LocalizedStringResource {
        LocalizedStringResource("alert.addFailed.defaultMessage", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Add target failure alert title
     
     Localized string for key “alert.addFailed.title” in table “Localizable.xcstrings”.
     */
    static var alertAddFailedTitle: LocalizedStringResource {
        LocalizedStringResource("alert.addFailed.title", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Concurrency adjustment message at limit
     
     Localized string for key “alert.concurrency.atLimit” in table “Localizable.xcstrings”.
     */
    static func alertConcurrencyAtLimit(_ arg1: Int, _ arg2: Int, _ arg3: Int, _ arg4: Int) -> LocalizedStringResource {
        LocalizedStringResource("alert.concurrency.atLimit", defaultValue: "\(arg1, specifier: "%lld")\(arg2, specifier: "%lld")\(arg3, specifier: "%lld")\(arg4, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Concurrency adjustment message below limit
     
     Localized string for key “alert.concurrency.belowLimit” in table “Localizable.xcstrings”.
     */
    static func alertConcurrencyBelowLimit(_ arg1: Int, _ arg2: Int, _ arg3: Int) -> LocalizedStringResource {
        LocalizedStringResource("alert.concurrency.belowLimit", defaultValue: "\(arg1, specifier: "%lld")\(arg2, specifier: "%lld")\(arg3, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Concurrency adjustment alert title
     
     Localized string for key “alert.concurrency.title” in table “Localizable.xcstrings”.
     */
    static var alertConcurrencyTitle: LocalizedStringResource {
        LocalizedStringResource("alert.concurrency.title", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Alert banner dismiss button help
     
     Localized string for key “alert.dismiss.help” in table “Localizable.xcstrings”.
     */
    static var alertDismissHelp: LocalizedStringResource {
        LocalizedStringResource("alert.dismiss.help", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Generic error alert title
     
     Localized string for key “alert.error.title” in table “Localizable.xcstrings”.
     */
    static var alertErrorTitle: LocalizedStringResource {
        LocalizedStringResource("alert.error.title", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Export failure alert title
     
     Localized string for key “alert.exportFailed.title” in table “Localizable.xcstrings”.
     */
    static var alertExportFailedTitle: LocalizedStringResource {
        LocalizedStringResource("alert.exportFailed.title", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Bulk import completion message
     
     Localized string for key “alert.import.completed.message” in table “Localizable.xcstrings”.
     */
    static func alertImportCompletedMessage(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("alert.import.completed.message", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Bulk import completion skipped message
     
     Localized string for key “alert.import.completed.skipped” in table “Localizable.xcstrings”.
     */
    static func alertImportCompletedSkipped(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("alert.import.completed.skipped", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Bulk import completion alert title
     
     Localized string for key “alert.import.completed.title” in table “Localizable.xcstrings”.
     */
    static var alertImportCompletedTitle: LocalizedStringResource {
        LocalizedStringResource("alert.import.completed.title", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Language saved alert message
     
     Localized string for key “alert.language.pending.message” in table “Localizable.xcstrings”.
     */
    static var alertLanguagePendingMessage: LocalizedStringResource {
        LocalizedStringResource("alert.language.pending.message", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Language saved alert title
     
     Localized string for key “alert.language.pending.title” in table “Localizable.xcstrings”.
     */
    static var alertLanguagePendingTitle: LocalizedStringResource {
        LocalizedStringResource("alert.language.pending.title", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Save configuration failure alert title
     
     Localized string for key “alert.saveFailed.title” in table “Localizable.xcstrings”.
     */
    static var alertSaveFailedTitle: LocalizedStringResource {
        LocalizedStringResource("alert.saveFailed.title", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Add target alert message for expanded range
     
     Localized string for key “alert.targetsAdded.message” in table “Localizable.xcstrings”.
     */
    static var alertTargetsAddedMessage: LocalizedStringResource {
        LocalizedStringResource("alert.targetsAdded.message", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Add target alert title with expanded count
     
     Localized string for key “alert.targetsAdded.title” in table “Localizable.xcstrings”.
     */
    static func alertTargetsAddedTitle(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("alert.targetsAdded.title", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Build-time smoke test for generated String Catalog symbols.
     
     Localized string for key “app.name.smoke” in table “Localizable.xcstrings”.
     */
    static var appNameSmoke: LocalizedStringResource {
        LocalizedStringResource("app.name.smoke", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Appearance option: dark
     
     Localized string for key “appearance.dark” in table “Localizable.xcstrings”.
     */
    static var appearanceDark: LocalizedStringResource {
        LocalizedStringResource("appearance.dark", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Appearance option: light
     
     Localized string for key “appearance.light” in table “Localizable.xcstrings”.
     */
    static var appearanceLight: LocalizedStringResource {
        LocalizedStringResource("appearance.light", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Appearance option: follow system
     
     Localized string for key “appearance.system” in table “Localizable.xcstrings”.
     */
    static var appearanceSystem: LocalizedStringResource {
        LocalizedStringResource("appearance.system", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Bulk import group field label
     
     Localized string for key “bulkImport.group” in table “Localizable.xcstrings”.
     */
    static var bulkImportGroup: LocalizedStringResource {
        LocalizedStringResource("bulkImport.group", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Close window dialog button to keep running in background
     
     Localized string for key “closeDialog.keepRunning” in table “Localizable.xcstrings”.
     */
    static var closeDialogKeepRunning: LocalizedStringResource {
        LocalizedStringResource("closeDialog.keepRunning", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Close window dialog informative message
     
     Localized string for key “closeDialog.message” in table “Localizable.xcstrings”.
     */
    static var closeDialogMessage: LocalizedStringResource {
        LocalizedStringResource("closeDialog.message", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Close window dialog suppression checkbox label to remember choice
     
     Localized string for key “closeDialog.remember” in table “Localizable.xcstrings”.
     */
    static var closeDialogRemember: LocalizedStringResource {
        LocalizedStringResource("closeDialog.remember", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Close window dialog button to quit application
     
     Localized string for key “closeDialog.terminate” in table “Localizable.xcstrings”.
     */
    static var closeDialogTerminate: LocalizedStringResource {
        LocalizedStringResource("closeDialog.terminate", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Close window dialog title
     
     Localized string for key “closeDialog.title” in table “Localizable.xcstrings”.
     */
    static var closeDialogTitle: LocalizedStringResource {
        LocalizedStringResource("closeDialog.title", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Collapse all group sections
     
     Localized string for key “collapse.allGroups” in table “Localizable.xcstrings”.
     */
    static var collapseAllGroups: LocalizedStringResource {
        LocalizedStringResource("collapse.allGroups", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Color tag name: blue
     
     Localized string for key “color.blue” in table “Localizable.xcstrings”.
     */
    static var colorBlue: LocalizedStringResource {
        LocalizedStringResource("color.blue", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Color tag name: gray
     
     Localized string for key “color.gray” in table “Localizable.xcstrings”.
     */
    static var colorGray: LocalizedStringResource {
        LocalizedStringResource("color.gray", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Color tag name: green
     
     Localized string for key “color.green” in table “Localizable.xcstrings”.
     */
    static var colorGreen: LocalizedStringResource {
        LocalizedStringResource("color.green", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Color tag name: orange
     
     Localized string for key “color.orange” in table “Localizable.xcstrings”.
     */
    static var colorOrange: LocalizedStringResource {
        LocalizedStringResource("color.orange", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Color tag name: purple
     
     Localized string for key “color.purple” in table “Localizable.xcstrings”.
     */
    static var colorPurple: LocalizedStringResource {
        LocalizedStringResource("color.purple", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Color tag name: red
     
     Localized string for key “color.red” in table “Localizable.xcstrings”.
     */
    static var colorRed: LocalizedStringResource {
        LocalizedStringResource("color.red", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Color tag name: yellow
     
     Localized string for key “color.yellow” in table “Localizable.xcstrings”.
     */
    static var colorYellow: LocalizedStringResource {
        LocalizedStringResource("color.yellow", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Generic cancel button
     
     Localized string for key “common.cancel” in table “Localizable.xcstrings”.
     */
    static var commonCancel: LocalizedStringResource {
        LocalizedStringResource("common.cancel", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Generic done button
     
     Localized string for key “common.done” in table “Localizable.xcstrings”.
     */
    static var commonDone: LocalizedStringResource {
        LocalizedStringResource("common.done", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Generic off state
     
     Localized string for key “common.off” in table “Localizable.xcstrings”.
     */
    static var commonOff: LocalizedStringResource {
        LocalizedStringResource("common.off", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Generic save button
     
     Localized string for key “common.save” in table “Localizable.xcstrings”.
     */
    static var commonSave: LocalizedStringResource {
        LocalizedStringResource("common.save", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Clear all targets confirmation button
     
     Localized string for key “confirm.clearAll.confirm” in table “Localizable.xcstrings”.
     */
    static var confirmClearAllConfirm: LocalizedStringResource {
        LocalizedStringResource("confirm.clearAll.confirm", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Clear all targets confirmation title
     
     Localized string for key “confirm.clearAll.title” in table “Localizable.xcstrings”.
     */
    static func confirmClearAllTitle(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("confirm.clearAll.title", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail panel: clear history button
     
     Localized string for key “detail.clear” in table “Localizable.xcstrings”.
     */
    static var detailClear: LocalizedStringResource {
        LocalizedStringResource("detail.clear", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail history column: latency
     
     Localized string for key “detail.column.latency” in table “Localizable.xcstrings”.
     */
    static var detailColumnLatency: LocalizedStringResource {
        LocalizedStringResource("detail.column.latency", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail history column: message
     
     Localized string for key “detail.column.message” in table “Localizable.xcstrings”.
     */
    static var detailColumnMessage: LocalizedStringResource {
        LocalizedStringResource("detail.column.message", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail history column: outcome
     
     Localized string for key “detail.column.outcome” in table “Localizable.xcstrings”.
     */
    static var detailColumnOutcome: LocalizedStringResource {
        LocalizedStringResource("detail.column.outcome", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail history column: peer address
     
     Localized string for key “detail.column.peer” in table “Localizable.xcstrings”.
     */
    static var detailColumnPeer: LocalizedStringResource {
        LocalizedStringResource("detail.column.peer", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail history column: sequence number
     
     Localized string for key “detail.column.seq” in table “Localizable.xcstrings”.
     */
    static var detailColumnSeq: LocalizedStringResource {
        LocalizedStringResource("detail.column.seq", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail history column: time
     
     Localized string for key “detail.column.time” in table “Localizable.xcstrings”.
     */
    static var detailColumnTime: LocalizedStringResource {
        LocalizedStringResource("detail.column.time", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail history column: TTL
     
     Localized string for key “detail.column.ttl” in table “Localizable.xcstrings”.
     */
    static var detailColumnTtl: LocalizedStringResource {
        LocalizedStringResource("detail.column.ttl", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail panel: empty history hint
     
     Localized string for key “detail.empty” in table “Localizable.xcstrings”.
     */
    static var detailEmpty: LocalizedStringResource {
        LocalizedStringResource("detail.empty", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail panel: number of recorded probes
     
     Localized string for key “detail.header.records” in table “Localizable.xcstrings”.
     */
    static func detailHeaderRecords(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("detail.header.records", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail outcome: failure
     
     Localized string for key “detail.outcome.failure” in table “Localizable.xcstrings”.
     */
    static var detailOutcomeFailure: LocalizedStringResource {
        LocalizedStringResource("detail.outcome.failure", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail outcome: reply
     
     Localized string for key “detail.outcome.reply” in table “Localizable.xcstrings”.
     */
    static var detailOutcomeReply: LocalizedStringResource {
        LocalizedStringResource("detail.outcome.reply", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail outcome: timeout
     
     Localized string for key “detail.outcome.timeout” in table “Localizable.xcstrings”.
     */
    static var detailOutcomeTimeout: LocalizedStringResource {
        LocalizedStringResource("detail.outcome.timeout", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail outcome: unreachable
     
     Localized string for key “detail.outcome.unreachable” in table “Localizable.xcstrings”.
     */
    static var detailOutcomeUnreachable: LocalizedStringResource {
        LocalizedStringResource("detail.outcome.unreachable", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail panel: average latency
     
     Localized string for key “detail.property.average” in table “Localizable.xcstrings”.
     */
    static var detailPropertyAverage: LocalizedStringResource {
        LocalizedStringResource("detail.property.average", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail panel: group property
     
     Localized string for key “detail.property.group” in table “Localizable.xcstrings”.
     */
    static var detailPropertyGroup: LocalizedStringResource {
        LocalizedStringResource("detail.property.group", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail panel: last failure time
     
     Localized string for key “detail.property.lastFailure” in table “Localizable.xcstrings”.
     */
    static var detailPropertyLastFailure: LocalizedStringResource {
        LocalizedStringResource("detail.property.lastFailure", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail panel: last response time
     
     Localized string for key “detail.property.lastResponse” in table “Localizable.xcstrings”.
     */
    static var detailPropertyLastResponse: LocalizedStringResource {
        LocalizedStringResource("detail.property.lastResponse", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail panel: loss rate
     
     Localized string for key “detail.property.loss” in table “Localizable.xcstrings”.
     */
    static var detailPropertyLoss: LocalizedStringResource {
        LocalizedStringResource("detail.property.loss", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail panel: maximum latency
     
     Localized string for key “detail.property.maximum” in table “Localizable.xcstrings”.
     */
    static var detailPropertyMaximum: LocalizedStringResource {
        LocalizedStringResource("detail.property.maximum", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail panel: minimum latency
     
     Localized string for key “detail.property.minimum” in table “Localizable.xcstrings”.
     */
    static var detailPropertyMinimum: LocalizedStringResource {
        LocalizedStringResource("detail.property.minimum", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Detail panel: success and failure counts
     
     Localized string for key “detail.property.successFailure” in table “Localizable.xcstrings”.
     */
    static var detailPropertySuccessFailure: LocalizedStringResource {
        LocalizedStringResource("detail.property.successFailure", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target editor enabled toggle
     
     Localized string for key “editor.enabled” in table “Localizable.xcstrings”.
     */
    static var editorEnabled: LocalizedStringResource {
        LocalizedStringResource("editor.enabled", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target editor host label when ranges allowed
     
     Localized string for key “editor.host.label.range” in table “Localizable.xcstrings”.
     */
    static var editorHostLabelRange: LocalizedStringResource {
        LocalizedStringResource("editor.host.label.range", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target editor host label when editing
     
     Localized string for key “editor.host.label.single” in table “Localizable.xcstrings”.
     */
    static var editorHostLabelSingle: LocalizedStringResource {
        LocalizedStringResource("editor.host.label.single", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target editor host placeholder when ranges allowed
     
     Localized string for key “editor.host.placeholder.range” in table “Localizable.xcstrings”.
     */
    static var editorHostPlaceholderRange: LocalizedStringResource {
        LocalizedStringResource("editor.host.placeholder.range", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target editor host placeholder when editing
     
     Localized string for key “editor.host.placeholder.single” in table “Localizable.xcstrings”.
     */
    static var editorHostPlaceholderSingle: LocalizedStringResource {
        LocalizedStringResource("editor.host.placeholder.single", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target editor note label
     
     Localized string for key “editor.note” in table “Localizable.xcstrings”.
     */
    static var editorNote: LocalizedStringResource {
        LocalizedStringResource("editor.note", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target editor note placeholder
     
     Localized string for key “editor.note.placeholder” in table “Localizable.xcstrings”.
     */
    static var editorNotePlaceholder: LocalizedStringResource {
        LocalizedStringResource("editor.note.placeholder", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target editor range expansion preview
     
     Localized string for key “editor.preview.count” in table “Localizable.xcstrings”.
     */
    static func editorPreviewCount(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("editor.preview.count", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target editor range input rejection in edit mode
     
     Localized string for key “editor.rangeNotAllowed” in table “Localizable.xcstrings”.
     */
    static var editorRangeNotAllowed: LocalizedStringResource {
        LocalizedStringResource("editor.rangeNotAllowed", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target editor title when adding
     
     Localized string for key “editor.title.add” in table “Localizable.xcstrings”.
     */
    static var editorTitleAdd: LocalizedStringResource {
        LocalizedStringResource("editor.title.add", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target editor title when editing
     
     Localized string for key “editor.title.edit” in table “Localizable.xcstrings”.
     */
    static var editorTitleEdit: LocalizedStringResource {
        LocalizedStringResource("editor.title.edit", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Ping engine: failed to launch probe for host
     
     Localized string for key “engine.launchFailed” in table “Localizable.xcstrings”.
     */
    static func engineLaunchFailed(_ arg1: String, _ arg2: String) -> LocalizedStringResource {
        LocalizedStringResource("engine.launchFailed", defaultValue: "\(arg1)\(arg2)", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Ping engine: ping process exited with non-zero code
     
     Localized string for key “engine.processExited” in table “Localizable.xcstrings”.
     */
    static func engineProcessExited(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("engine.processExited", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Expand all group sections
     
     Localized string for key “expand.allGroups” in table “Localizable.xcstrings”.
     */
    static var expandAllGroups: LocalizedStringResource {
        LocalizedStringResource("expand.allGroups", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Export column: average latency
     
     Localized string for key “export.column.averageLatency” in table “Localizable.xcstrings”.
     */
    static var exportColumnAverageLatency: LocalizedStringResource {
        LocalizedStringResource("export.column.averageLatency", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Export column: latest latency
     
     Localized string for key “export.column.lastLatency” in table “Localizable.xcstrings”.
     */
    static var exportColumnLastLatency: LocalizedStringResource {
        LocalizedStringResource("export.column.lastLatency", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Export column: last response time
     
     Localized string for key “export.column.lastResponse” in table “Localizable.xcstrings”.
     */
    static var exportColumnLastResponse: LocalizedStringResource {
        LocalizedStringResource("export.column.lastResponse", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Export column: loss rate
     
     Localized string for key “export.column.lossRate” in table “Localizable.xcstrings”.
     */
    static var exportColumnLossRate: LocalizedStringResource {
        LocalizedStringResource("export.column.lossRate", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Export column: maximum latency
     
     Localized string for key “export.column.maxLatency” in table “Localizable.xcstrings”.
     */
    static var exportColumnMaxLatency: LocalizedStringResource {
        LocalizedStringResource("export.column.maxLatency", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Export column: minimum latency
     
     Localized string for key “export.column.minLatency” in table “Localizable.xcstrings”.
     */
    static var exportColumnMinLatency: LocalizedStringResource {
        LocalizedStringResource("export.column.minLatency", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Export column: note
     
     Localized string for key “export.column.note” in table “Localizable.xcstrings”.
     */
    static var exportColumnNote: LocalizedStringResource {
        LocalizedStringResource("export.column.note", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Export column: status
     
     Localized string for key “export.column.status” in table “Localizable.xcstrings”.
     */
    static var exportColumnStatus: LocalizedStringResource {
        LocalizedStringResource("export.column.status", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Export column: host
     
     Localized string for key “export.column.target” in table “Localizable.xcstrings”.
     */
    static var exportColumnTarget: LocalizedStringResource {
        LocalizedStringResource("export.column.target", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Save panel: file format picker label
     
     Localized string for key “export.format” in table “Localizable.xcstrings”.
     */
    static var exportFormat: LocalizedStringResource {
        LocalizedStringResource("export.format", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Markdown export timestamp label
     
     Localized string for key “export.markdown.exportedAt” in table “Localizable.xcstrings”.
     */
    static var exportMarkdownExportedAt: LocalizedStringResource {
        LocalizedStringResource("export.markdown.exportedAt", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Markdown export title
     
     Localized string for key “export.markdown.title” in table “Localizable.xcstrings”.
     */
    static var exportMarkdownTitle: LocalizedStringResource {
        LocalizedStringResource("export.markdown.title", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Export summary line
     
     Localized string for key “export.summary” in table “Localizable.xcstrings”.
     */
    static func exportSummary(_ arg1: Int, _ arg2: Int, _ arg3: Int, _ arg4: Int) -> LocalizedStringResource {
        LocalizedStringResource("export.summary", defaultValue: "\(arg1, specifier: "%lld")\(arg2, specifier: "%lld")\(arg3, specifier: "%lld")\(arg4, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Group filter: all groups
     
     Localized string for key “filter.allGroups” in table “Localizable.xcstrings”.
     */
    static var filterAllGroups: LocalizedStringResource {
        LocalizedStringResource("filter.allGroups", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Group color label
     
     Localized string for key “group.color” in table “Localizable.xcstrings”.
     */
    static var groupColor: LocalizedStringResource {
        LocalizedStringResource("group.color", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Group color: requires a group name
     
     Localized string for key “group.color.hint” in table “Localizable.xcstrings”.
     */
    static var groupColorHint: LocalizedStringResource {
        LocalizedStringResource("group.color.hint", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Group color: no color
     
     Localized string for key “group.color.none” in table “Localizable.xcstrings”.
     */
    static var groupColorNone: LocalizedStringResource {
        LocalizedStringResource("group.color.none", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Group column title in table
     
     Localized string for key “group.columnTitle” in table “Localizable.xcstrings”.
     */
    static var groupColumnTitle: LocalizedStringResource {
        LocalizedStringResource("group.columnTitle", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Default fallback group name
     
     Localized string for key “group.defaultName” in table “Localizable.xcstrings”.
     */
    static var groupDefaultName: LocalizedStringResource {
        LocalizedStringResource("group.defaultName", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Bulk import confirm button for append
     
     Localized string for key “import.confirm.append” in table “Localizable.xcstrings”.
     */
    static func importConfirmAppend(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("import.confirm.append", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Bulk import confirm button for replace
     
     Localized string for key “import.confirm.replace” in table “Localizable.xcstrings”.
     */
    static func importConfirmReplace(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("import.confirm.replace", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Bulk import help text
     
     Localized string for key “import.description” in table “Localizable.xcstrings”.
     */
    static var importDescription: LocalizedStringResource {
        LocalizedStringResource("import.description", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Bulk import example text
     
     Localized string for key “import.example” in table “Localizable.xcstrings”.
     */
    static var importExample: LocalizedStringResource {
        LocalizedStringResource("import.example", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Add targets: append option checkbox
     
     Localized string for key “import.mode.append.toggle” in table “Localizable.xcstrings”.
     */
    static var importModeAppendToggle: LocalizedStringResource {
        LocalizedStringResource("import.mode.append.toggle", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Add targets: append option checkbox with existing target count
     
     Localized string for key “import.mode.append.toggle.withCount” in table “Localizable.xcstrings”.
     */
    static func importModeAppendToggleWithCount(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("import.mode.append.toggle.withCount", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Bulk import: duplicate target
     
     Localized string for key “import.rejected.duplicate” in table “Localizable.xcstrings”.
     */
    static var importRejectedDuplicate: LocalizedStringResource {
        LocalizedStringResource("import.rejected.duplicate", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Bulk import: rejected line with line number, text and reason
     
     Localized string for key “import.rejected.line” in table “Localizable.xcstrings”.
     */
    static func importRejectedLine(_ arg1: Int, _ arg2: String, _ arg3: String) -> LocalizedStringResource {
        LocalizedStringResource("import.rejected.line", defaultValue: "\(arg1, specifier: "%lld")\(arg2)\(arg3)", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Bulk import preview summary
     
     Localized string for key “import.summary” in table “Localizable.xcstrings”.
     */
    static func importSummary(_ arg1: Int, _ arg2: Int) -> LocalizedStringResource {
        LocalizedStringResource("import.summary", defaultValue: "\(arg1, specifier: "%lld")\(arg2, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Bulk import sheet title
     
     Localized string for key “import.title” in table “Localizable.xcstrings”.
     */
    static var importTitle: LocalizedStringResource {
        LocalizedStringResource("import.title", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan add selected addresses button help
     
     Localized string for key “lanScan.add.help” in table “Localizable.xcstrings”.
     */
    static var lanScanAddHelp: LocalizedStringResource {
        LocalizedStringResource("lanScan.add.help", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan button to add selected used addresses with count
     
     Localized string for key “lanScan.addSelected” in table “Localizable.xcstrings”.
     */
    static func lanScanAddSelected(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("lanScan.addSelected", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan add button label when nothing is selected
     
     Localized string for key “lanScan.addSelected.none” in table “Localizable.xcstrings”.
     */
    static var lanScanAddSelectedNone: LocalizedStringResource {
        LocalizedStringResource("lanScan.addSelected.none", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan success alert message after adding targets
     
     Localized string for key “lanScan.alert.added.message” in table “Localizable.xcstrings”.
     */
    static func lanScanAlertAddedMessage(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("lanScan.alert.added.message", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan success alert message for skipped duplicate targets
     
     Localized string for key “lanScan.alert.added.skipped” in table “Localizable.xcstrings”.
     */
    static func lanScanAlertAddedSkipped(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("lanScan.alert.added.skipped", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan success alert title after adding targets
     
     Localized string for key “lanScan.alert.added.title” in table “Localizable.xcstrings”.
     */
    static var lanScanAlertAddedTitle: LocalizedStringResource {
        LocalizedStringResource("lanScan.alert.added.title", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan alert message when all selected addresses already exist
     
     Localized string for key “lanScan.alert.noNew.message” in table “Localizable.xcstrings”.
     */
    static var lanScanAlertNoNewMessage: LocalizedStringResource {
        LocalizedStringResource("lanScan.alert.noNew.message", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan alert title when all selected addresses already exist
     
     Localized string for key “lanScan.alert.noNew.title” in table “Localizable.xcstrings”.
     */
    static var lanScanAlertNoNewTitle: LocalizedStringResource {
        LocalizedStringResource("lanScan.alert.noNew.title", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan table column for IP address
     
     Localized string for key “lanScan.column.ip” in table “Localizable.xcstrings”.
     */
    static var lanScanColumnIp: LocalizedStringResource {
        LocalizedStringResource("lanScan.column.ip", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan table column for latency
     
     Localized string for key “lanScan.column.latency” in table “Localizable.xcstrings”.
     */
    static var lanScanColumnLatency: LocalizedStringResource {
        LocalizedStringResource("lanScan.column.latency", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan table column for MAC address
     
     Localized string for key “lanScan.column.mac” in table “Localizable.xcstrings”.
     */
    static var lanScanColumnMac: LocalizedStringResource {
        LocalizedStringResource("lanScan.column.mac", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan hint shown before any scan result exists
     
     Localized string for key “lanScan.emptyHint” in table “Localizable.xcstrings”.
     */
    static var lanScanEmptyHint: LocalizedStringResource {
        LocalizedStringResource("lanScan.emptyHint", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan validation error for an empty subnet
     
     Localized string for key “lanScan.error.empty” in table “Localizable.xcstrings”.
     */
    static var lanScanErrorEmpty: LocalizedStringResource {
        LocalizedStringResource("lanScan.error.empty", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan validation error when the subnet has too many addresses
     
     Localized string for key “lanScan.error.tooLarge” in table “Localizable.xcstrings”.
     */
    static func lanScanErrorTooLarge(_ arg1: Int, _ arg2: Int) -> LocalizedStringResource {
        LocalizedStringResource("lanScan.error.tooLarge", defaultValue: "\(arg1, specifier: "%lld")\(arg2, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan filter for all addresses
     
     Localized string for key “lanScan.filter.all” in table “Localizable.xcstrings”.
     */
    static var lanScanFilterAll: LocalizedStringResource {
        LocalizedStringResource("lanScan.filter.all", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan filter for unused addresses
     
     Localized string for key “lanScan.filter.unused” in table “Localizable.xcstrings”.
     */
    static var lanScanFilterUnused: LocalizedStringResource {
        LocalizedStringResource("lanScan.filter.unused", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan filter for used addresses
     
     Localized string for key “lanScan.filter.used” in table “Localizable.xcstrings”.
     */
    static var lanScanFilterUsed: LocalizedStringResource {
        LocalizedStringResource("lanScan.filter.used", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan interface menu help
     
     Localized string for key “lanScan.interface.menuHelp” in table “Localizable.xcstrings”.
     */
    static var lanScanInterfaceMenuHelp: LocalizedStringResource {
        LocalizedStringResource("lanScan.interface.menuHelp", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan interface menu item that exceeds the scan limit
     
     Localized string for key “lanScan.interface.tooLarge” in table “Localizable.xcstrings”.
     */
    static func lanScanInterfaceTooLarge(_ arg1: String) -> LocalizedStringResource {
        LocalizedStringResource("lanScan.interface.tooLarge", defaultValue: "\(arg1)", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan detection method hint
     
     Localized string for key “lanScan.method.help” in table “Localizable.xcstrings”.
     */
    static var lanScanMethodHelp: LocalizedStringResource {
        LocalizedStringResource("lanScan.method.help", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan interface menu shown when no interface is detected
     
     Localized string for key “lanScan.noInterface” in table “Localizable.xcstrings”.
     */
    static var lanScanNoInterface: LocalizedStringResource {
        LocalizedStringResource("lanScan.noInterface", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan progress with completed and total counts
     
     Localized string for key “lanScan.progress” in table “Localizable.xcstrings”.
     */
    static func lanScanProgress(_ arg1: Int, _ arg2: Int) -> LocalizedStringResource {
        LocalizedStringResource("lanScan.progress", defaultValue: "\(arg1, specifier: "%lld")\(arg2, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan button that selects all used addresses
     
     Localized string for key “lanScan.selectAllUsed” in table “Localizable.xcstrings”.
     */
    static var lanScanSelectAllUsed: LocalizedStringResource {
        LocalizedStringResource("lanScan.selectAllUsed", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan start button
     
     Localized string for key “lanScan.start” in table “Localizable.xcstrings”.
     */
    static var lanScanStart: LocalizedStringResource {
        LocalizedStringResource("lanScan.start", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan host status while waiting for a probe result
     
     Localized string for key “lanScan.status.pending” in table “Localizable.xcstrings”.
     */
    static var lanScanStatusPending: LocalizedStringResource {
        LocalizedStringResource("lanScan.status.pending", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan host status for an unused address
     
     Localized string for key “lanScan.status.unused” in table “Localizable.xcstrings”.
     */
    static var lanScanStatusUnused: LocalizedStringResource {
        LocalizedStringResource("lanScan.status.unused", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan host status for an occupied address
     
     Localized string for key “lanScan.status.used” in table “Localizable.xcstrings”.
     */
    static var lanScanStatusUsed: LocalizedStringResource {
        LocalizedStringResource("lanScan.status.used", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan stop button
     
     Localized string for key “lanScan.stop” in table “Localizable.xcstrings”.
     */
    static var lanScanStop: LocalizedStringResource {
        LocalizedStringResource("lanScan.stop", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan subnet input label
     
     Localized string for key “lanScan.subnet.label” in table “Localizable.xcstrings”.
     */
    static var lanScanSubnetLabel: LocalizedStringResource {
        LocalizedStringResource("lanScan.subnet.label", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan subnet input placeholder
     
     Localized string for key “lanScan.subnet.placeholder” in table “Localizable.xcstrings”.
     */
    static var lanScanSubnetPlaceholder: LocalizedStringResource {
        LocalizedStringResource("lanScan.subnet.placeholder", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan summary with used and unused counts
     
     Localized string for key “lanScan.summary” in table “Localizable.xcstrings”.
     */
    static func lanScanSummary(_ arg1: Int, _ arg2: Int) -> LocalizedStringResource {
        LocalizedStringResource("lanScan.summary", defaultValue: "\(arg1, specifier: "%lld")\(arg2, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan sheet title and toolbar button
     
     Localized string for key “lanScan.title” in table “Localizable.xcstrings”.
     */
    static var lanScanTitle: LocalizedStringResource {
        LocalizedStringResource("lanScan.title", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     LAN scan toolbar button help
     
     Localized string for key “lanScan.toolbar.help” in table “Localizable.xcstrings”.
     */
    static var lanScanToolbarHelp: LocalizedStringResource {
        LocalizedStringResource("lanScan.toolbar.help", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Restart later button
     
     Localized string for key “language.restartPrompt.later” in table “Localizable.xcstrings”.
     */
    static var languageRestartPromptLater: LocalizedStringResource {
        LocalizedStringResource("language.restartPrompt.later", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Prompt message after changing language
     
     Localized string for key “language.restartPrompt.message” in table “Localizable.xcstrings”.
     */
    static var languageRestartPromptMessage: LocalizedStringResource {
        LocalizedStringResource("language.restartPrompt.message", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Restart immediately button
     
     Localized string for key “language.restartPrompt.now” in table “Localizable.xcstrings”.
     */
    static var languageRestartPromptNow: LocalizedStringResource {
        LocalizedStringResource("language.restartPrompt.now", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Prompt title after changing language
     
     Localized string for key “language.restartPrompt.title” in table “Localizable.xcstrings”.
     */
    static var languageRestartPromptTitle: LocalizedStringResource {
        LocalizedStringResource("language.restartPrompt.title", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Language option: follow system
     
     Localized string for key “language.system” in table “Localizable.xcstrings”.
     */
    static var languageSystem: LocalizedStringResource {
        LocalizedStringResource("language.system", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     App menu Settings item
     
     Localized string for key “menu.settings” in table “Localizable.xcstrings”.
     */
    static var menuSettings: LocalizedStringResource {
        LocalizedStringResource("menu.settings", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Menu bar panel message when all monitored targets are normal
     
     Localized string for key “menuBar.allNormal” in table “Localizable.xcstrings”.
     */
    static var menuBarAllNormal: LocalizedStringResource {
        LocalizedStringResource("menuBar.allNormal", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Menu bar panel average latency label
     
     Localized string for key “menuBar.avgLatency” in table “Localizable.xcstrings”.
     */
    static var menuBarAvgLatency: LocalizedStringResource {
        LocalizedStringResource("menuBar.avgLatency", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Menu bar panel online rate label
     
     Localized string for key “menuBar.onlineRate” in table “Localizable.xcstrings”.
     */
    static var menuBarOnlineRate: LocalizedStringResource {
        LocalizedStringResource("menuBar.onlineRate", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Menu bar panel button to open main window
     
     Localized string for key “menuBar.openMainWindow” in table “Localizable.xcstrings”.
     */
    static var menuBarOpenMainWindow: LocalizedStringResource {
        LocalizedStringResource("menuBar.openMainWindow", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Menu bar panel overview section title
     
     Localized string for key “menuBar.overviewTitle” in table “Localizable.xcstrings”.
     */
    static var menuBarOverviewTitle: LocalizedStringResource {
        LocalizedStringResource("menuBar.overviewTitle", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Menu bar panel button to pause ping engine
     
     Localized string for key “menuBar.pausePing” in table “Localizable.xcstrings”.
     */
    static var menuBarPausePing: LocalizedStringResource {
        LocalizedStringResource("menuBar.pausePing", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Menu bar panel button to quit PingDeck
     
     Localized string for key “menuBar.quit” in table “Localizable.xcstrings”.
     */
    static var menuBarQuit: LocalizedStringResource {
        LocalizedStringResource("menuBar.quit", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Menu bar panel recent problems section title
     
     Localized string for key “menuBar.recentProblems” in table “Localizable.xcstrings”.
     */
    static var menuBarRecentProblems: LocalizedStringResource {
        LocalizedStringResource("menuBar.recentProblems", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Menu bar panel button to resume ping engine
     
     Localized string for key “menuBar.resumePing” in table “Localizable.xcstrings”.
     */
    static var menuBarResumePing: LocalizedStringResource {
        LocalizedStringResource("menuBar.resumePing", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Menu bar status label with alive and problem counts
     
     Localized string for key “menuBar.summary” in table “Localizable.xcstrings”.
     */
    static func menuBarSummary(_ arg1: Int, _ arg2: Int) -> LocalizedStringResource {
        LocalizedStringResource("menuBar.summary", defaultValue: "\(arg1, specifier: "%lld")\(arg2, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Menu bar panel button to view all problem targets in main window
     
     Localized string for key “menuBar.viewAllProblems” in table “Localizable.xcstrings”.
     */
    static var menuBarViewAllProblems: LocalizedStringResource {
        LocalizedStringResource("menuBar.viewAllProblems", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Notch Island message when all nodes are healthy
     
     Localized string for key “notchIsland.allNormal” in table “Localizable.xcstrings”.
     */
    static var notchIslandAllNormal: LocalizedStringResource {
        LocalizedStringResource("notchIsland.allNormal", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Help tooltip to pin Notch Island panel
     
     Localized string for key “notchIsland.pinHelp” in table “Localizable.xcstrings”.
     */
    static var notchIslandPinHelp: LocalizedStringResource {
        LocalizedStringResource("notchIsland.pinHelp", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Help tooltip to unpin Notch Island panel
     
     Localized string for key “notchIsland.unpinHelp” in table “Localizable.xcstrings”.
     */
    static var notchIslandUnpinHelp: LocalizedStringResource {
        LocalizedStringResource("notchIsland.unpinHelp", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Ping process: system ping executable not found
     
     Localized string for key “ping.error.executableNotFound” in table “Localizable.xcstrings”.
     */
    static func pingErrorExecutableNotFound(_ arg1: String) -> LocalizedStringResource {
        LocalizedStringResource("ping.error.executableNotFound", defaultValue: "\(arg1)", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Add targets: probe settings apply scope hint
     
     Localized string for key “probe.hint” in table “Localizable.xcstrings”.
     */
    static var probeHint: LocalizedStringResource {
        LocalizedStringResource("probe.hint", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Add targets: probe interval label
     
     Localized string for key “probe.interval” in table “Localizable.xcstrings”.
     */
    static var probeInterval: LocalizedStringResource {
        LocalizedStringResource("probe.interval", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Add targets: ICMP packet size label
     
     Localized string for key “probe.packetSize” in table “Localizable.xcstrings”.
     */
    static var probePacketSize: LocalizedStringResource {
        LocalizedStringResource("probe.packetSize", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Add targets: reset probe settings to defaults
     
     Localized string for key “probe.resetDefaults” in table “Localizable.xcstrings”.
     */
    static var probeResetDefaults: LocalizedStringResource {
        LocalizedStringResource("probe.resetDefaults", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Add targets: probe settings section title
     
     Localized string for key “probe.section” in table “Localizable.xcstrings”.
     */
    static var probeSection: LocalizedStringResource {
        LocalizedStringResource("probe.section", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Add targets: packet timeout label
     
     Localized string for key “probe.timeout” in table “Localizable.xcstrings”.
     */
    static var probeTimeout: LocalizedStringResource {
        LocalizedStringResource("probe.timeout", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     IP range parsing: CIDR host bits set
     
     Localized string for key “range.cidrNotNetworkAddress” in table “Localizable.xcstrings”.
     */
    static var rangeCidrNotNetworkAddress: LocalizedStringResource {
        LocalizedStringResource("range.cidrNotNetworkAddress", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     IP range parsing: end address before start
     
     Localized string for key “range.endBeforeStart” in table “Localizable.xcstrings”.
     */
    static var rangeEndBeforeStart: LocalizedStringResource {
        LocalizedStringResource("range.endBeforeStart", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     IP range parsing: IPv6 CIDR unsupported
     
     Localized string for key “range.ipv6Unsupported” in table “Localizable.xcstrings”.
     */
    static var rangeIpv6Unsupported: LocalizedStringResource {
        LocalizedStringResource("range.ipv6Unsupported", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     IP range parsing: malformed explicit range
     
     Localized string for key “range.malformed” in table “Localizable.xcstrings”.
     */
    static var rangeMalformed: LocalizedStringResource {
        LocalizedStringResource("range.malformed", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     IP range parsing: malformed CIDR
     
     Localized string for key “range.malformedCIDR” in table “Localizable.xcstrings”.
     */
    static var rangeMalformedCIDR: LocalizedStringResource {
        LocalizedStringResource("range.malformedCIDR", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     IP range parsing: range exceeds max addresses
     
     Localized string for key “range.tooLarge” in table “Localizable.xcstrings”.
     */
    static func rangeTooLarge(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("range.tooLarge", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Clear current row selection
     
     Localized string for key “selection.clear” in table “Localizable.xcstrings”.
     */
    static var selectionClear: LocalizedStringResource {
        LocalizedStringResource("selection.clear", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Clear current row selection help text
     
     Localized string for key “selection.clear.help” in table “Localizable.xcstrings”.
     */
    static var selectionClearHelp: LocalizedStringResource {
        LocalizedStringResource("selection.clear.help", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings: appearance label
     
     Localized string for key “settings.appearance” in table “Localizable.xcstrings”.
     */
    static var settingsAppearance: LocalizedStringResource {
        LocalizedStringResource("settings.appearance", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings: appearance hint
     
     Localized string for key “settings.appearance.hint” in table “Localizable.xcstrings”.
     */
    static var settingsAppearanceHint: LocalizedStringResource {
        LocalizedStringResource("settings.appearance.hint", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings picker label for window close behavior
     
     Localized string for key “settings.closeBehavior” in table “Localizable.xcstrings”.
     */
    static var settingsCloseBehavior: LocalizedStringResource {
        LocalizedStringResource("settings.closeBehavior", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings option for asking user when closing main window
     
     Localized string for key “settings.closeBehavior.ask” in table “Localizable.xcstrings”.
     */
    static var settingsCloseBehaviorAsk: LocalizedStringResource {
        LocalizedStringResource("settings.closeBehavior.ask", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings option for keeping PingDeck running in menu bar on close
     
     Localized string for key “settings.closeBehavior.keepRunning” in table “Localizable.xcstrings”.
     */
    static var settingsCloseBehaviorKeepRunning: LocalizedStringResource {
        LocalizedStringResource("settings.closeBehavior.keepRunning", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings option for quitting PingDeck when main window closes
     
     Localized string for key “settings.closeBehavior.terminate” in table “Localizable.xcstrings”.
     */
    static var settingsCloseBehaviorTerminate: LocalizedStringResource {
        LocalizedStringResource("settings.closeBehavior.terminate", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings: language picker label
     
     Localized string for key “settings.language” in table “Localizable.xcstrings”.
     */
    static var settingsLanguage: LocalizedStringResource {
        LocalizedStringResource("settings.language", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings: language switch behavior hint
     
     Localized string for key “settings.language.hint” in table “Localizable.xcstrings”.
     */
    static var settingsLanguageHint: LocalizedStringResource {
        LocalizedStringResource("settings.language.hint", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings: max concurrency label
     
     Localized string for key “settings.maxConcurrent” in table “Localizable.xcstrings”.
     */
    static var settingsMaxConcurrent: LocalizedStringResource {
        LocalizedStringResource("settings.maxConcurrent", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings: max concurrency hint
     
     Localized string for key “settings.maxConcurrent.hint” in table “Localizable.xcstrings”.
     */
    static func settingsMaxConcurrentHint(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("settings.maxConcurrent.hint", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings section header for menu bar and background options
     
     Localized string for key “settings.menuBar.section” in table “Localizable.xcstrings”.
     */
    static var settingsMenuBarSection: LocalizedStringResource {
        LocalizedStringResource("settings.menuBar.section", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings toggle label for showing text count in menu bar
     
     Localized string for key “settings.menuBar.showText” in table “Localizable.xcstrings”.
     */
    static var settingsMenuBarShowText: LocalizedStringResource {
        LocalizedStringResource("settings.menuBar.showText", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings toggle to enable Notch Island
     
     Localized string for key “settings.notchIsland.enable” in table “Localizable.xcstrings”.
     */
    static var settingsNotchIslandEnable: LocalizedStringResource {
        LocalizedStringResource("settings.notchIsland.enable", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings section header for Notch Island
     
     Localized string for key “settings.notchIsland.section” in table “Localizable.xcstrings”.
     */
    static var settingsNotchIslandSection: LocalizedStringResource {
        LocalizedStringResource("settings.notchIsland.section", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings toggle to show health status on notch ears
     
     Localized string for key “settings.notchIsland.showEars” in table “Localizable.xcstrings”.
     */
    static var settingsNotchIslandShowEars: LocalizedStringResource {
        LocalizedStringResource("settings.notchIsland.showEars", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings toggle to show health metrics in Notch Island
     
     Localized string for key “settings.notchIsland.showMetrics” in table “Localizable.xcstrings”.
     */
    static var settingsNotchIslandShowMetrics: LocalizedStringResource {
        LocalizedStringResource("settings.notchIsland.showMetrics", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings toggle to show quick controls in Notch Island
     
     Localized string for key “settings.notchIsland.showQuickControls” in table “Localizable.xcstrings”.
     */
    static var settingsNotchIslandShowQuickControls: LocalizedStringResource {
        LocalizedStringResource("settings.notchIsland.showQuickControls", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings toggle to show recent problem nodes in Notch Island
     
     Localized string for key “settings.notchIsland.showRecentProblems” in table “Localizable.xcstrings”.
     */
    static var settingsNotchIslandShowRecentProblems: LocalizedStringResource {
        LocalizedStringResource("settings.notchIsland.showRecentProblems", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings: rotation interval label
     
     Localized string for key “settings.rotation” in table “Localizable.xcstrings”.
     */
    static var settingsRotation: LocalizedStringResource {
        LocalizedStringResource("settings.rotation", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings: rotation hint
     
     Localized string for key “settings.rotation.hint” in table “Localizable.xcstrings”.
     */
    static var settingsRotationHint: LocalizedStringResource {
        LocalizedStringResource("settings.rotation.hint", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Settings sheet title
     
     Localized string for key “settings.title” in table “Localizable.xcstrings”.
     */
    static var settingsTitle: LocalizedStringResource {
        LocalizedStringResource("settings.title", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target status: alive
     
     Localized string for key “status.alive” in table “Localizable.xcstrings”.
     */
    static var statusAlive: LocalizedStringResource {
        LocalizedStringResource("status.alive", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target status: disabled
     
     Localized string for key “status.disabled” in table “Localizable.xcstrings”.
     */
    static var statusDisabled: LocalizedStringResource {
        LocalizedStringResource("status.disabled", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target status: error
     
     Localized string for key “status.error” in table “Localizable.xcstrings”.
     */
    static var statusError: LocalizedStringResource {
        LocalizedStringResource("status.error", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target status: idle
     
     Localized string for key “status.idle” in table “Localizable.xcstrings”.
     */
    static var statusIdle: LocalizedStringResource {
        LocalizedStringResource("status.idle", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target status: queued
     
     Localized string for key “status.pending” in table “Localizable.xcstrings”.
     */
    static var statusPending: LocalizedStringResource {
        LocalizedStringResource("status.pending", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target status: probing
     
     Localized string for key “status.running” in table “Localizable.xcstrings”.
     */
    static var statusRunning: LocalizedStringResource {
        LocalizedStringResource("status.running", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target status: timeout
     
     Localized string for key “status.timeout” in table “Localizable.xcstrings”.
     */
    static var statusTimeout: LocalizedStringResource {
        LocalizedStringResource("status.timeout", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target status: unreachable
     
     Localized string for key “status.unreachable” in table “Localizable.xcstrings”.
     */
    static var statusUnreachable: LocalizedStringResource {
        LocalizedStringResource("status.unreachable", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Status bar alive count
     
     Localized string for key “statusBar.alive” in table “Localizable.xcstrings”.
     */
    static func statusBarAlive(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("statusBar.alive", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Status bar problem count
     
     Localized string for key “statusBar.problems” in table “Localizable.xcstrings”.
     */
    static func statusBarProblems(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("statusBar.problems", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Status bar queued count suffix
     
     Localized string for key “statusBar.queued” in table “Localizable.xcstrings”.
     */
    static func statusBarQueued(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("statusBar.queued", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Status bar running prefix
     
     Localized string for key “statusBar.running” in table “Localizable.xcstrings”.
     */
    static func statusBarRunning(_ arg1: String) -> LocalizedStringResource {
        LocalizedStringResource("statusBar.running", defaultValue: "\(arg1)", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Status bar selected count
     
     Localized string for key “statusBar.selected” in table “Localizable.xcstrings”.
     */
    static func statusBarSelected(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("statusBar.selected", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Status bar stopped prefix
     
     Localized string for key “statusBar.stopped” in table “Localizable.xcstrings”.
     */
    static func statusBarStopped(_ arg1: String) -> LocalizedStringResource {
        LocalizedStringResource("statusBar.stopped", defaultValue: "\(arg1)", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Status bar interval, timeout and concurrency summary
     
     Localized string for key “statusBar.summary” in table “Localizable.xcstrings”.
     */
    static func statusBarSummary(_ arg1: Float, _ arg2: Float, _ arg3: Int) -> LocalizedStringResource {
        LocalizedStringResource("statusBar.summary", defaultValue: "\(arg1, specifier: "%.1f")\(arg2, specifier: "%.1f")\(arg3, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Status bar target count
     
     Localized string for key “statusBar.targets” in table “Localizable.xcstrings”.
     */
    static func statusBarTargets(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("statusBar.targets", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Status bar total sent count
     
     Localized string for key “statusBar.totalSent” in table “Localizable.xcstrings”.
     */
    static func statusBarTotalSent(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("statusBar.totalSent", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Table column: average latency
     
     Localized string for key “table.column.average” in table “Localizable.xcstrings”.
     */
    static var tableColumnAverage: LocalizedStringResource {
        LocalizedStringResource("table.column.average", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Table column: enabled
     
     Localized string for key “table.column.enabled” in table “Localizable.xcstrings”.
     */
    static var tableColumnEnabled: LocalizedStringResource {
        LocalizedStringResource("table.column.enabled", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Table column: latest latency
     
     Localized string for key “table.column.last” in table “Localizable.xcstrings”.
     */
    static var tableColumnLast: LocalizedStringResource {
        LocalizedStringResource("table.column.last", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Table column: last response time
     
     Localized string for key “table.column.lastResponse” in table “Localizable.xcstrings”.
     */
    static var tableColumnLastResponse: LocalizedStringResource {
        LocalizedStringResource("table.column.lastResponse", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Table column: loss rate
     
     Localized string for key “table.column.loss” in table “Localizable.xcstrings”.
     */
    static var tableColumnLoss: LocalizedStringResource {
        LocalizedStringResource("table.column.loss", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Table column: maximum latency
     
     Localized string for key “table.column.max” in table “Localizable.xcstrings”.
     */
    static var tableColumnMax: LocalizedStringResource {
        LocalizedStringResource("table.column.max", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Table column: minimum latency
     
     Localized string for key “table.column.min” in table “Localizable.xcstrings”.
     */
    static var tableColumnMin: LocalizedStringResource {
        LocalizedStringResource("table.column.min", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Table column: status
     
     Localized string for key “table.column.status” in table “Localizable.xcstrings”.
     */
    static var tableColumnStatus: LocalizedStringResource {
        LocalizedStringResource("table.column.status", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Table column: target
     
     Localized string for key “table.column.target” in table “Localizable.xcstrings”.
     */
    static var tableColumnTarget: LocalizedStringResource {
        LocalizedStringResource("table.column.target", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Empty table hint
     
     Localized string for key “table.empty.message” in table “Localizable.xcstrings”.
     */
    static var tableEmptyMessage: LocalizedStringResource {
        LocalizedStringResource("table.empty.message", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Empty table title
     
     Localized string for key “table.empty.title” in table “Localizable.xcstrings”.
     */
    static var tableEmptyTitle: LocalizedStringResource {
        LocalizedStringResource("table.empty.title", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Table enabled toggle help when on
     
     Localized string for key “table.enabled.disable.help” in table “Localizable.xcstrings”.
     */
    static var tableEnabledDisableHelp: LocalizedStringResource {
        LocalizedStringResource("table.enabled.disable.help", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Table enabled toggle help when off
     
     Localized string for key “table.enabled.enable.help” in table “Localizable.xcstrings”.
     */
    static var tableEnabledEnableHelp: LocalizedStringResource {
        LocalizedStringResource("table.enabled.enable.help", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Group field label in target editor
     
     Localized string for key “targetEditor.group” in table “Localizable.xcstrings”.
     */
    static var targetEditorGroup: LocalizedStringResource {
        LocalizedStringResource("targetEditor.group", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Placeholder for group input in target editor
     
     Localized string for key “targetEditor.groupPlaceholder” in table “Localizable.xcstrings”.
     */
    static var targetEditorGroupPlaceholder: LocalizedStringResource {
        LocalizedStringResource("targetEditor.groupPlaceholder", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar add button
     
     Localized string for key “toolbar.add” in table “Localizable.xcstrings”.
     */
    static var toolbarAdd: LocalizedStringResource {
        LocalizedStringResource("toolbar.add", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar add button help
     
     Localized string for key “toolbar.add.help” in table “Localizable.xcstrings”.
     */
    static var toolbarAddHelp: LocalizedStringResource {
        LocalizedStringResource("toolbar.add.help", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar clear menu
     
     Localized string for key “toolbar.clear” in table “Localizable.xcstrings”.
     */
    static var toolbarClear: LocalizedStringResource {
        LocalizedStringResource("toolbar.clear", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar clear all targets menu item
     
     Localized string for key “toolbar.clear.all” in table “Localizable.xcstrings”.
     */
    static var toolbarClearAll: LocalizedStringResource {
        LocalizedStringResource("toolbar.clear.all", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar clear menu help
     
     Localized string for key “toolbar.clear.help” in table “Localizable.xcstrings”.
     */
    static var toolbarClearHelp: LocalizedStringResource {
        LocalizedStringResource("toolbar.clear.help", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar clear results menu item
     
     Localized string for key “toolbar.clear.results” in table “Localizable.xcstrings”.
     */
    static var toolbarClearResults: LocalizedStringResource {
        LocalizedStringResource("toolbar.clear.results", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar columns menu
     
     Localized string for key “toolbar.columns” in table “Localizable.xcstrings”.
     */
    static var toolbarColumns: LocalizedStringResource {
        LocalizedStringResource("toolbar.columns", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar columns menu help
     
     Localized string for key “toolbar.columns.help” in table “Localizable.xcstrings”.
     */
    static var toolbarColumnsHelp: LocalizedStringResource {
        LocalizedStringResource("toolbar.columns.help", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar columns menu: show all
     
     Localized string for key “toolbar.columns.showAll” in table “Localizable.xcstrings”.
     */
    static var toolbarColumnsShowAll: LocalizedStringResource {
        LocalizedStringResource("toolbar.columns.showAll", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar delete button
     
     Localized string for key “toolbar.delete” in table “Localizable.xcstrings”.
     */
    static var toolbarDelete: LocalizedStringResource {
        LocalizedStringResource("toolbar.delete", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar delete button with selected count
     
     Localized string for key “toolbar.delete.count” in table “Localizable.xcstrings”.
     */
    static func toolbarDeleteCount(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("toolbar.delete.count", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar delete button help
     
     Localized string for key “toolbar.delete.help” in table “Localizable.xcstrings”.
     */
    static var toolbarDeleteHelp: LocalizedStringResource {
        LocalizedStringResource("toolbar.delete.help", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar edit button help
     
     Localized string for key “toolbar.edit.help” in table “Localizable.xcstrings”.
     */
    static var toolbarEditHelp: LocalizedStringResource {
        LocalizedStringResource("toolbar.edit.help", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar export all items
     
     Localized string for key “toolbar.export.all” in table “Localizable.xcstrings”.
     */
    static func toolbarExportAll(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("toolbar.export.all", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar: save results help text
     
     Localized string for key “toolbar.export.help” in table “Localizable.xcstrings”.
     */
    static var toolbarExportHelp: LocalizedStringResource {
        LocalizedStringResource("toolbar.export.help", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar export selected items
     
     Localized string for key “toolbar.export.selected” in table “Localizable.xcstrings”.
     */
    static func toolbarExportSelected(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("toolbar.export.selected", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar bulk import button
     
     Localized string for key “toolbar.import” in table “Localizable.xcstrings”.
     */
    static var toolbarImport: LocalizedStringResource {
        LocalizedStringResource("toolbar.import", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar bulk import button help
     
     Localized string for key “toolbar.import.help” in table “Localizable.xcstrings”.
     */
    static var toolbarImportHelp: LocalizedStringResource {
        LocalizedStringResource("toolbar.import.help", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar refresh button help
     
     Localized string for key “toolbar.refresh.help” in table “Localizable.xcstrings”.
     */
    static var toolbarRefreshHelp: LocalizedStringResource {
        LocalizedStringResource("toolbar.refresh.help", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar: save results button
     
     Localized string for key “toolbar.save” in table “Localizable.xcstrings”.
     */
    static var toolbarSave: LocalizedStringResource {
        LocalizedStringResource("toolbar.save", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar settings button help
     
     Localized string for key “toolbar.settings” in table “Localizable.xcstrings”.
     */
    static var toolbarSettings: LocalizedStringResource {
        LocalizedStringResource("toolbar.settings", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar start button
     
     Localized string for key “toolbar.start” in table “Localizable.xcstrings”.
     */
    static var toolbarStart: LocalizedStringResource {
        LocalizedStringResource("toolbar.start", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar start button help
     
     Localized string for key “toolbar.start.help” in table “Localizable.xcstrings”.
     */
    static var toolbarStartHelp: LocalizedStringResource {
        LocalizedStringResource("toolbar.start.help", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar stop button
     
     Localized string for key “toolbar.stop” in table “Localizable.xcstrings”.
     */
    static var toolbarStop: LocalizedStringResource {
        LocalizedStringResource("toolbar.stop", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Toolbar stop button help
     
     Localized string for key “toolbar.stop.help” in table “Localizable.xcstrings”.
     */
    static var toolbarStopHelp: LocalizedStringResource {
        LocalizedStringResource("toolbar.stop.help", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Duration with one decimal, e.g. 1.5 seconds
     
     Localized string for key “unit.seconds.decimal” in table “Localizable.xcstrings”.
     */
    static func unitSecondsDecimal(_ arg1: Float) -> LocalizedStringResource {
        LocalizedStringResource("unit.seconds.decimal", defaultValue: "\(arg1, specifier: "%.1f")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Duration in whole seconds
     
     Localized string for key “unit.seconds.integer” in table “Localizable.xcstrings”.
     */
    static func unitSecondsInteger(_ arg1: Int) -> LocalizedStringResource {
        LocalizedStringResource("unit.seconds.integer", defaultValue: "\(arg1, specifier: "%lld")", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target validation: empty input
     
     Localized string for key “validation.empty” in table “Localizable.xcstrings”.
     */
    static var validationEmpty: LocalizedStringResource {
        LocalizedStringResource("validation.empty", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target validation: invalid characters
     
     Localized string for key “validation.invalidCharacters” in table “Localizable.xcstrings”.
     */
    static var validationInvalidCharacters: LocalizedStringResource {
        LocalizedStringResource("validation.invalidCharacters", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target validation: path in host
     
     Localized string for key “validation.path” in table “Localizable.xcstrings”.
     */
    static var validationPath: LocalizedStringResource {
        LocalizedStringResource("validation.path", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target validation: protocol prefix
     
     Localized string for key “validation.protocolPrefix” in table “Localizable.xcstrings”.
     */
    static var validationProtocolPrefix: LocalizedStringResource {
        LocalizedStringResource("validation.protocolPrefix", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Target validation: whitespace in host
     
     Localized string for key “validation.whitespace” in table “Localizable.xcstrings”.
     */
    static var validationWhitespace: LocalizedStringResource {
        LocalizedStringResource("validation.whitespace", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Flat view mode toggle
     
     Localized string for key “viewMode.flat” in table “Localizable.xcstrings”.
     */
    static var viewModeFlat: LocalizedStringResource {
        LocalizedStringResource("viewMode.flat", table: "Localizable", bundle: l10nBundleDescription)
    }

    /**
     Grouped view mode toggle
     
     Localized string for key “viewMode.grouped” in table “Localizable.xcstrings”.
     */
    static var viewModeGrouped: LocalizedStringResource {
        LocalizedStringResource("viewMode.grouped", table: "Localizable", bundle: l10nBundleDescription)
    }
}
