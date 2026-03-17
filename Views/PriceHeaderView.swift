import SwiftUI

struct PriceHeaderView: View {
    @ObservedObject var viewModel: GoldPriceViewModel

    private var changeColor: Color {
        if viewModel.priceChange > 0 { return .green }
        if viewModel.priceChange < 0 { return .red }
        return .secondary
    }

    private var changeArrow: String {
        viewModel.priceChange >= 0 ? "arrow.up.right" : "arrow.down.right"
    }

    var body: some View {
        VStack(spacing: 8) {
            Text("$\(viewModel.currentPrice, specifier: "%.2f")")
                .font(.system(size: 52, weight: .bold, design: .rounded))
                .contentTransition(.numericText())
                .animation(.easeInOut, value: viewModel.currentPrice)

            Text("per troy oz · XAU/USD")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            HStack(spacing: 6) {
                Image(systemName: changeArrow)
                    .font(.footnote.weight(.semibold))

                Text("\(viewModel.priceChange >= 0 ? "+" : "")\(viewModel.priceChange, specifier: "%.2f")")
                    .font(.subheadline.weight(.semibold))

                Text("(\(viewModel.percentChange >= 0 ? "+" : "")\(viewModel.percentChange, specifier: "%.2f")%)")
                    .font(.subheadline)
            }
            .foregroundStyle(changeColor)
            .contentTransition(.numericText())
            .animation(.easeInOut, value: viewModel.priceChange)

            Text("30-day change")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
