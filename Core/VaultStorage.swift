import Foundation

class VaultStorage {
    static let shared = VaultStorage()
    private let folderName = "SecureVault"
    
    var vaultURL: URL {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        return docs.appendingPathComponent(folderName)
    }
    
    init() {
        setupVault()
    }
    
    private func setupVault() {
        if !FileManager.default.fileExists(atPath: vaultURL.path) {
            try? FileManager.default.createDirectory(at: vaultURL, withIntermediateDirectories: true)
        }
        
        // IMPORTANT: exclude from iCloud backup
        var resourceValues = URLResourceValues()
        resourceValues.isExcludedFromBackup = true
        var mutableURL = vaultURL
        try? mutableURL.setResourceValues(resourceValues)
    }
    
    func saveEncryptedFile(data: Data, filename: String) throws {
        let encryptedData = try CryptoEngine.encrypt(data)
        let fileURL = vaultURL.appendingPathComponent(filename)
        try encryptedData.write(to: fileURL)
    }
    
    func loadDecryptedFile(filename: String) throws -> Data {
        let fileURL = vaultURL.appendingPathComponent(filename)
        let encryptedData = try Data(contentsOf: fileURL)
        return try CryptoEngine.decrypt(encryptedData)
    }
    
    func listFiles() -> [String] {
        return (try? FileManager.default.contentsOfDirectory(atPath: vaultURL.path)) ?? []
    }
}
