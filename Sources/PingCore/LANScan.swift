import Foundation
#if canImport(Darwin)
import Darwin
#endif

// MARK: - IPv4 子网

public enum IPv4SubnetError: Error, Equatable, Sendable {
    /// 输入为空
    case empty
    /// CIDR 格式不正确
    case malformed
    /// 暂不支持 IPv6
    case ipv6Unsupported
    /// 地址数量超过单次扫描上限
    case tooLarge(hostCount: Int, limit: Int)
}

/// 用于局域网扫描的 IPv4 子网
///
/// 与批量导入的 `IPv4Range` 不同，这里接受任意主机地址并自动归一到网络地址，
/// 例如 `192.168.1.34/24` 会按 `192.168.1.0/24` 处理，扫描其中的可用主机。
public struct IPv4Subnet: Equatable, Hashable, Sendable {
    /// 单次扫描最多覆盖的地址数，避免误输入 /8 之类的大网段拖垮扫描与界面
    public static let maxHostCount = 1024

    public let network: UInt32
    public let prefixLength: Int

    /// 以任意地址 + 前缀长度构造，自动归一到网络地址
    public init?(address: UInt32, prefixLength: Int) {
        guard (0...32).contains(prefixLength) else { return nil }
        let mask: UInt32 = prefixLength == 0 ? 0 : UInt32.max << UInt32(32 - prefixLength)
        self.network = address & mask
        self.prefixLength = prefixLength
    }

    /// 以 CIDR 文本构造（不检查地址数量上限）
    public init?(cidr: String) {
        let trimmed = cidr.trimmingCharacters(in: .whitespacesAndNewlines)
        let parts = trimmed.split(separator: "/", omittingEmptySubsequences: false)
        guard parts.count == 2,
              let address = Self.parseIPv4(String(parts[0]).trimmingCharacters(in: .whitespaces)),
              let prefix = Self.parsePrefix(String(parts[1]).trimmingCharacters(in: .whitespaces)),
              let subnet = IPv4Subnet(address: address, prefixLength: prefix) else {
            return nil
        }
        self = subnet
    }

    /// 解析用于扫描的 CIDR，并检查地址数量上限
    public static func parse(_ text: String) -> Result<IPv4Subnet, IPv4SubnetError> {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return .failure(.empty) }
        guard !trimmed.contains(":") else { return .failure(.ipv6Unsupported) }
        guard let subnet = IPv4Subnet(cidr: trimmed) else { return .failure(.malformed) }
        let count = subnet.hostCount
        guard count <= maxHostCount else {
            return .failure(.tooLarge(hostCount: count, limit: maxHostCount))
        }
        return .success(subnet)
    }

    public var broadcast: UInt32 {
        let mask: UInt32 = prefixLength == 0 ? 0 : UInt32.max << UInt32(32 - prefixLength)
        return network | ~mask
    }

    /// 可扫描的可用主机数量（排除网络地址与广播地址）
    public var hostCount: Int {
        switch prefixLength {
        case 32: return 1
        case 31: return 2
        default:
            let total = UInt64(1) << UInt64(32 - prefixLength)
            return Int(total - 2)
        }
    }

    /// 可扫描的主机地址；超过上限时返回空数组
    public var hostAddresses: [String] {
        guard hostCount <= Self.maxHostCount else { return [] }
        switch prefixLength {
        case 32:
            return [Self.string(from: network)]
        case 31:
            return [Self.string(from: network), Self.string(from: network + 1)]
        default:
            return (network + 1...broadcast - 1).map(Self.string(from:))
        }
    }

    public var cidr: String {
        "\(Self.string(from: network))/\(prefixLength)"
    }

    public func contains(_ address: UInt32) -> Bool {
        address >= network && address <= broadcast
    }

    public static func parseIPv4(_ text: String) -> UInt32? {
        let parts = text.split(separator: ".", omittingEmptySubsequences: false)
        guard parts.count == 4 else { return nil }
        var value: UInt32 = 0
        for part in parts {
            guard !part.isEmpty,
                  part.count <= 3,
                  part.allSatisfy(isASCIIDigit),
                  let octet = UInt32(part),
                  octet <= 255 else { return nil }
            value = (value << 8) | octet
        }
        return value
    }

    public static func string(from value: UInt32) -> String {
        "\((value >> 24) & 0xFF).\((value >> 16) & 0xFF).\((value >> 8) & 0xFF).\(value & 0xFF)"
    }

    private static func parsePrefix(_ text: String) -> Int? {
        guard !text.isEmpty,
              text.count <= 2,
              text.allSatisfy(isASCIIDigit),
              let prefix = Int(text),
              (0...32).contains(prefix) else { return nil }
        return prefix
    }

    private static func isASCIIDigit(_ character: Character) -> Bool {
        character >= "0" && character <= "9"
    }
}

