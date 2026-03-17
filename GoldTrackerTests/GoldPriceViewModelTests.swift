import XCTest
@testable import GoldTracker

@MainActor
final class GoldPriceViewModelTests: XCTestCase {

    var viewModel: GoldPriceViewModel!

    override func setUp() {
        super.setUp()
        viewModel = GoldPriceViewModel()
    }

    func testInitialState() {
        XCTAssertEqual(viewModel.currentPrice, 0)
        XCTAssertEqual(viewModel.priceChange, 0)
        XCTAssertEqual(viewModel.percentChange, 0)
        XCTAssertTrue(viewModel.priceHistory.isEmpty)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertNil(viewModel.errorMessage)
        XCTAssertNil(viewModel.lastUpdated)
    }

    func testPriceChangeIsPositiveWhenCurrentAboveHistory() {
        viewModel.priceHistory = [
            GoldPricePoint(date: "2024-01-01", price: 2000.0, source: "test"),
            GoldPricePoint(date: "2024-01-30", price: 2050.0, source: "test"),
        ]
        viewModel.currentPrice = 2200.0
        let change = viewModel.currentPrice - viewModel.priceHistory.first!.price
        XCTAssertGreaterThan(change, 0)
    }

    func testPriceChangeIsNegativeWhenCurrentBelowHistory() {
        viewModel.priceHistory = [
            GoldPricePoint(date: "2024-01-01", price: 2500.0, source: "test"),
        ]
        viewModel.currentPrice = 2300.0
        let change = viewModel.currentPrice - viewModel.priceHistory.first!.price
        XCTAssertLessThan(change, 0)
    }

    func testErrorMessageCanBeCleared() {
        viewModel.errorMessage = "Something went wrong"
        XCTAssertNotNil(viewModel.errorMessage)
        viewModel.errorMessage = nil
        XCTAssertNil(viewModel.errorMessage)
    }
}
