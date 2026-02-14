import Foundation

struct SeedData {
    static let landmarks: [Landmark] = [
        Landmark(
            name: "Turtle Rock",
            park: "Joshua Tree National Park",
            state: "California",
            details: "A dramatic granite formation in the California desert.",
            isFavorite: true,
            category: .mountains,
            latitude: 34.011_286,
            longitude: -116.166_868,
            imageName: "turtlerock"
        ),
        Landmark(
            name: "Silver Salmon Creek",
            park: "Lake Clark National Park and Preserve",
            state: "Alaska",
            details: "Known for bear viewing and beautiful coastal landscapes.",
            isFavorite: false,
            category: .rivers,
            latitude: 59.980_167,
            longitude: -152.665_167,
            imageName: "silversalmoncreek"
        ),
        Landmark(
            name: "Chilkoot Trail",
            park: "Klondike Gold Rush National Historical Park",
            state: "Alaska",
            details: "Historic trail with scenic mountain vistas.",
            isFavorite: false,
            category: .parks,
            latitude: 59.560_551,
            longitude: -135.334_571,
            imageName: "chilkoottrail"
        )
    ]
}
