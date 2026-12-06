import CoreLocation
import Combine

/// Consente il video solo con veicolo fermo (velocità < ~1 m/s per almeno 3 s).
/// È una protezione di sicurezza: NON va aggirata.
final class DrivingMonitor: NSObject, ObservableObject, CLLocationManagerDelegate {
    static let shared = DrivingMonitor()
    @Published private(set) var isParked = false

    private let manager = CLLocationManager()
    private var stoppedSince: Date?

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.requestWhenInUseAuthorization()
        manager.startUpdatingLocation()
    }

    func locationManager(_ m: CLLocationManager, didUpdateLocations locs: [CLLocation]) {
        guard let loc = locs.last else { return }
        // speed < 0 = sconosciuta: trattiamo come "in movimento" (fail-safe)
        if loc.speed >= 0 && loc.speed < 1 {
            stoppedSince = stoppedSince ?? Date()
            isParked = Date().timeIntervalSince(stoppedSince!) >= 3
        } else {
            stoppedSince = nil
            isParked = false
        }
    }

    func locationManager(_ m: CLLocationManager, didFailWithError error: Error) {
        isParked = false
    }
}
