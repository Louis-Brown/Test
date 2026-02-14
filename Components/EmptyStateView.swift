import SwiftUI

struct EmptyStateView: View {
    let title: String
    let message: String

    var body: some View {
        ContentUnavailableView {
            Label(title, systemImage: "mountain.2.fill")
        } description: {
            Text(message)
        }
    }
}
