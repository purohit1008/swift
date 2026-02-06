import SwiftUI
import SwiftData

@main
struct PausedApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Pause.self) // Ensure it is outside the WindowGroup brackets
    }
}
