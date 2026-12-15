import Foundation

enum RideCode {
    static let length = 6
    static let maxRiders = 6
    static let maxGenerationAttempts = 12
    static let alphabet = Array("ABCDEFGHJKLMNPQRSTUVWXYZ23456789")

    static func normalize(_ value: String) -> String {
        String(
            value
                .uppercased()
                .filter { alphabet.contains($0) }
                .prefix(length)
        )
    }

    static func isValid(_ value: String) -> Bool {
        value.count == length && value.allSatisfy { alphabet.contains($0) }
    }

    static func generate<R: RandomNumberGenerator>(
        using generator: inout R
    ) -> String {
        String((0..<length).map { _ in
            alphabet.randomElement(using: &generator)!
        })
    }

    static func generate() -> String {
        var generator = SystemRandomNumberGenerator()
        return generate(using: &generator)
    }
}
