import SwiftUI

struct FeedbackView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.openURL) private var openURL

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Button {
                        if let url = URL(string: "mailto:feedback@goldtracker.app?subject=GoldTracker%20Feedback") {
                            openURL(url)
                        }
                    } label: {
                        Label("Send Email", systemImage: "envelope")
                    }

                    Button {
                        if let url = URL(string: "https://apps.apple.com/app/idXXXXXXXXXX?action=write-review") {
                            openURL(url)
                        }
                    } label: {
                        Label("Rate on App Store", systemImage: "star")
                    }
                } header: {
                    Text("We'd love to hear from you")
                }
            }
            .navigationTitle("Feedback")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    FeedbackView()
}
