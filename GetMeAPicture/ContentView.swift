import SwiftUI
import ImageLoader

struct ContentView: View {
  let loader: Loader

  var body: some View {
    VStack {
      Image(uiImage: loader.image)
        .resizable()
        .frame(width: 200, height: 300)
        .background {
          Color.gray
        }
      Button("Reload") {
        Task {
          do {
            try await loader.load()
          } catch {
            print("error: \(error)")
          }
        }
      }
    }
    .padding()
  }
}

#Preview {
  ContentView(loader: Loader())
}