// MARK: - 本机网卡

/// 本机一个可用的 IPv4 网卡地址
public struct LANInterface: Identifiable, Hashable, Sendable {
    public let name: String
    /// 本机在该网卡上的地址
    public let address: String
    public let prefixLength: Int

    public init(name: String, address: String, prefixLength: Int) {
        self.name = name
        self.address = address
        self.prefixLength = prefixLength
    }

    public var id: String { "\(name)|\(address)|\(prefixLength)" }

    /// 本机地址的 CIDR 写法，例如 `192.168.1.34/24`
    public var addressCIDR: String { "\(address)/\(prefixLength)" }

    public var subnet: IPv4Subnet? { IPv4Subnet(cidr: addressCIDR) }

    /// 该网卡所在网段的 CIDR，例如 `192.168.1.0/24`
    public var networkCIDR: String? { subnet?.cidr }

    /// 地址数量是否在单次扫描上限内
    public var isScannable: Bool {
        guard let subnet else { return false }
        return subnet.hostCount <= IPv4Subnet.maxHostCount
    }

    /// 菜单展示文本，例如 `en0 · 192.168.1.34/24`
    public var displayName: String { "\(name) · \(addressCIDR)" }
}

/// 枚举本机活动的 IPv4 网卡
public enum LANInterfaceProvider {
    /// 返回所有已启用、非回环、可扫描的 IPv4 网卡地址。
    /// 点对点接口（如 VPN 的 /32）与链路本地地址不在自动列表中，仍可手动输入扫描。
    public static func activeIPv4Interfaces() -> [LANInterface] {
        var result: [LANInterface] = []
        var firstAddress: UnsafeMutablePointer<ifaddrs>?
        guard getifaddrs(&firstAddress) == 0, let first = firstAddress else { return [] }
        defer { freeifaddrs(firstAddress) }

        var pointer: UnsafeMutablePointer<ifaddrs>? = first
        while let current = pointer {
            defer { pointer = current.pointee.ifa_next }

            let flags = Int32(current.pointee.ifa_flags)
            guard flags & IFF_UP != 0,
                  flags & IFF_RUNNING != 0,
                  flags & IFF_LOOPBACK == 0,
                  // VPN 等点对点接口不是真正的局域网，即使有 IPv4 地址也不自动列出
                  flags & IFF_POINTOPOINT == 0,
                  let addressPointer = current.pointee.ifa_addr,
                  addressPointer.pointee.sa_family == UInt8(AF_INET),
                  let maskPointer = current.pointee.ifa_netmask else {
                continue
            }

            let address = addressPointer.withMemoryRebound(to: sockaddr_in.self, capacity: 1) {
                UInt32(bigEndian: $0.pointee.sin_addr.s_addr)
            }
            let mask = maskPointer.withMemoryRebound(to: sockaddr_in.self, capacity: 1) {
                UInt32(bigEndian: $0.pointee.sin_addr.s_addr)
            }
            guard address != 0 else { continue }

            let prefixLength = mask.nonzeroBitCount
            // 自动列表只保留真正可以扫描多台设备的网段
            guard (1...30).contains(prefixLength) else { continue }

            let name = String(cString: current.pointee.ifa_name)
            result.append(
                LANInterface(
                    name: name,
                    address: IPv4Subnet.string(from: address),
                    prefixLength: prefixLength
                )
            )
        }

        // 同一网段可能被多个逻辑接口持有，去重后按接口名与地址排序
        var seen = Set<String>()
        return result
            .filter { seen.insert($0.id).inserted }
            .sorted { left, right in
                if left.name == right.name { return left.address < right.address }
                return left.name < right.name
            }
    }
}

