import SwiftUI
import SwiftData

struct ScheduleView: View {
        @Environment(\.modelContext) var modelContext
        @Query(sort: \Lesson.LessonTime, order: .forward) var lessons: [Lesson]
    
        @State var lessonsToEdit: [Lesson] = [
            Lesson(weekday: Weekday(rawValue: "Понедельник") ?? .monday, LessonTime: "8:00-9:20", LessonName: "Физическая культура", place: "Спорткомплекс"),
            Lesson(weekday: Weekday(rawValue: "Понедельник") ?? .monday, LessonTime: "11:15-12:35", LessonName: "АПИС", place: "609"),
            Lesson(weekday: Weekday(rawValue: "Понедельник") ?? .monday, LessonTime: "13:00-14:20", LessonName: "Технологии программирования", place: "609"),
            Lesson(weekday: Weekday(rawValue: "Понедельник") ?? .monday, LessonTime: "14:30-15:50", LessonName: "Английский язык", place: "342"),
            
            Lesson(weekday: Weekday(rawValue: "Вторник") ?? .tuesday, LessonTime: "9:45-11:05", LessonName: "ДС", place: "410"),
            Lesson(weekday: Weekday(rawValue: "Вторник") ?? .tuesday, LessonTime: "11:15-12:35", LessonName: "Дискретная математика и мат. логика", place: "345"),
            Lesson(weekday: Weekday(rawValue: "Вторник") ?? .tuesday, LessonTime: "13:00-14:20", LessonName: "Английский язык", place: "339"),
            Lesson(weekday: Weekday(rawValue: "Вторник") ?? .tuesday, LessonTime: "14:30-15:50", LessonName: "Технологии программирования", place: "403"),
            
            
            Lesson(weekday: Weekday(rawValue: "Среда") ?? .wednesday, LessonTime: "9:45-11:05", LessonName: "Вычислительная геометрия и компьютерная графика", place: "606"),
            Lesson(weekday: Weekday(rawValue: "Среда") ?? .wednesday, LessonTime: "11:15-12:35", LessonName: "Веб-программирование", place: "609"),
            Lesson(weekday: Weekday(rawValue: "Среда") ?? .wednesday, LessonTime: "13:00-14:20", LessonName: "Дифференциальные уравнения", place: "609"),
            
            
            Lesson(weekday: Weekday(rawValue: "Четверг") ?? .thursday, LessonTime: "8:15-9:35", LessonName: "АПИС", place: "407"),
            Lesson(weekday: Weekday(rawValue: "Четверг") ?? .thursday, LessonTime: "9:45-11:05", LessonName: "Вычисительная геометрия и компьютерная графика", place: "407"),
            Lesson(weekday: Weekday(rawValue: "Четверг") ?? .thursday, LessonTime: "11:15-12:35", LessonName: "Численные методы", place: "407"),
            Lesson(weekday: Weekday(rawValue: "Четверг") ?? .thursday, LessonTime: "13:00-14:20", LessonName: "Дискретная математика и мат. логика", place: "345"),
            Lesson(weekday: Weekday(rawValue: "Четверг") ?? .thursday, LessonTime: "14:30-15:50", LessonName: "Физическая культура", place: "Спорткомплекс"),
            
            
            Lesson(weekday: Weekday(rawValue: "Пятница") ?? .friday, LessonTime: "8:15-9:35", LessonName: "Теория функций комплексной переменной", place: "609"),
            Lesson(weekday: Weekday(rawValue: "Пятница") ?? .friday, LessonTime: "9:45-11:05", LessonName: "ДС", place: "410"),
            Lesson(weekday: Weekday(rawValue: "Пятница") ?? .friday, LessonTime: "13:00-14:20", LessonName: "Дифференциальные уравнения", place: "345"),
            Lesson(weekday: Weekday(rawValue: "Пятница") ?? .friday, LessonTime: "14:30-15:50", LessonName: "Базы данных", place: "410")
        ]
    
        func addNewLesson(for day: Weekday) {
            let newLesson = Lesson(weekday: day, LessonTime: "Введите время", LessonName: "Введите название занятия", place: "Введите аудиторию")
            modelContext.insert(newLesson)
            lessonsToEdit.append(newLesson)
            try? modelContext.save()
        }
    
    var body: some View {
        NavigationStack {
            VStack {
                List {
                    ForEach(Weekday.allCases) { day in
                        Section(header: HStack {
                            Text(day.rawValue)
                            Spacer()
                            Button(action: {
                                addNewLesson(for: day)
                            }) {
                                Image(systemName: "plus.circle")
                                    .foregroundColor(.green)
                            }
                        }) {
                            // Display lessons from the `lessons` array
                            ForEach(lessons.filter { $0.weekday == day }) { lesson in
                                NavigationLink(destination: EditLessonView(lesson: lesson)) {
                                    VStack(alignment: .leading){
                                        Text(lesson.LessonTime)
                                            .font(.system(size: 24))
                                            .foregroundColor(.black)
                                            .bold()
                                        Text(lesson.LessonName)
                                            .font(.system(size: 24))
                                            .foregroundColor(.black)
                                        Text(lesson.place)
                                            .font(.system(size: 24))
                                            .foregroundColor(.black)
                                    }
                                    Text("\(lesson.LessonTime) \(lesson.LessonName) \(lesson.place)")
                                }
                            }
                            // Display lessons from the `lessonsToEdit` array
                            ForEach(lessonsToEdit.filter { $0.weekday == day }) { lesson in
                                NavigationLink(destination: EditLessonView(lesson: lesson)) {
                                    VStack(alignment: .leading){
                                        Text(lesson.LessonTime)
                                            .font(.system(size: 20))
                                            .foregroundColor(.black)
                                            .bold()
                                        Text(lesson.LessonName)
                                            .font(.system(size: 18))
                                            .foregroundColor(.black)
                                        Text(lesson.place)
                                            .font(.system(size: 18))
                                            .foregroundColor(.black)
                                    }
//                                    Text("\(lesson.LessonTime) \(lesson.LessonName) \(lesson.place)")
                                }
                            }
                            .onDelete { indexSet in
                                deleteLessons(indexSet, for: day)
                            }
                        }
                    }
                }
                .listStyle(.plain)
            }
            .navigationBarTitle("Расписание")
        }
    }
    
        func deleteLessons(_ indexSet: IndexSet, for day: Weekday) {
            for index in indexSet {
                let lesson = lessons.filter { $0.weekday == day }[index]
                modelContext.delete(lesson)
            }
            try? modelContext.save()
        }
    }
    
    struct EditLessonView: View {
        @Environment(\.modelContext) var modelContext
        @Bindable var lesson: Lesson
        
        var body: some View {
            Form {
                Section(header: Text("Details")) {
                    TextField("Time", text: $lesson.LessonTime)
                    TextField("Name", text: $lesson.LessonName)
                    TextField("Place", text: $lesson.place)
                }
            }
            .navigationBarTitle("Edit Lesson")
            .navigationBarItems(trailing: Button("Save") {
                try? modelContext.save()
            })
        }
    }
    
#Preview {
    return ScheduleView()
}
