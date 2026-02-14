import SwiftUI

struct LandmarkEditorView: View {
    enum Mode {
        case create
        case edit(Landmark)

        var title: String {
            switch self {
            case .create: return "Add Landmark"
            case .edit: return "Edit Landmark"
            }
        }
    }

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    let mode: Mode
    let onCreate: (Landmark) throws -> Void

    @State private var name = ""
    @State private var park = ""
    @State private var state = ""
    @State private var details = ""
    @State private var isFavorite = false
    @State private var category: Category = .other
    @State private var latitude = ""
    @State private var longitude = ""
    @State private var imageName = ""
    @State private var showError = false
    @State private var errorMessage = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Basic") {
                    TextField("Name", text: $name)
                    TextField("Park", text: $park)
                    TextField("State", text: $state)
                    TextField("Details", text: $details, axis: .vertical)
                        .lineLimit(3...6)
                    Toggle("Favorite", isOn: $isFavorite)
                    Picker("Category", selection: $category) {
                        ForEach(Category.allCases) { option in
                            Text(option.rawValue).tag(option)
                        }
                    }
                }

                Section("Location") {
                    TextField("Latitude", text: $latitude)
                        .keyboardType(.decimalPad)
                    TextField("Longitude", text: $longitude)
                        .keyboardType(.decimalPad)
                    TextField("Image Name (optional)", text: $imageName)
                }
            }
            .navigationTitle(mode.title)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }
                        .disabled(!isValid)
                }
            }
            .alert("Could not save", isPresented: $showError) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(errorMessage)
            }
            .onAppear(perform: configure)
        }
    }

    private var isValid: Bool {
        !name.isEmpty && !park.isEmpty && !state.isEmpty && Double(latitude) != nil && Double(longitude) != nil
    }

    private func configure() {
        guard case let .edit(landmark) = mode else { return }
        name = landmark.name
        park = landmark.park
        state = landmark.state
        details = landmark.details
        isFavorite = landmark.isFavorite
        category = landmark.category
        latitude = String(landmark.latitude)
        longitude = String(landmark.longitude)
        imageName = landmark.imageName ?? ""
    }

    private func save() {
        guard let latitudeValue = Double(latitude), let longitudeValue = Double(longitude) else {
            errorMessage = "Latitude and longitude must be valid numbers."
            showError = true
            return
        }

        do {
            switch mode {
            case .create:
                let landmark = Landmark(
                    name: name,
                    park: park,
                    state: state,
                    details: details,
                    isFavorite: isFavorite,
                    category: category,
                    latitude: latitudeValue,
                    longitude: longitudeValue,
                    imageName: imageName.isEmpty ? nil : imageName
                )
                try onCreate(landmark)
            case let .edit(existing):
                existing.name = name
                existing.park = park
                existing.state = state
                existing.details = details
                existing.isFavorite = isFavorite
                existing.category = category
                existing.latitude = latitudeValue
                existing.longitude = longitudeValue
                existing.imageName = imageName.isEmpty ? nil : imageName
                existing.updatedAt = .now
                try modelContext.save()
            }
            dismiss()
        } catch {
            errorMessage = error.localizedDescription
            showError = true
        }
    }
}
