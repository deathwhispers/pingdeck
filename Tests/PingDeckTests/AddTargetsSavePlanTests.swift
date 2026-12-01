import XCTest
import PingCore
@testable import PingDeck

final class AddTargetsSavePlanTests: XCTestCase {
    /// 仅改分组颜色：替换模式下编辑区没有变化，不应重新导入目标
    func testColorOnlySaveDoesNotImportTargets() {
        let plan = AddTargetsSavePlan.resolve(
            mode: .replace,
            text: "1.1.1.1, DNS, Prod",
            autoPrefillText: "1.1.1.1, DNS, Prod",
            importableCount: 1,
            group: "Prod",
            color: .blue,
            savedColor: nil
        )

        XCTAssertFalse(plan.importsTargets)
        XCTAssertTrue(plan.updatesGroupColor)
        XCTAssertTrue(plan.canSave)
    }

    /// 仅导入目标：颜色未变化时只导入
    func testTargetOnlySaveDoesNotUpdateColor() {
        let plan = AddTargetsSavePlan.resolve(
            mode: .replace,
            text: "1.1.1.1, DNS, Prod\n2.2.2.2",
            autoPrefillText: "1.1.1.1, DNS, Prod",
            importableCount: 2,
            group: "Prod",
            color: .blue,
            savedColor: .blue
        )

        XCTAssertTrue(plan.importsTargets)
        XCTAssertFalse(plan.updatesGroupColor)
        XCTAssertTrue(plan.canSave)
    }

    /// 目标与颜色同时变化
    func testTargetAndColorChangeTogether() {
        let plan = AddTargetsSavePlan.resolve(
            mode: .append,
            text: "2.2.2.2",
            autoPrefillText: "",
            importableCount: 1,
            group: "Prod",
            color: .green,
            savedColor: nil
        )

        XCTAssertTrue(plan.importsTargets)
        XCTAssertTrue(plan.updatesGroupColor)
        XCTAssertTrue(plan.canSave)
    }

    /// 没有任何变化时不能保存
    func testNoChangesCannotSave() {
        let plan = AddTargetsSavePlan.resolve(
            mode: .replace,
            text: "1.1.1.1, DNS, Prod",
            autoPrefillText: "1.1.1.1, DNS, Prod",
            importableCount: 1,
            group: "Prod",
            color: nil,
            savedColor: nil
        )

        XCTAssertFalse(plan.importsTargets)
        XCTAssertFalse(plan.updatesGroupColor)
        XCTAssertFalse(plan.canSave)
    }

    /// 默认分组没有颜色，颜色差异不生效
    func testEmptyGroupIgnoresColorChange() {
        let plan = AddTargetsSavePlan.resolve(
            mode: .append,
            text: "",
            autoPrefillText: "",
            importableCount: 0,
            group: "",
            color: .red,
            savedColor: nil
        )

        XCTAssertFalse(plan.updatesGroupColor)
        XCTAssertFalse(plan.canSave)
    }
}
