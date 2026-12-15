import Foundation

enum RideError: Error, LocalizedError {
    case rideNotFound
    case rideFull
    case codeGenerationFailed

    var errorDescription: String? {
        switch self {
        case .rideNotFound:
            return "No ride was found with this code."
        case .rideFull:
            return "This ride already has 6 riders."
        case .codeGenerationFailed:
            return "A unique ride code could not be generated. Please try again."
        }
    }
}