// MARK: - ARP 表

/// 解析并读取系统 ARP 表
public enum ARPCache {
    /// 解析 `arp -an` 输出，返回 IP → MAC 映射；跳过未完成的条目
    public static func parse(_ output: String) -> [String: String] {
        var result: [String: String] = [:]
        for line in output.components(separatedBy: .newlines) {
            guard let open = line.firstIndex(of: "("),
                  let close = line[line.index(after: open)...].firstIndex(of: ")"),
                  let atRange = line.range(of: " at ") else {
                continue
            }
            let ip = String(line[line.index(after: open)..<close])
            guard IPv4Subnet.parseIPv4(ip) != nil else { continue }

            let rest = line[atRange.upperBound...]
            guard let onRange = rest.range(of: " on ") else { continue }
            let mac = String(rest[rest.startIndex..<onRange.lowerBound])
                .trimmingCharacters(in: .whitespaces)
                .lowercased()
            guard isMAC(mac) else { continue }
            result[ip] = mac
        }
        return result
    }

    /// 解析 `netstat -rn -f inet` 输出中的主机路由（H/L 标志，网关为 MAC）
    ///
    /// macOS 对读取 `arp -an` 的进程有额外限制，打包后的应用可能拿到空表；
    /// `netstat` 的路由表输出同样包含邻居 MAC，因此优先使用它。
    public static func parseNetstat(_ output: String) -> [String: String] {
        var result: [String: String] = [:]
        for line in output.components(separatedBy: .newlines) {
            let columns = line
                .split(whereSeparator: { $0 == " " || $0 == "\t" })
                .map(String.init)
            guard columns.count >= 4 else { continue }

            let destination = columns[0]
            // 只保留单个主机地址；网段路由（带 /）与表头都会被跳过
            guard !destination.contains("/"),
                  let value = IPv4Subnet.parseIPv4(destination),
                  // 组播与广播路由不是真实邻居
                  (value >> 24) < 224 else {
                continue
            }

            let mac = columns[1].lowercased()
            guard isMAC(mac) else { continue }
            result[destination] = mac
        }
        return result
    }

    /// 读取当前邻居表；优先 `netstat`，为空时回退到 `arp`
    public static func read() -> [String: String] {
        let netstat = run("/usr/sbin/netstat", ["-rn", "-f", "inet"])
        let entries = parseNetstat(netstat)
        if !entries.isEmpty { return entries }
        return parse(run("/usr/sbin/arp", ["-an"]))
    }

    private static func run(_ path: String, _ arguments: [String]) -> String {
        guard FileManager.default.isExecutableFile(atPath: path) else { return "" }

        let process = Process()
        process.executableURL = URL(fileURLWithPath: path)
        process.arguments = arguments
        process.standardInput = FileHandle.nullDevice

        let pipe = Pipe()
        process.standardOutput = pipe
        process.standardError = FileHandle.nullDevice

        do {
            try process.run()
        } catch {
            return ""
        }
        let data = pipe.fileHandleForReading.readDataToEndOfFile()
        process.waitUntilExit()
        guard process.terminationStatus == 0 else { return "" }
        return String(decoding: data, as: UTF8.self)
    }

    private static func isMAC(_ text: String) -> Bool {
        let parts = text.split(separator: ":", omittingEmptySubsequences: false)
        guard parts.count == 6 else { return false }
        return parts.allSatisfy { part in
            (1...2).contains(part.count) && part.allSatisfy(\.isHexDigit)
        }
    }
}

// MARK: - Ping 探测

/// 单次 ping 探测；统一管理进程以便停止扫描时全部终止
public final class LANPingProbe: @unchecked Sendable {
    private let lock = NSLock()
    private var processes: [ObjectIdentifier: Process] = [:]
    private var cancelled = false

    public init() {}

    /// 开始新一轮扫描前恢复可用状态
    public func reset() {
        lock.lock()
        cancelled = false
        lock.unlock()
    }

