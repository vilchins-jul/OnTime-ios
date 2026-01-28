import SwiftUI

struct ScheduleViewModel: View{
    @Environment(\.modelContext) var modelContext
    @Query(sort: \Lesson.LessonTime, order: .forward) var lessons: [Lesson] = []
    
    @State private var lessonsToEdit: [Lesson] = []
    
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
                            ForEach(lessons.filter { $0.weekday == day }) { lesson in
                                NavigationLink(destination: EditLessonView(lesson: lesson)) {
                                    Text("\(lesson.LessonTime) \(lesson.LessonName) \(lesson.place)")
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

}
