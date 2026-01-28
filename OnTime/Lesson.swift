import SwiftData
import Foundation

enum Weekday: String, CaseIterable, Identifiable, Codable {
    case monday = "Понедельник"
    case tuesday = "Вторник"
    case wednesday = "Среда"
    case thursday = "Четверг"
    case friday = "Пятница"
    case saturday = "Суббота"
    
    var id: String { self.rawValue }
}

@Model
final class Lesson: Identifiable {
    var id: UUID = UUID()
    var weekday: Weekday
    var LessonTime: String
    var LessonName: String
    var place: String
    
    init(weekday: Weekday, LessonTime: String, LessonName: String, place: String) {
        self.weekday = weekday
        self.LessonTime = LessonTime
        self.LessonName = LessonName
        self.place = place
    }
}
