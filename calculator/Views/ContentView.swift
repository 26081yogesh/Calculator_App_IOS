
import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack{
            LinearGradient(
                colors: [
                    Color.purple,
                    Color.blue,
                    Color.pink
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            KeyView()
        }
        .ignoresSafeArea()
    }
}

#Preview {
    ContentView()
}
