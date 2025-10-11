import SwiftUI

struct HomeScreen: View {
    var body: some View {
        ZStack {
            Color(.systemBackground)
            VStack {
                Text("Hello, World!")
                    .font(.largeTitle)
                    .foregroundStyle(Color(.accent))
                    .padding()
            }
        }
    }
}


#Preview {
    HomeScreen()
}
