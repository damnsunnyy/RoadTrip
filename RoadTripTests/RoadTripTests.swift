import Testing
import CoreLocation
@testable import RoadTrip

struct RoadTripTests {
    @Test func inviteCodeNormalizationRemovesUnsupportedCharacters() {
        #expect(RideCode.normalize(" ab-23 c4 ") == "AB23C4")
        #expect(RideCode.normalize("io01") == "")
    }

    @Test func inviteCodeValidationRequiresSixAllowedCharacters() {
        #expect(RideCode.isValid("AB2C3D"))
        #expect(!RideCode.isValid("AB0C3D"))
        #expect(!RideCode.isValid("AB2C3"))
        #expect(!RideCode.isValid("AB2C3DE"))
    }

    @Test func generatedInviteCodesAlwaysMeetTheContract() {
        for _ in 0..<1_000 {
            let code = RideCode.generate()
            #expect(code.count == RideCode.length)
            #expect(RideCode.isValid(code))
        }
    }

    @Test func groupCapacityIsSixRiders() {
        #expect(RideCode.maxRiders == 6)
    }
}


struct LocationQualityTests {
    @Test func acceptsFreshAccurateLocation() {
        let now = Date()
        let location = CLLocation(
            coordinate: CLLocationCoordinate2D(latitude: 18.5204, longitude: 73.8567),
            altitude: 0,
            horizontalAccuracy: 12,
            verticalAccuracy: 20,
            timestamp: now
        )
        #expect(LocationQuality.isUsable(location, now: now))
    }

    @Test func rejectsStaleAndInaccurateLocationFixes() {
        let now = Date()
        let stale = CLLocation(
            coordinate: CLLocationCoordinate2D(latitude: 18.5204, longitude: 73.8567),
            altitude: 0,
            horizontalAccuracy: 10,
            verticalAccuracy: 20,
            timestamp: now.addingTimeInterval(-30)
        )
        let inaccurate = CLLocation(
            coordinate: CLLocationCoordinate2D(latitude: 18.5204, longitude: 73.8567),
            altitude: 0,
            horizontalAccuracy: 250,
            verticalAccuracy: 20,
            timestamp: now
        )
        #expect(!LocationQuality.isUsable(stale, now: now))
        #expect(!LocationQuality.isUsable(inaccurate, now: now))
    }

    @Test func rejectsInvalidHorizontalAccuracy() {
        let location = CLLocation(
            coordinate: CLLocationCoordinate2D(latitude: 18.5204, longitude: 73.8567),
            altitude: 0,
            horizontalAccuracy: -1,
            verticalAccuracy: 20,
            timestamp: Date()
        )
        #expect(!LocationQuality.isUsable(location))
    }
}
