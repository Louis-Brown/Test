import SwiftUI
import SwiftData
import MapKit

struct LandmarkMapView: View {
    @Query private var landmarks: [Landmark]
    @State private var selectedID: PersistentIdentifier?

    private var selectedLandmark: Landmark? {
        guard let selectedID else { return nil }
        return landmarks.first { $0.persistentModelID == selectedID }
    }

    var body: some View {
        Map(selection: $selectedID) {
            ForEach(landmarks) { landmark in
                Marker(landmark.name, coordinate: landmark.coordinate)
                    .tag(landmark.persistentModelID)
            }
        }
        .overlay(alignment: .bottom) {
            if let selectedLandmark {
                GlassPanel {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(selectedLandmark.name).font(.headline)
                        Text("\(selectedLandmark.park), \(selectedLandmark.state)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        NavigationLink("Open details") {
                            LandmarkDetailView(landmark: selectedLandmark)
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