    /// 返回回包延迟（毫秒）；超时或失败返回 nil
    public func probe(host: String, timeout: TimeInterval) -> Double? {
        guard let executable = PingProcess.executableURL(forIPv6: false) else { return nil }

        let process = Process()
        process.executableURL = executable
        let milliseconds = max(100, Int((timeout * 1000).rounded()))
        process.arguments = ["-n", "-c", "1", "-W", String(milliseconds), host]
        process.standardInput = FileHandle.nullDevice
        process.standardError = FileHandle.nullDevice

        let pipe = Pipe()
        process.standardOutput = pipe

        let key = ObjectIdentifier(process)
        lock.lock()
        if cancelled {
            lock.unlock()
            return nil
        }
        processes[key] = process
        lock.unlock()

        defer {
            lock.lock()
            processes.removeValue(forKey: key)
            lock.unlock()
        }

        do {
            try process.run()
        } catch {
            return nil
        }

        let data = pipe.fileHandleForReading.readDataToEndOfFile()
        process.waitUntilExit()
        guard process.terminationStatus == 0 else { return nil }
        let output = String(decoding: data, as: UTF8.self)
        return Self.parseLatency(output) ?? 0
    }

    /// 终止所有进行中的探测
    public func cancel() {
        lock.lock()
        cancelled = true
        let running = Array(processes.values)
        lock.unlock()
        for process in running where process.isRunning {
            process.terminate()
        }
    }

    /// 从 `64 bytes from 192.168.1.1: icmp_seq=0 ttl=64 time=1.234 ms` 中取出延迟
    static func parseLatency(_ output: String) -> Double? {
        guard let range = output.range(of: "time=") else { return nil }
        let digits = output[range.upperBound...].prefix { $0.isNumber || $0 == "." }
        return Double(digits)
    }
}

// MARK: - 扫描结果

public enum LANHostStatus: String, Equatable, Sendable {
    /// 等待探测
    case pending
    /// 已占用（Ping 有回包，或 ARP 表中有记录）
    case inUse
    /// 未占用
    case unused
}

/// 单个 IP 的扫描结果
public struct LANHost: Identifiable, Equatable, Sendable {
    public let ip: String
    public var status: LANHostStatus
    /// Ping 回包延迟（毫秒），仅回包时有值
    public var latencyMs: Double?
    /// 从 ARP 表读到的 MAC 地址
    public var mac: String?

    public init(
        ip: String,
        status: LANHostStatus = .pending,
        latencyMs: Double? = nil,
        mac: String? = nil
    ) {
        self.ip = ip
        self.status = status
        self.latencyMs = latencyMs
        self.mac = mac
    }

    public var id: String { ip }
    public var isUsed: Bool { status == .inUse }
}

public struct LANScanProgress: Equatable, Sendable {
    public let completed: Int
    public let total: Int

    public init(completed: Int, total: Int) {
        self.completed = completed
        self.total = total
    }

    public var fraction: Double {
        total > 0 ? Double(completed) / Double(total) : 0
    }
}

// MARK: - 扫描调度

/// 局域网 IP 占用扫描器
///
/// 并发发送单次 ICMP 探测，扫描完成后读取系统 ARP 表：有回包的地址直接判定为占用，
/// 只出现在 ARP 表中的地址（例如禁 Ping 的设备）同样判定为占用。
/// 回调都在扫描器的内部串行队列上触发，调用方需要自行切回主线程。
public final class LANScanner {
    public struct Configuration: Equatable, Sendable {
        public var maxConcurrent: Int
        /// 单个地址的等待时间（秒）
        public var timeout: TimeInterval

        public init(maxConcurrent: Int = 64, timeout: TimeInterval = 1.0) {
            self.maxConcurrent = min(256, max(1, maxConcurrent))
            self.timeout = min(5.0, max(0.2, timeout))
        }

        public static let `default` = Configuration()
    }

    public typealias Probe = @Sendable (String, TimeInterval) -> Double?
    public typealias ARPProvider = () -> [String: String]

    private let queue = DispatchQueue(label: "com.pingdeck.lan-scan")
    private let probeQueue: OperationQueue
    private let configuration: Configuration
    private let customProbe: Probe?
    private let arpProvider: ARPProvider
    private let pingProbe = LANPingProbe()

