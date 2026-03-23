import Foundation
import Combine

@MainActor
class GoldPriceViewModel: ObservableObject {
    @Published var currentPrice: Double = 0
    @Published var priceChange: Double = 0
    @Published var percentChange: Double = 0
    @Published var priceHistory: [GoldPricePoint] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    @Published var lastUpdated: Date? = nil

    private let service = GoldPriceService()
    private var timerCancellable: AnyCancellable?

    init() {
        startAutoRefresh()
    }

    func refresh() async {
        isLoading = true
        errorMessage = nil

        do {
            async let priceFetch = service.fetchCurrentPrice()
            async let historyFetch = service.fetchPriceHistory()

            let (price, history) = try await (priceFetch, historyFetch)

            currentPrice = price.price
            priceHistory = history

            if let oldest = history.first {
                priceChange = price.price - oldest.price
                percentChange = oldest.price > 0 ? (priceChange / oldest.price) * 100 : 0
            }

            lastUpdated = Date()
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    private func startAutoRefresh() {
        timerCancellable = Timer.publish(every: 60, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self else { return }
                Task { await self.refresh() }
            }
    }
}
