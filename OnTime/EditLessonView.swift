

/*import SwiftUI
import SwiftData


struct EditLessonView: View {
    
    @Bindable var selectedLesson: Lesson
    var body: some View {

            VStack(alignment: .leading){
                HStack{
                    Spacer()
                    Text("Измените занятие")
                        .foregroundColor(.blue)
                        .padding(.bottom,80)
                    Spacer()
                }
                
                Text("Время:")
                    .foregroundColor(/*@START_MENU_TOKEN@*/.blue/*@END_MENU_TOKEN@*/)
                TextField("Время:",text: $selectedLesson.LessonTime)
                Text("Название занятия:")
                    .foregroundColor(/*@START_MENU_TOKEN@*/.blue/*@END_MENU_TOKEN@*/)
                TextField("Название занятия:",text: $selectedLesson.LessonName)
                Text("Место")
                    .foregroundColor(/*@START_MENU_TOKEN@*/.blue/*@END_MENU_TOKEN@*/)
                TextField("Место",text: $selectedLesson.place)
                Spacer()
            }
            .padding(20)
        }
}



#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: Lesson.self, configurations: config)
   
    let selectedLesson = Lesson(LessonTime: "9:30-10:00", LessonName: "h", place: "u")
    return EditLessonView(selectedLesson:selectedLesson)
        .modelContainer(container)
}*/

