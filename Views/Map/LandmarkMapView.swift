import SwiftUI
import SwiftData
import MapKit

struct LandmarkMapView: View {
    @Query private var landmarks: [Landmark]
    @State private var selected: Landmark?

    var body: some View {
        Map(selection: $selected) {
            ForEach(landmarks) { landmark in
                Marker(landmark.name, coordinate: landmark.coordinate)
                    .tag(landmark)
            }
        }
        .overlay(alignment: .bottom) {
            if let selected {
                GlassPanel {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(selected.name).font(.headline)
                        Text("\(selected.park), \(selected.state)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        NavigationLink("Open details") {
                            LandmarkDetailView(landmark: selected)
                        }
                        .font(.subheadline.weight(.semibold))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding()
            }
        }
        .navigationTitle("Map")
    }
}
