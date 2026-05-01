import SwiftUI
import PhotosUI

struct GalleryView: View {
    @State private var files: [String] = []
    @State private var selectedItem: PhotosPickerItem? = nil
    
    var body: some View {
        NavigationView {
            VStack {
                if files.isEmpty {
                    Text("Coffre vide")
                        .font(.title2)
                        .foregroundColor(.gray)
                        .padding(.top, 50)
                } else {
                    ScrollView {
                        LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))], spacing: 10) {
                            ForEach(files, id: \.self) { filename in
                                VaultImage(filename: filename)
                                    .frame(width: 100, height: 100)
                                    .cornerRadius(10)
                            }
                        }
                        .padding()
                    }
                }
                
                PhotosPicker(selection: $selectedItem, matching: .images) {
                    Label("Ajouter une photo", systemImage: "plus.circle.fill")
                        .font(.headline)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(20)
                }
                .padding(.bottom, 30)
                .onChange(of: selectedItem) { item in
                    Task {
                        if let data = try? await item?.loadTransferable(type: Data.self) {
                            let filename = "vault_\(UUID().uuidString).dat"
                            VaultStorage.shared.saveFile(data: data, filename: filename)
                            files = VaultStorage.shared.listFiles()
                        }
                    }
                }
            }
            .navigationTitle("Mon Coffre")
        }
    }
}

struct VaultImage: View {
    let filename: String
    var body: some View {
        if let data = VaultStorage.shared.loadFile(filename: filename),
           let uiImage = UIImage(data: data) {
            Image(uiImage: uiImage)
                .resizable()
                .scaledToFill()
        } else {
            Color.gray
        }
    }
}
