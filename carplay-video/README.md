# CarVideo

App iOS (SwiftUI) che porta contenuti video dal telefono a CarPlay, con blocco di sicurezza in marcia.

## Cosa fa
- Cerca su YouTube (Data API v3) e riproduce con l'IFrame Player ufficiale **solo ad auto ferma** (`DrivingMonitor`).
- CarPlay: lista coda + Now Playing con play/pausa/avanti (`CarPlaySceneDelegate`).
- Netflix: apre l'app ufficiale (deep link `nflx://`).

## Limiti (non aggirabili)
- **Netflix**: DRM FairPlay, nessuna API/SDK per incorporarlo né per estrarre lo stream.
- **Video su schermo auto**: CarPlay non espone una superficie video alle app terze con l'entitlement `carplay-audio`.
  Serve un entitlement/programma Apple dedicato (richiesta su developer.apple.com/contact/carplay).
  Finché non lo ottieni, l'immagine resta sul telefono.
- Non compilato né testato: sviluppato su Linux, serve macOS + Xcode.

## Avvio
1. `brew install xcodegen && cd carplay-video && xcodegen`
2. In `project.yml` imposta `YOUTUBE_API_KEY`; imposta il tuo Team di firma in Xcode.
3. Simulatore: *I/O > External Displays > CarPlay* (richiede l'entitlement anche in debug sul simulatore: abilitalo nel profilo).
