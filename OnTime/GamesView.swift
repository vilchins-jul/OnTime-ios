import SwiftUI

struct GamesView: View {
    @State private var showGameFirstView = false
    @State private var showGameSecondView = false
    @State private var showGameThirdView = false
    
    var body: some View {
        NavigationView {
            VStack {
                Text("Relax")
                    .font(.title)
                    .bold()
                    .padding()
                
                Spacer()
                
                NavigationLink(
                    destination: GameFirst(),
                    isActive: $showGameFirstView
                ) {
                    Text("Первая игра")
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(10)
                }
                
                NavigationLink(
                    destination: GameSecond(),
                    isActive: $showGameSecondView
                ) {
                    Text("Вторая игра")
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(10)
                }
                
                NavigationLink(
                    destination: GameThird(),
                    isActive: $showGameThirdView
                ) {
                    Text("Третья игра")
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(10)
                }
                
                Spacer()
            }
            .padding()
        }
    }
}

struct GamesView_Previews: PreviewProvider {
    static var previews: some View {
        GamesView()
    }
}
