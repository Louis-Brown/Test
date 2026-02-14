import SwiftUI
import SwiftData

struct ManageView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: [SortDescriptor(\Landmark.name)]) private var landmarks: [Landmark]

    @State private var selection = Set<PersistentIdentifier>()
    @State private var editMode: EditMode = .inactive
    @State private var showingAdd = false
    @State private var showDeleteConfirmation = false

    var body: some View {
        List(landmarks, selection: $selection) { landmark in
            NavigationLink {
                LandmarkDetailView(landmark: landmark)
            } label: {
                LandmarkRow(landmark: landmark)
            }
        }
        .environment(\.editMode, $editMode)
        .navigationTitle("Manage")
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                EditButton()
            }
            ToolbarItemGroup(placement: .topBarTrailing) {
                Button("Delete") {
                    showDeleteConfirmation = true
                }
                .disabled(selection.isEmpty)

                Button {
                    showingAdd = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .confirmationDialog("Delete selected landmarks?", isPresented: $showDeleteConfirmation, titleVisibility: .visible) {
            Button("Delete", role: .destructive) {
                deleteSelected()
            }
        }
        .sheet(isPresented: $showingAdd) {
            LandmarkEditorView(mode: .create) { landmark in
                try LandmarkRepository(modelContext: modelContext).insert(landmark)
            }
        }
    }

    private func deleteSelected() {
        let targets = landmarks.filter { selection.contains($0.persistentModelID) }
        do {
            try LandmarkRepository(modelContext: modelContext).delete(landmarks: targets)
            selection.removeAll()
        } catch {
            assertionFailure("Failed to delete selected landmarks: \(error)")
        }
    }
}
