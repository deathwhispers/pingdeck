import PingCore

extension TargetValidationIssue {
    var message: String {
        switch self {
        case .empty: return String(localized: L10n.validationEmpty)
        case .protocolPrefix: return String(localized: L10n.validationProtocolPrefix)
        case .path: return String(localized: L10n.validationPath)
        case .whitespace: return String(localized: L10n.validationWhitespace)
        case .invalidCharacters: return String(localized: L10n.validationInvalidCharacters)
        }
    }
}

extension IPv4RangeError {
    var message: String {
        switch self {
        case .ipv6Unsupported: return String(localized: L10n.rangeIpv6Unsupported)
        case .malformedCIDR: return String(localized: L10n.rangeMalformedCIDR)
        case .cidrNotNetworkAddress: return String(localized: L10n.rangeCidrNotNetworkAddress)
        case .rangeTooLarge(let limit): return String(localized: L10n.rangeTooLarge(limit))
        case .malformedRange: return String(localized: L10n.rangeMalformed)
        case .endBeforeStart: return String(localized: L10n.rangeEndBeforeStart)
        }
    }
}

extension IPv4SubnetError {
    var message: String {
        switch self {
        case .empty:
            return String(localized: L10n.lanScanErrorEmpty)
        case .malformed:
            return String(localized: L10n.rangeMalformedCIDR)
        case .ipv6Unsupported:
            return String(localized: L10n.rangeIpv6Unsupported)
        case .tooLarge(let hostCount, let limit):
            return String(localized: L10n.lanScanErrorTooLarge(hostCount, limit))
        }
    }
}

extension BulkImportParser.RejectionReason {
    var message: String {
        switch self {
        case .duplicate: return String(localized: L10n.importRejectedDuplicate)
        case .invalidTarget(let issue): return issue.message
        case .invalidRange(let error): return error.message
        }
    }
}

extension PingProcessError {
    var message: String {
        switch self {
        case .executableNotFound(let path):
            return String(localized: L10n.pingErrorExecutableNotFound(path))
        case .launchFailed(let message):
            return message
        }
    }
}

extension PingStatusDetail {
    var message: String {
        switch self {
        case .disabled:
            return String(localized: L10n.statusDisabled)
        case .launchFailed(let host, let error):
            return String(localized: L10n.engineLaunchFailed(host, error.message))
        case .processExited(let code):
            return String(localized: L10n.engineProcessExited(Int(code)))
        }
    }
}

extension PingEngineIssue {
    var message: String {
        switch self {
        case .launchFailed(let host, let error):
            return String(localized: L10n.engineLaunchFailed(host, error.message))
        }
    }
}

extension PingStats {
    /// 应用生成的细节优先于 ping 原始输出
    var displayMessage: String {
        detail?.message ?? message
    }
}

extension TargetStatus {
    var displayName: String {
        switch self {
        case .idle: return String(localized: L10n.statusIdle)
        case .pending: return String(localized: L10n.statusPending)
        case .running: return String(localized: L10n.statusRunning)
        case .alive: return String(localized: L10n.statusAlive)
        case .timeout: return String(localized: L10n.statusTimeout)
        case .unreachable: return String(localized: L10n.statusUnreachable)
        case .disabled: return String(localized: L10n.statusDisabled)
        case .error: return String(localized: L10n.statusError)
        }
    }
}

extension AppearanceMode {
    var displayName: String {
        switch self {
        case .system: return String(localized: L10n.appearanceSystem)
        case .light: return String(localized: L10n.appearanceLight)
        case .dark: return String(localized: L10n.appearanceDark)
        }
    }
}


