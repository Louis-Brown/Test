import SwiftUI
import SwiftData

struct LandmarkDetailView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    let landmark: Landmark

    @State private var showingEdit = false
    @State private var showDeleteConfirmation = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                GlassCard {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(landmark.name)
                            .font(.title.bold())
                        Text("\(landmark.park), \(landmark.state)")
                            .foregroundStyle(.secondary)
                        Text(landmark.details)
                            .font(.body)
                    }
                }

                if landmark.isFavorite {
                    Label("Favorite", systemImage: "star.fill")
                        .foregroundStyle(.yellow)
                }
            }
            .padding()
        }
        .navigationTitle("Details")
        .toolbar {
            ToolbarItemGroup(placement: .topBarTrailing) {
                Button("Edit") { showingEdit = true }
                Button(role: .destructive) { showDeleteConfirmation = true } label: {
                    Image(systemName: "trash")
                }
            }
        }
        .confirmationDialog("Delete this landmark?", isPresented: $showDeleteConfirmation, titleVisibility: .visible) {
            Button("Delete", role: .destructive) {
                do {
                    try LandmarkRepository(modelContext: modelContext).delete(landmark)
                    dismiss()
                } catch {
                    assertionFailure("Failed to delete landmark: \(error)")
                }
            }
        }
        .sheet(isPresented: $showingEdit) {
            LandmarkEditorView(mode: .edit(landmark)) { _ in }
        }
    }
}
