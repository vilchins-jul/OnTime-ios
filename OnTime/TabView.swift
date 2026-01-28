import SwiftUI

struct ScheduleView: View {
    @StateObject private var viewModel = ScheduleViewModel()
    @State private var newLessonName = ""
    @State private var newLessonTime = ""
    
    var body: some View {
        NavigationView {
            VStack {
                List {
                    ForEach(viewModel.lessons) { lesson in
                        VStack(alignment: .leading) {
                            Text(lesson.name)
                                .font(.headline)
                            Text(lesson.time)
                                .font(.subheadline)
                        }
                    }
                    .onDelete(perform: viewModel.removeLesson)
                }
                
                HStack {
                    TextField("Название урока", text: $newLessonName)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding()
                    
                    TextField("Время урока", text: $newLessonTime)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding()
                    
                    Button(action: {
                        if !newLessonName.isEmpty && !newLessonTime.isEmpty {
                            viewModel.addLesson(name: newLessonName, time: newLessonTime)
                            newLessonName = ""
                            newLessonTime = ""
                        }
                    }) {
                        Text("Добавить")
                    }
                    .padding()
                }
            }
            .navigationTitle("Расписание уроков")
        }
    }
}

struct SettingsView: View {
    var body: some View {
        Text("Настройки")
            .font(.largeTitle)
            .padding()
    }
}
