import Foundation
import SwiftData

@MainActor
struct LandmarkRepository {
    let modelContext: ModelContext

    func fetchAll() throws -> [Landmark] {
        try modelContext.fetch(FetchDescriptor<Landmark>())
    }

    func insert(_ landmark: Landmark) throws {
        modelContext.insert(landmark)
        try modelContext.save()
    }

    func update(_ landmark: Landmark, mutate: (Landmark) -> Void) throws {
        mutate(landmark)
        landmark.updatedAt = .now
        try modelContext.save()
    }

    func delete(_ landmark: Landmark) throws {
        modelContext.delete(landmark)
        try modelContext.save()
    }

    func delete(landmarks: [Landmark]) throws {
        landmarks.forEach { modelContext.delete($0) }
        try modelContext.save()
    }

    func resetAndSeedDemoData() throws {
        let existing = try fetchAll()
        try delete(landmarks: existing)
        try seedIfNeeded(force: true)
    }

    func seedIfNeeded(force: Bool = false) throws {
        if force == false {
            let count = try modelContext.fetchCount(FetchDescriptor<Landmark>())
            guard count == 0 else { return }
        }

        SeedData.landmarks.forEach { seed in
            let new = Landmark(
                name: seed.name,
                park: seed.park,
                state: seed.state,
                details: seed.details,
                isFavorite: seed.isFavorite,
                category: seed.category,
                latitude: seed.latitude,
                longitude: seed.longitude,
                imageName: seed.imageName
            )
            modelContext.insert(new)
        }
        try modelContext.save()
    }
}
