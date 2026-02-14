import SwiftUI
import SwiftData

@main
struct LandmarksSwiftUIApp: App {
    @AppStorage("appearanceMode") private var appearanceModeRawValue: String = AppearanceMode.system.rawValue

    private let sharedModelContainer: ModelContainer = {
        let schema = Schema([Landmark.self])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            RootTabView()
                .preferredColorScheme(AppearanceMode(rawValue: appearanceModeRawValue)?.colorScheme)
                .task {
                    let repository = LandmarkRepository(modelContext: sharedModelContainer.mainContext)
                    try? repository.seedIfNeeded()
                }
        }
        .modelContainer(sharedModelContainer)
    }
}

enum AppearanceMode: String, CaseIterable, Identifiable {
    case system
    case light
    case dark

    var id: String { rawValue }

    var colorScheme: ColorScheme? {
        switch self {
        case .system:
            return nil
        case .light:
            return .light
        case .dark:
            return .dark
        }
    }

    var label: String {
        switch self {
        case .system: return "System"
        case .light: return "Light"
        case .dark: return "Dark"
        }
    }
}
