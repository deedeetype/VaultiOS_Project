import Foundation
import CryptoKit

class CryptoEngine {
    private static let keyData = "thisisaverysecretkeyforvaultdemo123".data(using: .utf8)! 
    private static let symmetricKey = SymmetricKey(data: keyData)
    
    static func encrypt(_ data: Data) throws -> Data {
        let sealedBox = try AES.GCM.seal(data, using: symmetricKey)
        return sealedBox.combined!
    }
    
    static func decrypt(_ ciphertext: Data) throws -> Data {
        let sealedBox = try AES.GCM.SealedBox(combined: ciphertext)
        return try AES.GCM.open(sealedBox, using: symmetricKey)
    }
}
