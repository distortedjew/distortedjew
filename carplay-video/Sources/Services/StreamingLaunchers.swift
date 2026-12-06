import UIKit

/// Netflix & co. usano DRM (FairPlay) e non offrono API/SDK per incorporare la
/// riproduzione in altre app: l'unica integrazione lecita è aprire l'app ufficiale.
enum StreamingLauncher {
    static func openNetflix() {
        let app = URL(string: "nflx://www.netflix.com/browse")!
        let web = URL(string: "https://www.netflix.com")!
        UIApplication.shared.open(UIApplication.shared.canOpenURL(app) ? app : web)
    }
}
