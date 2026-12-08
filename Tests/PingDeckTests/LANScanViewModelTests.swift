import XCTest
import PingCore
@testable import PingDeck

final class LANScanViewModelTests: XCTestCase {
    private func makeModel(_ hosts: [String] = []) -> PingDeckViewModel {
        let configuration = AppConfiguration(targets: hosts.map { PingTarget(host: $0) })
        return PingDeckViewModel(configuration: configuration, store: InMemoryConfigStore())
    }

    func testAddLANHostsSkipsExistingAndDuplicatesWithinBatch() {
        let model = makeModel(["192.168.1.1"])

        let result = model.addLANHostsToTargets([
            "192.168.1.1",
            "192.168.1.2",
            "192.168.1.2",
        ])

        XCTAssertEqual(result.added, 1)
        XCTAssertEqual(result.skipped, 2)
        XCTAssertEqual(Set(model.targets.map(\.host)), ["192.168.1.1", "192.168.1.2"])
        XCTAssertFalse(model.isRunning)
    }

    func testAddLANHostsReturnsZeroWhenEverythingExists() {
        let model = makeModel(["192.168.1.2"])
        let originalID = model.targets[0].id

        let result = model.addLANHostsToTargets(["192.168.1.2"])

        XCTAssertEqual(result.added, 0)
        XCTAssertEqual(result.skipped, 1)
        XCTAssertEqual(model.targets.map(\.id), [originalID])
    }

    func testOpenLANScanSheetPresentsSheet() {
        let model = makeModel()

        model.openLANScanSheet()

        guard case .lanScan? = model.sheet else {
            return XCTFail("openLANScanSheet 应展示局域网扫描面板")
        }
    }

    func testCloseLANScanSheetClearsSheetAndStopsScanning() {
        let model = makeModel()
        model.openLANScanSheet()

        model.closeLANScanSheet()

        XCTAssertNil(model.sheet)
        XCTAssertFalse(model.isLANScanning)
    }
}
