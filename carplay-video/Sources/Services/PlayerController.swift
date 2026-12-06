import Foundation
import MediaPlayer
import Combine

/// Stato di riproduzione condiviso fra telefono e CarPlay.
final class PlayerController: ObservableObject {
    static let shared = PlayerController()
    @Published var current: VideoItem?
    @Published var queue: [VideoItem] = []
    @Published var isPlaying = false
    /// Il WebView iscritto esegue i comandi JS (playVideo/pauseVideo).
    var command: ((String) -> Void)?

    private init() {
        let rc = MPRemoteCommandCenter.shared()
        rc.playCommand.addTarget { [weak self] _ in self?.set(true); return .success }
        rc.pauseCommand.addTarget { [weak self] _ in self?.set(false); return .success }
        rc.nextTrackCommand.addTarget { [weak self] _ in self?.next(); return .success }
    }

    func play(_ item: VideoItem) {
        current = item; isPlaying = true
        MPNowPlayingInfoCenter.default().nowPlayingInfo = [
            MPMediaItemPropertyTitle: item.title, MPMediaItemPropertyArtist: item.channel]
    }
    func set(_ playing: Bool) { isPlaying = playing; command?(playing ? "playVideo()" : "pauseVideo()") }
    func next() { if !queue.isEmpty { play(queue.removeFirst()) } }
}