    private var generation = 0
    private var order: [String] = []
    private var hosts: [String: LANHost] = [:]
    private var pending: [String] = []
    private var active = 0
    private var completed = 0
    private var total = 0
    private var running = false

    /// 单个地址结果更新
    public var onHost: ((LANHost) -> Void)?
    /// 扫描进度更新
    public var onProgress: ((LANScanProgress) -> Void)?
    /// 扫描结束（完成或停止）
    public var onFinish: (() -> Void)?

    public init(
        configuration: Configuration = .default,
        probe: Probe? = nil,
        arpProvider: @escaping ARPProvider = ARPCache.read
    ) {
        self.configuration = configuration
        self.customProbe = probe
        self.arpProvider = arpProvider
        let probeQueue = OperationQueue()
        probeQueue.name = "com.pingdeck.lan-scan.probe"
        probeQueue.maxConcurrentOperationCount = configuration.maxConcurrent
        probeQueue.qualityOfService = .userInitiated
        self.probeQueue = probeQueue
    }

    /// 开始扫描；会先停止上一轮扫描
    public func start(subnet: IPv4Subnet) {
        queue.async {
            self.pingProbe.cancel()
            self.pingProbe.reset()

            self.generation += 1
            let generation = self.generation
            let addresses = subnet.hostAddresses

            self.order = addresses
            self.hosts = Dictionary(uniqueKeysWithValues: addresses.map { ($0, LANHost(ip: $0)) })
            self.pending = addresses
            self.active = 0
            self.completed = 0
            self.total = addresses.count
            self.running = true

            for ip in addresses {
                self.onHost?(self.hosts[ip] ?? LANHost(ip: ip))
            }
            self.onProgress?(LANScanProgress(completed: 0, total: self.total))
            self.pump(generation)
        }
    }

    /// 停止扫描并终止进行中的 ping 进程
    public func stop() {
        queue.async {
            guard self.running else { return }
            self.generation += 1
            self.running = false
            self.pingProbe.cancel()
            self.pending = []
            self.active = 0
            self.onFinish?()
        }
    }

    // MARK: - 内部实现（全部在 queue 上串行执行）

    private func probe(host: String, timeout: TimeInterval) -> Double? {
        if let customProbe {
            return customProbe(host, timeout)
        }
        return pingProbe.probe(host: host, timeout: timeout)
    }

    private func pump(_ generation: Int) {
        guard running, generation == self.generation else { return }

        while active < configuration.maxConcurrent, !pending.isEmpty {
            let ip = pending.removeFirst()
            active += 1
            let timeout = configuration.timeout
            probeQueue.addOperation { [weak self] in
                guard let self else { return }
                let latency = self.probe(host: ip, timeout: timeout)
                self.queue.async {
                    self.complete(ip: ip, latency: latency, generation: generation)
                }
            }
        }

        if active == 0 && pending.isEmpty {
            finish(generation)
        }
    }

    private func complete(ip: String, latency: Double?, generation: Int) {
        guard running, generation == self.generation else { return }
        active -= 1
        completed += 1

        var host = hosts[ip] ?? LANHost(ip: ip)
        if let latency {
            host.status = .inUse
            host.latencyMs = latency
        } else {
            host.status = .unused
        }
        hosts[ip] = host

        onHost?(host)
        onProgress?(LANScanProgress(completed: completed, total: total))

        if active == 0 && pending.isEmpty {
            finish(generation)
        } else {
            pump(generation)
        }
    }

    /// 全部探测结束后读取 ARP 表，补全 MAC 并把禁 Ping 的设备标记为占用
    private func finish(_ generation: Int) {
        guard running, generation == self.generation else { return }
        running = false

        let arp = arpProvider()
        for ip in order {
            guard var host = hosts[ip] else { continue }
            if let mac = arp[ip] {
                host.mac = mac
                if host.status == .unused {
                    host.status = .inUse
                }
            }
            hosts[ip] = host
            onHost?(host)
        }

        onProgress?(LANScanProgress(completed: total, total: total))
        onFinish?()
    }
}
