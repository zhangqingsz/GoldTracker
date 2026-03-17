import Foundation

struct GoldPricePoint: Codable, Identifiable {
    let date: String
    let price: Double
    let source: String

    var id: String { date }

    var parsedDate: Date {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.timeZone = TimeZone(identifier: "UTC")
        return formatter.date(from: date) ?? Date()
    }
}
