import SwiftUI

struct GameFirst: View {
    @State var animated = false
    
    var body: some View {
        
        ZStack {
            Image(systemName: "square.fill")
                .foregroundColor(animated ? .blue : .red)
                .offset(x: animated ? 150 : -150)
                .animation(.easeInOut(duration: 0.9).repeatForever(), value: animated) // The scope of the animation modifier is the current view hierarchy and its subviews
                .onAppear(perform: {
                    animated.toggle()
                })
            
            Image(systemName: "square.fill")
                .foregroundColor(animated ? .blue : .red)
                .offset(y: animated ? 150 : -150)
                .animation(.easeInOut(duration: 0.9).repeatForever(), value: animated)
                
            
            Image(systemName: "square.fill")
                .foregroundColor(animated ? .blue : .red)
                .offset(x: animated ? 150 : -150)
                .offset(y: animated ? 150 : -150)
                .animation(.easeInOut(duration: 0.9).repeatForever(), value: animated)
               
            
            Image(systemName: "square.fill")
                .foregroundColor(animated ? .blue : .red)
                .offset(x: animated ? 150 : -150)
                .offset(y: animated ? -150 : 150)
                .animation(.easeInOut(duration: 0.9).repeatForever(), value: animated)
               
            
            
            
            //=====================================
            
            
            Image(systemName: "square.fill")
                .foregroundColor(animated ? .blue : .red)
                .offset(x: animated ? -150 : 150)
                .animation(.easeInOut(duration: 0.9).repeatForever(), value: animated)
                
            // The scope of the animation modifier is the current view hierarchy and its subviews
                
            
            Image(systemName: "square.fill")
                .foregroundColor(animated ? .blue : .red)
                .offset(y: animated ? -150 : 150)
                .animation(.easeInOut(duration: 0.9).repeatForever(), value: animated)
               
            
            Image(systemName: "square.fill")
                .foregroundColor(animated ? .blue : .red)
                .offset(x: animated ? -150 : 150)
                .offset(y: animated ? -150 : 150)
                .animation(.easeInOut(duration: 0.9).repeatForever(), value: animated)
                
            
            Image(systemName: "square.fill")
                .foregroundColor(animated ? .blue : .red)
                .offset(x: animated ? -150 : 150)
                .offset(y: animated ? 150 : -150)
                .animation(.easeInOut(duration: 0.9).repeatForever(), value: animated)
            
            
            
            
            
            
            
//            Image(systemName: "square.fill")
//                .foregroundColor(animated ? .blue : .red)
//                .offset(x: animated ? 50 : -50)
//                .animation(.easeInOut(duration: 0.5).repeatForever(), value: animated) // The scope of the animation modifier is the current view hierarchy and its subviews
//                
//            
//            Image(systemName: "square.fill")
//                .foregroundColor(animated ? .blue : .red)
//                .offset(y: animated ? 50 : -50)
//                .animation(.easeInOut(duration: 0.5).repeatForever(), value: animated)
//                
//            
//            Image(systemName: "square.fill")
//                .foregroundColor(animated ? .blue : .red)
//                .offset(x: animated ? 50 : -50)
//                .offset(y: animated ? 50 : -50)
//                .animation(.easeInOut(duration: 0.5).repeatForever(), value: animated)
//               
//            
//            Image(systemName: "square.fill")
//                .foregroundColor(animated ? .blue : .red)
//                .offset(x: animated ? 50 : -50)
//                .offset(y: animated ? -50 : 50)
//                .animation(.easeInOut(duration: 0.5).repeatForever(), value: animated)
//               
            
            
            
            //=====================================
            
            
//            Image(systemName: "square.fill")
//                .foregroundColor(animated ? .blue : .red)
//                .offset(x: animated ? -50 : 50)
//                .animation(.easeInOut(duration: 0.5).repeatForever(), value: animated)
                
            // The scope of the animation modifier is the current view hierarchy and its subviews
//                
//            
//            Image(systemName: "square.fill")
//                .foregroundColor(animated ? .blue : .red)
//                .offset(y: animated ? -50 : 50)
//                .animation(.easeInOut(duration: 0.5).repeatForever(), value: animated)
//               
//            
//            Image(systemName: "square.fill")
//                .foregroundColor(animated ? .blue : .red)
//                .offset(x: animated ? -50 : 50)
//                .offset(y: animated ? -50 : 50)
//                .animation(.easeInOut(duration: 0.5).repeatForever(), value: animated)
//                
//            
//            Image(systemName: "square.fill")
//                .foregroundColor(animated ? .blue : .red)
//                .offset(x: animated ? -50 : 50)
//                .offset(y: animated ? 50 : -50)
//                .animation(.easeInOut(duration: 0.5).repeatForever(), value: animated)
               
        }
            
        }
    
}

#Preview {
    GamesView()
}
