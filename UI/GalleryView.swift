import SwiftUI

struct GalleryView: View {
    @State private var files: [String] = []
    
    var body: some View {
        NavigationView {
            ScrollView {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))], spacing: 10) {
                    ForEach(files, id: \.self) { file in
                        Rectangle()
                            .fill(Color.gray)
                            .frame(width: 100, height: 100)
                            .overlay(Text(file).font(.caption2).foregroundColor(.white))
                    }
                }
                .padding()
            }
            .navigationTitle("Mes Médias")
            .onAppear {
                self.files = VaultStorage.shared.listFiles()
            }
        }
    }
}
