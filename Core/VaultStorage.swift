import Foundation
import UIKit

class VaultStorage: ObservableObject {
    static let shared = VaultStorage()
    private let folderName = "SecureVault"
    
    var vaultURL: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!.appendingPathComponent(folderName)
    }
    
    init() {
        setupVault()
    }
    
    private func setupVault() {
        if !FileManager.default.fileExists(atPath: vaultURL.path) {
            try? FileManager.default.createDirectory(at: vaultURL, withIntermediateDirectories: true)
        }
        var resourceValues = URLResourceValues()
        resourceValues.isExcludedFromBackup = true
        var mutableURL = vaultURL
        try? mutableURL.setResourceValues(resourceValues)
    }
    
    func saveFile(data: Data, filename: String) {
        do {
            try CryptoEngine.encrypt(data).write(to: vaultURL.appendingPathComponent(filename))
        } catch {
            print("Encryption error: \(error)")
        }
    }
    
    func loadFile(filename: String) -> Data? {
        do {
            let encryptedData = try Data(contentsOf: vaultURL.appendingPathComponent(filename))
            return try CryptoEngine.decrypt(encryptedData)
        } catch {
            print("Decryption error: \(error)")
            return nil
        }
    }
    
    func listFiles() -> [String] {
        (try? FileManager.default.contentsOfDirectory(atPath: vaultURL.path)) ?? []
    }
}
