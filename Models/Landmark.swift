import Foundation
import SwiftData
import CoreLocation

@Model
final class Landmark {
    @Attribute(.unique) var uuid: UUID
    var name: String
    var park: String
    var state: String
    var details: String
    var isFavorite: Bool
    var categoryRawValue: String
    var latitude: Double
    var longitude: Double
    var imageName: String?
    var createdAt: Date
    var updatedAt: Date

    init(
        uuid: UUID = UUID(),
        name: String,
        park: String,
        state: String,
        details: String,
        isFavorite: Bool = false,
        category: Category,
        latitude: Double,
        longitude: Double,
        imageName: String? = nil,
        createdAt: Date = .now,
        updatedAt: Date = .now
    ) {
        self.uuid = uuid
        self.name = name
        self.park = park
        self.state = state
        self.details = details
        self.isFavorite = isFavorite
        self.categoryRawValue = category.rawValue
        self.latitude = latitude
        self.longitude = longitude
        self.imageName = imageName
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }

    var category: Category {
        get { Category(rawValue: categoryRawValue) ?? .other }
        set { categoryRawValue = newValue.rawValue }
    }

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

    var id: UUID { uuid }
}

enum Category: String, CaseIterable, Codable, Identifiable {
    case lakes = "Lakes"
    case rivers = "Rivers"
    case mountains = "Mountains"
    case parks = "Parks"
    case other = "Other"

    var id: String { rawValue }
}
