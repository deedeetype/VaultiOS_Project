import SwiftUI

struct LockScreenView: View {
    @ObservedObject var security: SecurityService
    var onUnlock: () -> Void
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "lock.shield.fill")
                .font(.system(size: 80))
                .foregroundColor(.blue)
            
            Text("Coffre-Fort Sécurisé")
                .font(.title)
                .fontWeight(.bold)
            
            Button(action: {
                security.authenticateWithBiometrics { success in
                    if success { onUnlock() }
                }
            }) {
                Text("Déverrouiller avec FaceID")
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
    }
}
