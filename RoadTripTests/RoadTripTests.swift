import Testing
@testable import RoadTrip

struct RoadTripTests {
    @Test func inviteCodeNormalizationRemovesUnsupportedCharacters() {
        #expect(RideCode.normalize(" ab-12 c3 ") == "AB12C3")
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
