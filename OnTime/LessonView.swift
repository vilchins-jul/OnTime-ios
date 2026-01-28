import SwiftUI

struct LessonView: View {
    @Binding var currLesson: Lesson
    var body: some View {
        HStack{
            VStack(alignment: .leading){
                Text(currLesson.LessonTime)
                    .font(.system(size: 24))
                    .foregroundColor(.black)
                    .bold()
                Text(currLesson.LessonName)
                    .font(.system(size: 24))
                    .foregroundColor(.black)
                Text(currLesson.place)
                    .font(.system(size: 24))
                    .foregroundColor(.black)
                
            }
        }
        .padding(5)
        .background(Color.white)
        .cornerRadius(5)
        .padding(2)
        .background(Color.blue)
        .cornerRadius(7)
        .padding([.leading,.trailing],5)
    }
}

#Preview {
    LessonView(currLesson: .constant(Lesson(weekday: Weekday(rawValue: "Понедельник") ?? .monday, LessonTime: "8:00-9:20", LessonName: "Физическая культура", place: "Спорткомплекс")))
}
