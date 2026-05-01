import SwiftUI

@main
struct VaultApp: App {
    @StateObject var security = SecurityService()
    
    var body: some Scene {
        WindowGroup {
            if security.isAuthenticated {
                GalleryView()
            } else {
                LockScreenView(security: security)
            }
        }
    }
}
