import XCTest
@testable import PingCore

final class IPv4SubnetTests: XCTestCase {
    func testNormalizesHostAddressToNetworkAddress() throws {
        let subnet = try IPv4Subnet.parse("52.79.154.34/24").get()

        XCTAssertEqual(subnet.cidr, "52.79.154.0/24")
        XCTAssertEqual(subnet.hostCount, 254)
        XCTAssertEqual(subnet.hostAddresses.first, "52.79.154.1")
        XCTAssertEqual(subnet.hostAddresses.last, "52.79.154.254")
    }

    func testParsesNetworkAddressCIDR() throws {
        let subnet = try IPv4Subnet.parse("192.168.1.0/24").get()

        XCTAssertEqual(subnet.network, 0xC0A80100)
        XCTAssertEqual(subnet.broadcast, 0xC0A801FF)
        XCTAssertTrue(subnet.contains(0xC0A80102))
        XCTAssertFalse(subnet.contains(0xC0A80202))
    }

    func testSmallPrefixesHaveExpectedUsableHosts() throws {
        let slash30 = try IPv4Subnet.parse("10.0.0.0/30").get()
        XCTAssertEqual(slash30.hostCount, 2)
        XCTAssertEqual(slash30.hostAddresses, ["10.0.0.1", "10.0.0.2"])

        let slash31 = try IPv4Subnet.parse("10.0.0.0/31").get()
        XCTAssertEqual(slash31.hostCount, 2)
        XCTAssertEqual(slash31.hostAddresses, ["10.0.0.0", "10.0.0.1"])

        let slash32 = try IPv4Subnet.parse("10.0.0.7/32").get()
        XCTAssertEqual(slash32.hostCount, 1)
        XCTAssertEqual(slash32.hostAddresses, ["10.0.0.7"])
    }

    func testLargestAllowedSubnet() throws {
        let subnet = try IPv4Subnet.parse("10.0.0.0/22").get()

        XCTAssertEqual(subnet.hostCount, 1022)
        XCTAssertEqual(subnet.hostAddresses.count, 1022)
    }

    func testRejectsEmptyMalformedAndIPv6Input() {
        guard case .failure(.empty) = IPv4Subnet.parse("  ") else {
            return XCTFail("空输入应返回 empty")
        }
        guard case .failure(.malformed) = IPv4Subnet.parse("192.168.1.1") else {
            return XCTFail("缺少前缀应返回 malformed")
        }
        guard case .failure(.malformed) = IPv4Subnet.parse("192.168.1.0/33") else {
            return XCTFail("非法前缀应返回 malformed")
        }
        guard case .failure(.malformed) = IPv4Subnet.parse("192.168.1.0/abc") else {
            return XCTFail("非数字前缀应返回 malformed")
        }
        guard case .failure(.ipv6Unsupported) = IPv4Subnet.parse("fd00::1/64") else {
            return XCTFail("IPv6 应返回 unsupported")
        }
    }

    func testRejectsSubnetLargerThanLimit() {
        guard case .failure(.tooLarge(let hostCount, let limit)) = IPv4Subnet.parse("10.0.0.0/8") else {
            return XCTFail("过大的网段应返回 tooLarge")
        }
        XCTAssertEqual(hostCount, 16_777_214)
        XCTAssertEqual(limit, IPv4Subnet.maxHostCount)
    }
}

final class LANInterfaceTests: XCTestCase {
    func testSubnetIsDerivedFromHostAddress() {
        let item = LANInterface(name: "en0", address: "192.168.1.34", prefixLength: 24)

        XCTAssertEqual(item.networkCIDR, "192.168.1.0/24")
        XCTAssertEqual(item.addressCIDR, "192.168.1.34/24")
        XCTAssertTrue(item.isScannable)
    }

    func testLargeInterfaceSubnetIsNotScannable() {
        let item = LANInterface(name: "en0", address: "10.1.2.3", prefixLength: 16)

        XCTAssertFalse(item.isScannable)
    }

    /// 自动识别只应返回可扫描的局域网网卡，不应包含回环与 VPN 隧道
    func testDetectedInterfacesAreWellFormed() {
        for item in LANInterfaceProvider.activeIPv4Interfaces() {
            XCTAssertTrue((1...30).contains(item.prefixLength), item.displayName)
            XCTAssertNotNil(item.networkCIDR, item.displayName)
            XCTAssertFalse(item.name.hasPrefix("lo"), item.displayName)
            XCTAssertFalse(item.name.hasPrefix("utun"), item.displayName)
        }
    }
}

final class ARPCacheTests: XCTestCase {
    func testParsesMacOSARPOutput() {
        let output = """
        ? (192.168.1.1) at 3c:22:fb:12:34:56 on en0 ifscope [ethernet]
        ? (192.168.1.2) at (incomplete) on en0 ifscope [ethernet]
        ? (192.168.1.3) at 0:1b:63:84:45:e6 on en0 ifscope permanent [ethernet]
        ? (192.168.1.4) at 1:2:3:4:5:6 on en0 ifscope [ethernet]
        nonsense line
        ? (not-an-ip) at aa:bb:cc:dd:ee:ff on en0 ifscope [ethernet]
        """

        let entries = ARPCache.parse(output)

        XCTAssertEqual(entries.count, 3)
        XCTAssertEqual(entries["192.168.1.1"], "3c:22:fb:12:34:56")
        XCTAssertNil(entries["192.168.1.2"])
        XCTAssertEqual(entries["192.168.1.3"], "0:1b:63:84:45:e6")
        XCTAssertEqual(entries["192.168.1.4"], "1:2:3:4:5:6")
        XCTAssertNil(entries["not-an-ip"])
    }

