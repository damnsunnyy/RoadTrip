import CoreLocation
import Foundation

enum LocationQuality {
    static func isUsable(
        _ location: CLLocation,
        now: Date = Date(),
        maximumAge: TimeInterval = 15,
        maximumHorizontalAccuracy: CLLocationAccuracy = 100
    ) -> Bool {
        let age = abs(now.timeIntervalSince(location.timestamp))
        return location.horizontalAccuracy >= 0
            && location.horizontalAccuracy <= maximumHorizontalAccuracy
            && age <= maximumAge
    }
}
