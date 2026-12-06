import SwiftUI
import WebKit

/// Player ufficiale YouTube IFrame in un WKWebView.
struct YouTubePlayerView: UIViewRepresentable {
    let videoID: String

    func makeUIView(context: Context) -> WKWebView {
        let cfg = WKWebViewConfiguration()
        cfg.allowsInlineMediaPlayback = true
        cfg.mediaTypesRequiringUserActionForPlayback = []
        let web = WKWebView(frame: .zero, configuration: cfg)
        web.scrollView.isScrollEnabled = false
        PlayerController.shared.command = { [weak web] js in
            web?.evaluateJavaScript("player && player.\(js)")
        }
        return web
    }

    func updateUIView(_ web: WKWebView, context: Context) {
        let html = """
        <html><body style="margin:0;background:#000">
        <div id="p"></div>
        <script src="https://www.youtube.com/iframe_api"></script>
        <script>
        var player;
        function onYouTubeIframeAPIReady(){
          player = new YT.Player('p',{width:'100%',height:'100%',videoId:'\(videoID)',
            playerVars:{playsinline:1,autoplay:1}});
        }
        </script></body></html>
        """
        web.loadHTMLString(html, baseURL: URL(string: "https://www.youtube.com"))
    }
}
