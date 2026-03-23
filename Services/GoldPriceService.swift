import Foundation

enum GoldPriceError: LocalizedError {
    case invalidURL
    case networkError(Error)
    case decodingError(Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL: return "Invalid API URL."
        case .networkError(let e): return "Network error: \(e.localizedDescription)"
        case .decodingError(let e): return "Failed to parse data: \(e.localizedDescription)"
        }
    }
}

struct GoldPriceService {
    private let currentPriceURL = URL(string: "https://api.gold-api.com/price/XAU")!
    private let historyURL = URL(string: "https://freegoldapi.com/data/latest.json")!

    func fetchCurrentPrice() async throws -> GoldPrice {
        do {
            let (data, _) = try await URLSession.shared.data(from: currentPriceURL)
            let price = try JSONDecoder().decode(GoldPrice.self, from: data)
            return price
        } catch let error as DecodingError {
            throw GoldPriceError.decodingError(error)
        } catch {
            throw GoldPriceError.networkError(error)
        }
    }

    func fetchPriceHistory(limit: Int = 30) async throws -> [GoldPricePoint] {
        do {
            let (data, _) = try await URLSession.shared.data(from: historyURL)
            let all = try JSONDecoder().decode([GoldPricePoint].self, from: data)
            let sorted = all.sorted { $0.date < $1.date }
            return Array(sorted.suffix(limit))
        } catch let error as DecodingError {
            throw GoldPriceError.decodingError(error)
        } catch {
            throw GoldPriceError.networkError(error)
        }
    }
}
