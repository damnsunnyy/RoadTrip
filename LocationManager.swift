import Foundation
import CoreLocation
import Combine

final class LocationManager: NSObject, ObservableObject {
    private let manager = CLLocationManager()

    @Published var location: CLLocation?
    @Published var authorizationStatus: CLAuthorizationStatus
    @Published var errorMessage: String?
    @Published private(set) var isUpdating = false

    override init() {
        authorizationStatus = manager.authorizationStatus
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.distanceFilter = 5
    }

    func requestPermission() {
        guard manager.authorizationStatus == .notDetermined else { return }
        manager.requestWhenInUseAuthorization()
    }

    func startUpdatingLocation() {
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            errorMessage = nil
            manager.startUpdatingLocation()
            isUpdating = true
        case .notDetermined:
            requestPermission()
        case .denied, .restricted:
            errorMessage = "Location access is disabled. Allow location access in Settings to share ride updates."
            isUpdating = false
        @unknown default:
            errorMessage = "Location authorization status is unavailable."
            isUpdating = false
        }
    }

    func stopUpdatingLocation() {
        manager.stopUpdatingLocation()
        isUpdating = false
    }
}

extension LocationManager: CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        DispatchQueue.main.async {
            self.authorizationStatus = manager.authorizationStatus
            switch manager.authorizationStatus {
            case .authorizedWhenInUse, .authorizedAlways:
                self.startUpdatingLocation()
            case .denied, .restricted:
                self.errorMessage = "Location access is disabled. Allow location access in Settings to share ride updates."
                self.isUpdating = false
            case .notDetermined:
                break
            @unknown default:
                self.errorMessage = "Location authorization status is unavailable."
                self.isUpdating = false
            }
        }
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let latestLocation = locations.last else { return }
        DispatchQueue.main.async {
            guard LocationQuality.isUsable(latestLocation) else {
                self.errorMessage = "The latest GPS fix is stale or too imprecise. Waiting for a better location."
                return
            }
            self.location = latestLocation
            self.errorMessage = nil
        }
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        DispatchQueue.main.async {
            self.errorMessage = error.localizedDescription
        }
    }
}
