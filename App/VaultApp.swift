import SwiftUI

@main
struct VaultApp: App {
    @StateObject var security = SecurityService()
    
    var body: some Scene {
        WindowGroup {
            if security.isAuthenticated {
                GalleryView()
            } else {
                LockScreenView(security: security) {
                    // In a real implementation, this callback would trigger navigation
                }
            }
        }
    }
}
