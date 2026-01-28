import SwiftUI
import SwiftData

@main
struct OnTimeApp: App {

    var body: some Scene {
        WindowGroup {
            ContentView()
        }.modelContainer(for: Lesson.self)
    }
}
