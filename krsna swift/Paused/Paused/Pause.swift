import Foundation
import SwiftData

@Model
class Pause {
    var title: String
    var topic: String
    var status: String // New: "Stuck", "In Progress", or "Finished"
    var mood: String   // New: Emoji like ☕️, 🤯, 🚀
    var timestamp: Date
    
    init(title: String, topic: String, status: String = "Stuck", mood: String = "☕️") {
        self.title = title
        self.topic = topic
        self.status = status
        self.mood = mood
        self.timestamp = Date()
    }
}
