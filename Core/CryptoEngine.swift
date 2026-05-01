import Foundation
import CryptoKit

class CryptoEngine {
    // In a real app, this key would be stored in the Keychain
    private static let symmetricKey = SymmetricKey(size: 256)
    
    static func encrypt(_ data: Data) throws -> Data {
        let sealedBox = try AES.GCM.seal(data, using: symmetricKey)
        return sealedBox.combined!
    }
    
    static func decrypt(_ ciphertext: Data) throws -> Data {
        let sealedBox = try AES.GCM.SealedBox(combined: ciphertext)
        return try AES.GCM.open(sealedBox, using: symmetricKey)
    }
}
