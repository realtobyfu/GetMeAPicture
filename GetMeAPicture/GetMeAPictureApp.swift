import SwiftUI
import AppIntents
import ImageLoader

@main
struct GetMeAPictureApp: App {
    
    // create an object
    private let loader: Loader
    var body: some Scene {
        WindowGroup {
            ContentView(loader: loader)
        }
    }
    
    init() {
        // keep a binding (bound variable) to it in the app
        // keep the object and pass it to dependency manager
        let loader = Loader() // reference + 1 to keep it alive,
        // so it exists beyond the life of the init closure
        self.loader = loader // keeps a reference + binding to the loader
        // reference count
        
        AppDependencyManager.shared.add(dependency: loader)
        
    }
}
