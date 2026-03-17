import SwiftUI
import Charts

struct PriceChartView: View {
    @ObservedObject var viewModel: GoldPriceViewModel

    private var changeColor: Color {
        if viewModel.priceChange > 0 { return .green }
        if viewModel.priceChange < 0 { return .red }
        return .blue
    }

    private var yDomain: ClosedRange<Double> {
        guard !viewModel.priceHistory.isEmpty else { return 0...1 }
        let prices = viewModel.priceHistory.map { $0.price }
        let min = (prices.min() ?? 0) * 0.995
        let max = (prices.max() ?? 1) * 1.005
        return min...max
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("30-Day History")
                .font(.headline)

            if viewModel.priceHistory.isEmpty {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.secondarySystemBackground))
                    .frame(height: 220)
                    .overlay {
                        if viewModel.isLoading {
                            ProgressView()
                        } else {
                            Text("No data available")
                                .foregroundStyle(.secondary)
                        }
                    }
            } else {
                Chart(viewModel.priceHistory) { point in
                    LineMark(
                        x: .value("Date", point.parsedDate),
                        y: .value("Price", point.price)
                    )
                    .foregroundStyle(changeColor)
                    .interpolationMethod(.catmullRom)

                    AreaMark(
                        x: .value("Date", point.parsedDate),
                        y: .value("Price", point.price)
                    )
                    .foregroundStyle(
                        LinearGradient(
                            colors: [changeColor.opacity(0.25), .clear],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .interpolationMethod(.catmullRom)
                }
                .chartYScale(domain: yDomain)
                .chartXAxis {
                    AxisMarks(values: .stride(by: .month)) { _ in
                        AxisValueLabel(format: .dateTime.month(.abbreviated))
                        AxisGridLine()
                    }
                }
                .chartYAxis {
                    AxisMarks { value in
                        AxisValueLabel {
                            if let v = value.as(Double.self) {
                                Text("$\(v, specifier: "%.0f")")
                                    .font(.caption2)
                            }
                        }
                        AxisGridLine()
                    }
                }
                .frame(height: 220)
                .padding(.horizontal, 4)
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
