import SwiftUI

struct LandmarkRow: View {
    let landmark: Landmark

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(landmark.name)
                    .font(.headline)
                Text("\(landmark.park) · \(landmark.state)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            if landmark.isFavorite {
                Image(systemName: "star.fill")
                    .foregroundStyle(.yellow)
                    .accessibilityLabel("Favorite")
            }
        }
        .padding(.vertical, 6)
    }
}
