import SwiftUI

struct ContentView: View {
    @StateObject private var player = PlayerController.shared
    @StateObject private var driving = DrivingMonitor.shared
    @State private var query = ""
    @State private var results: [VideoItem] = []
    @State private var error: String?
    private let yt = YouTubeService()

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                if let item = player.current {
                    if driving.isParked {
                        YouTubePlayerView(videoID: item.id).aspectRatio(16/9, contentMode: .fit)
                    } else {
                        Label("Video bloccato: l'auto è in movimento", systemImage: "exclamationmark.triangle")
                            .frame(maxWidth: .infinity).padding().background(.yellow.opacity(0.3))
                    }
                }
                List {
                    Section("Servizi") {
                        Button("Apri Netflix") { StreamingLauncher.openNetflix() }
                    }
                    Section("YouTube") {
                        ForEach(results) { v in
                            Button { player.queue = Array(results.drop(while: { $0.id != v.id }).dropFirst()); player.play(v) } label: {
                                VStack(alignment: .leading) { Text(v.title); Text(v.channel).font(.caption).foregroundStyle(.secondary) }
                            }
                        }
                    }
                    if let error { Text(error).foregroundStyle(.red) }
                }
            }
            .navigationTitle("CarVideo")
            .searchable(text: $query)
            .onSubmit(of: .search) {
                Task {
                    do { results = try await yt.search(query); error = nil }
                    catch { self.error = error.localizedDescription }
                }
            }
        }
    }
}
