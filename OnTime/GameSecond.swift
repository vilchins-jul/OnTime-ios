import SwiftUI

struct GameSecond: View {
    @State private var x: CGFloat = .random(in: 50...450)
    @State private var y: CGFloat = .random(in: 50...250)
    @State private var red = false

    var body: some View {
        VStack {
            Spacer()

            Circle()
                .fill(red ? .red : .blue)
                .frame(width: 30, height: 30)
                .offset(x: x, y: y)

            Spacer()

            Button("Animate") {
                x = .random(in: 0...200)
                y = .random(in: 50...250)
                withAnimation(.easeInOut(duration: 1)) {
                    red.toggle()
                }
            }
            .foregroundColor(.white)
            .padding()
            .background(Color.blue)
            .cornerRadius(10)
        }
        .frame(width: 500, height: 300)
    }
}
