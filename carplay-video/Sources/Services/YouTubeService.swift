import Foundation

struct VideoItem: Identifiable, Hashable {
    let id: String          // videoId YouTube
    let title: String
    let channel: String
    let thumbnail: URL?
}

/// Ricerca tramite YouTube Data API v3 (ufficiale).
/// La riproduzione avviene con l'IFrame Player ufficiale (vedi YouTubePlayerView):
/// non si estraggono stream, in linea con i ToS di YouTube.
struct YouTubeService {
    static var apiKey: String {
        Bundle.main.object(forInfoDictionaryKey: "YOUTUBE_API_KEY") as? String ?? ""
    }

    func search(_ query: String) async throws -> [VideoItem] {
        var c = URLComponents(string: "https://www.googleapis.com/youtube/v3/search")!
        c.queryItems = [
            .init(name: "part", value: "snippet"), .init(name: "type", value: "video"),
            .init(name: "maxResults", value: "15"), .init(name: "q", value: query),
            .init(name: "key", value: Self.apiKey),
        ]
        let (data, _) = try await URLSession.shared.data(from: c.url!)
        struct R: Decodable {
            struct I: Decodable {
                struct Id: Decodable { let videoId: String? }
                struct S: Decodable {
                    struct T: Decodable { let url: String }
                    struct Th: Decodable { let medium: T? }
                    let title, channelTitle: String; let thumbnails: Th
                }
                let id: Id; let snippet: S
            }
            let items: [I]
        }
        return try JSONDecoder().decode(R.self, from: data).items.compactMap {
            guard let vid = $0.id.videoId else { return nil }
            return VideoItem(id: vid, title: $0.snippet.title, channel: $0.snippet.channelTitle,
                             thumbnail: URL(string: $0.snippet.thumbnails.medium?.url ?? ""))
        }
    }
}
