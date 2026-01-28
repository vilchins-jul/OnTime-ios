import SwiftUI
import SwiftData

struct ContentView: View {

    var body: some View {
        TabView {
            ScheduleView()
                .tabItem {
                    Label("Расписание", systemImage: "1.square.fill")
                }
            GamesView()
                .tabItem {
                    Label("Игры", systemImage: "2.square.fill")
                }
        }
    }
}

#Preview {
    ContentView()
}


/*import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) var modelContext
    @Query(sort: \Lesson.LessonTime, order: .forward) var lessons: [Lesson]
    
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

#Preview {
    ContentView().modelContainer(try! ModelContainer(for: Lesson.self))
}*/

/*import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) var modelContext
    @Query(sort: \Lesson.LessonTime, order: .forward) var lessons: [Lesson]
   
    @State private var lessonsToEdit: [Lesson] = []
    
    func addNewLesson() {
        let newLesson = Lesson(weekday: .monday, LessonTime: "Введите время", LessonName: "Введите название занятия", place: "Введите аудиторию")
        
        modelContext.insert(newLesson)
        lessonsToEdit.append(newLesson)
        try? modelContext.save()
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    Button(action: addNewLesson) {
                        Label("Add new", systemImage: "plus")
                            .foregroundColor(.green)
                    }
                    .padding()
                }
                List {
                    ForEach(Weekday.allCases) { day in
                        Section(header: Text(day.rawValue)) {
                            ForEach(lessons.filter { $0.weekday == day }) { lesson in
                                NavigationLink(destination: EditLessonView(lesson: lesson)) {
                                    Text("\(lesson.LessonTime) \(lesson.LessonName) \(lesson.place)")
                                }
                            }
                            .onDelete(perform: deleteLessons)
                        }
                    }
                }
                .listStyle(.plain)
            }
            .navigationBarTitle("Расписание")
        }
    }
    
    func deleteLessons(at offsets: IndexSet) {
        for index in offsets {
            let lesson = lessons[index]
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
    ContentView().modelContainer(try! ModelContainer(for: Lesson.self))
}*/


/*import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) var modelContext
    @Query(sort: \Lesson.LessonTime,order: .forward) var lessons: [Lesson]
   
    @State var personsToEdit:[Lesson] = []
    
    func addSamples(){
        let l1 = Lesson(LessonTime: "8:00-9:20", LessonName: "Физическая культура", place: "Спорткомплекс")
        let l2 = Lesson(LessonTime: "11:15-12:35", LessonName: "Анализ и проектирование информационных систем", place: "609")
        let l3 = Lesson(LessonTime: "13:00-14:20", LessonName: "Технологии программирования", place: "609")
        modelContext.insert(l1)
        modelContext.insert(l2)
        modelContext.insert(l3)
        try! modelContext.save()
    }
    func deleteLessons(_ indexSet: IndexSet) {
        for index in indexSet {
            let lessonToDelete = lessons[index]
            modelContext.delete(lessonToDelete)
        }
    }
    func addNewLesson(){
        let newLesson = Lesson(LessonTime: "Введите время", LessonName: "Введите название занятия", place: "Введите аудиторию")
        modelContext.insert(newLesson)
        personsToEdit.append(newLesson)
    }
    
    
    var body: some View {
        NavigationStack(path: $personsToEdit){
            VStack {
                HStack{
                    
                    Button("Add samples",systemImage: "pencil",action: addSamples)
                        .padding(.leading,20)
                    Spacer()
                    Button("Add new",systemImage: "plus",action: addNewLesson)
                        .foregroundColor(.green)
                        .padding(.trailing,20)
                }
                List{
                    ForEach(lessons){lesson in
                        NavigationLink(value: lesson){
                            Text("\(lesson.LessonTime) \(lesson.LessonName) \(lesson.place)")
                        }
                    }
                    .onDelete(perform: deleteLessons)
                }
                .listStyle(.plain)
                .navigationDestination(for: Lesson.self, destination: EditLessonView.init)
            }
        }
    }
        
}

#Preview {
    ContentView().modelContainer(for: Lesson.self)
}*/
