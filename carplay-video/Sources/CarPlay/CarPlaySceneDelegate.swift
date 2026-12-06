import CarPlay

/// Schermata CarPlay: lista dei risultati/coda + Now Playing con controlli.
/// Il video NON viene mai disegnato qui (CarPlay non espone una superficie video
/// alle app di terze parti con l'entitlement audio): sull'auto ci sono navigazione
/// e controlli; l'immagine resta sul telefono, solo con auto ferma.
final class CarPlaySceneDelegate: UIResponder, CPTemplateApplicationSceneDelegate {
    private var controller: CPInterfaceController?

    func templateApplicationScene(_ scene: CPTemplateApplicationScene,
                                  didConnect interfaceController: CPInterfaceController) {
        controller = interfaceController
        let items = PlayerController.shared.queue.map { v -> CPListItem in
            let i = CPListItem(text: v.title, detailText: v.channel)
            i.handler = { [weak self] _, done in
                PlayerController.shared.play(v)
                self?.controller?.pushTemplate(CPNowPlayingTemplate.shared, animated: true, completion: nil)
                done()
            }
            return i
        }
        let list = CPListTemplate(title: "In coda", sections: [CPListSection(items: items)])
        interfaceController.setRootTemplate(list, animated: true, completion: nil)
    }

    func templateApplicationScene(_ scene: CPTemplateApplicationScene,
                                  didDisconnect interfaceController: CPInterfaceController) {
        controller = nil
    }
}