    func testIgnoresInvalidMAC() {
        let output = "? (192.168.1.1) at not-a-mac on en0 ifscope [ethernet]"
        XCTAssertTrue(ARPCache.parse(output).isEmpty)
    }

    func testParsesNetstatNeighborRoutes() {
        let output = """
        Routing tables

        Internet:
        Destination        Gateway            Flags               Netif Expire
        default            10.74.200.1        UGScg                 en0
        10.74.200/24       link#17            UCS                   en0      !
        10.74.200.1        8:9b:4b:18:24:4d   UHLWIir               en0   1193
        10.74.200.9        3c:c7:86:a3:9b:2   UHLWI                 en0   1142
        10.74.200.10       (incomplete)       UHLWI                 en0      !
        224.0.0.251        1:0:5e:0:0:fb      UHmLWI                en0
        """

        let entries = ARPCache.parseNetstat(output)

        XCTAssertEqual(entries.count, 2)
        XCTAssertEqual(entries["10.74.200.1"], "8:9b:4b:18:24:4d")
        XCTAssertEqual(entries["10.74.200.9"], "3c:c7:86:a3:9b:2")
    }
}

final class LANPingProbeTests: XCTestCase {
    func testParsesLatencyFromPingOutput() {
        let output = """
        PING 192.168.1.1 (192.168.1.1): 56 data bytes
        64 bytes from 192.168.1.1: icmp_seq=0 ttl=64 time=1.234 ms
        """
        XCTAssertEqual(LANPingProbe.parseLatency(output), 1.234)
    }

    func testMissingLatencyReturnsNil() {
        XCTAssertNil(LANPingProbe.parseLatency("Request timeout for icmp_seq 0"))
    }
}

final class LANScannerTests: XCTestCase {
    /// 结果容器：扫描器回调在内部队列上触发，测试线程读取时需要加锁
    private final class ResultBox: @unchecked Sendable {
        private let lock = NSLock()
        private var hosts: [String: LANHost] = [:]
        private var progress: LANScanProgress?

        func record(_ host: LANHost) {
            lock.lock()
            hosts[host.ip] = host
            lock.unlock()
        }

        func record(_ progress: LANScanProgress) {
            lock.lock()
            self.progress = progress
            lock.unlock()
        }

        var snapshot: [String: LANHost] {
            lock.lock()
            defer { lock.unlock() }
            return hosts
        }

        var lastProgress: LANScanProgress? {
            lock.lock()
            defer { lock.unlock() }
            return progress
        }
    }

    func testMergesPingAndARPResults() throws {
        let subnet = try IPv4Subnet.parse("192.168.1.0/29").get()
        let answered: Set<String> = ["192.168.1.1", "192.168.1.6"]
        let arp = [
            "192.168.1.2": "aa:bb:cc:dd:ee:01",
            "192.168.1.6": "aa:bb:cc:dd:ee:02",
        ]

        let scanner = LANScanner(
            configuration: .init(maxConcurrent: 2, timeout: 0.2),
            probe: { host, _ in answered.contains(host) ? 1.5 : nil },
            arpProvider: { arp }
        )
        let box = ResultBox()
        let finished = expectation(description: "scan finished")

        scanner.onHost = { box.record($0) }
        scanner.onProgress = { box.record($0) }
        scanner.onFinish = { finished.fulfill() }

        scanner.start(subnet: subnet)
        wait(for: [finished], timeout: 5)

        let hosts = box.snapshot
        XCTAssertEqual(hosts.count, 6)

        XCTAssertEqual(hosts["192.168.1.1"]?.status, .inUse)
        XCTAssertEqual(hosts["192.168.1.1"]?.latencyMs, 1.5)
        XCTAssertNil(hosts["192.168.1.1"]?.mac)

        // 只有 ARP 记录、没有回包的地址同样判定为占用
        XCTAssertEqual(hosts["192.168.1.2"]?.status, .inUse)
        XCTAssertNil(hosts["192.168.1.2"]?.latencyMs)
        XCTAssertEqual(hosts["192.168.1.2"]?.mac, "aa:bb:cc:dd:ee:01")

        XCTAssertEqual(hosts["192.168.1.3"]?.status, .unused)
        XCTAssertEqual(hosts["192.168.1.6"]?.status, .inUse)
        XCTAssertEqual(hosts["192.168.1.6"]?.latencyMs, 1.5)
        XCTAssertEqual(hosts["192.168.1.6"]?.mac, "aa:bb:cc:dd:ee:02")

        XCTAssertEqual(box.lastProgress?.completed, 6)
        XCTAssertEqual(box.lastProgress?.total, 6)
    }

    func testStopFinishesAndDiscardsInFlightResults() throws {
        let subnet = try IPv4Subnet.parse("192.168.1.0/30").get()
        let scanner = LANScanner(
            configuration: .init(maxConcurrent: 1, timeout: 5),
            probe: { _, _ in
                Thread.sleep(forTimeInterval: 0.05)
                return 1.0
            },
            arpProvider: { [:] }
        )
        let box = ResultBox()
        let finished = expectation(description: "scan stopped")

        scanner.onHost = { box.record($0) }
        scanner.onFinish = { finished.fulfill() }

        scanner.start(subnet: subnet)
        scanner.stop()
        wait(for: [finished], timeout: 5)

        // 停止后不应再产生探测结果
        XCTAssertTrue(box.snapshot.values.allSatisfy { $0.status == .pending })
    }
}
