import SwiftUI
import FirebaseCore

@main
struct CometCompassApp: App {

    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            RootView() 
        }
    }
}
