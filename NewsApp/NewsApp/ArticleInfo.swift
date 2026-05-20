import SwiftUI

struct Article: Equatable, Identifiable, Hashable, Codable {
    let id: UUID
    let title: String
    let content: String
    let imageURL: URL
    let publishedAt: Date
    let author: String?
    let category: Category

    var titleColor: Color {
        category.color
    }

    init(
        id: UUID = UUID(),
        title: String,
        content: String,
        imageURL: URL,
        publishedAt: Date,
        author: String? = nil,
        category: Category,
        ratings: [Double] = []
    ) {
        self.id = id
        self.title = title
        self.content = content
        self.imageURL = imageURL
        self.publishedAt = publishedAt
        self.author = author
        self.category = category
    }
}
