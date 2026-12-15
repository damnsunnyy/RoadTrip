import Foundation

@main
struct RideCodeCheck {
    static func main() {
        precondition(RideCode.normalize(" ab-12 c3 ") == "AB12C3")
        precondition(RideCode.normalize("io01") == "")
        precondition(RideCode.isValid("AB2C3D"))
        precondition(!RideCode.isValid("AB0C3D"))
        precondition(!RideCode.isValid("AB2C3"))
        precondition(!RideCode.isValid("AB2C3DE"))

        for _ in 0..<1_000 {
            let code = RideCode.generate()
            precondition(code.count == RideCode.length)
            precondition(RideCode.isValid(code))
        }

        print("RideCode checks passed (normalization, validation, 1,000 generated codes).")
    }
}
