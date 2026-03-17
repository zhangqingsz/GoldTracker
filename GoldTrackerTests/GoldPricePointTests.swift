import XCTest
@testable import GoldTracker

final class GoldPricePointTests: XCTestCase {

    func testParsedDateComponents() {
        let point = GoldPricePoint(date: "2024-03-15", price: 2100.0, source: "test")
        let calendar = Calendar(identifier: .gregorian)
        let components = calendar.dateComponents(in: TimeZone(identifier: "UTC")!, from: point.parsedDate)
        XCTAssertEqual(components.year, 2024)
        XCTAssertEqual(components.month, 3)
        XCTAssertEqual(components.day, 15)
    }

    func testInvalidDateFallsBackWithoutCrash() {
        let point = GoldPricePoint(date: "not-a-date", price: 0, source: "")
        XCTAssertNotNil(point.parsedDate)
    }

    func testIdEqualsDate() {
        let point = GoldPricePoint(date: "2024-01-01", price: 1900.0, source: "test")
        XCTAssertEqual(point.id, "2024-01-01")
    }

    func testCodableRoundTrip() throws {
        let json = """
        {"date":"2024-06-01","price":2350.5,"source":"market"}
        """.data(using: .utf8)!
        let point = try JSONDecoder().decode(GoldPricePoint.self, from: json)
        XCTAssertEqual(point.date, "2024-06-01")
        XCTAssertEqual(point.price, 2350.5)
        XCTAssertEqual(point.source, "market")
    }
}
