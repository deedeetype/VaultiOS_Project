import SwiftUI

struct LockScreenView: View {
    @ObservedObject var security: SecurityService
    
    var body: some View {
        VStack(spacing: 30) {
            Image(systemName: "lock.shield.fill")
                .font(.system(size: 100))
                .foregroundColor(.blue)
            
            Text("Coffre-Fort Sécurisé")
                .font(.title).fontWeight(.bold)
            
            Button(action: {
                security.authenticateWithBiometrics { _ in }
            }) {
                Text("Déverrouiller avec FaceID")
                    .padding()
                    .frame(maxWidth: 200)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(15)
            }
        }
    }
}
