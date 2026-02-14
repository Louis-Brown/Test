import SwiftUI
import SwiftData

struct ExploreView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: [SortDescriptor(\Landmark.name, order: .forward)]) private var landmarks: [Landmark]

    @State private var searchText = ""
    @State private var selectedCategory: Category?
    @State private var showFavoritesOnly = false
    @State private var showingAdd = false

    private var filteredLandmarks: [Landmark] {
        landmarks.filter { landmark in
            let searchMatch = searchText.isEmpty || landmark.name.localizedCaseInsensitiveContains(searchText) || landmark.park.localizedCaseInsensitiveContains(searchText)
            let categoryMatch = selectedCategory == nil || landmark.category == selectedCategory
            let favoriteMatch = !showFavoritesOnly || landmark.isFavorite
            return searchMatch && categoryMatch && favoriteMatch
        }
    }

    var body: some View {
        Group {
            if filteredLandmarks.isEmpty {
                EmptyStateView(title: "No Landmarks", message: "Try changing search or filters.")
            } else {
                List(filteredLandmarks) { landmark in
                    NavigationLink {
                        LandmarkDetailView(landmark: landmark)
                    } label: {
                        LandmarkRow(landmark: landmark)
                    }
                }
                .scrollContentBackground(.hidden)
            }
        }
        .background(.ultraThinMaterial)
        .navigationTitle("Explore")
        .searchable(text: $searchText)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Menu {
                    Toggle("Favorites only", isOn: $showFavoritesOnly)

                    Picker("Category", selection: $selectedCategory) {
                        Text("All").tag(Optional<Category>.none)
                        ForEach(Category.allCases) { category in
                            Text(category.rawValue).tag(Optional(category))
                        }
                    }
                } label: {
                    Image(systemName: "line.3.horizontal.decrease.circle")
                }
            }

            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showingAdd = true
                } label: {
                    Image(systemName: "plus")
                }
                .accessibilityLabel("Add Landmark")
            }
        }
        .sheet(isPresented: $showingAdd) {
            LandmarkEditorView(mode: .create) { landmark in
                try LandmarkRepository(modelContext: modelContext).insert(landmark)
            }
        }
    }
}
