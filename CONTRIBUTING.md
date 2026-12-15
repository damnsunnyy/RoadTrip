# Contributing to RoadTrip

RoadTrip is an iOS prototype for small motorcycle groups. Keep changes focused on rider coordination, location consent, and reliable ride membership.

## Local validation

- Open `RoadTrip.xcodeproj` in Xcode and resolve Swift Package dependencies.
- Build the `RoadTrip` scheme for an iOS Simulator.
- Run the `RoadTripTests` target.
- Run the dependency-free ride-code check:

```bash
swiftc RoadTrip/RideCode.swift scripts/ride-code-check.swift -o /tmp/ride-code-check
/tmp/ride-code-check
```

## Safety and privacy

- Location sharing must remain visible and user-controlled.
- Stop location updates when a rider leaves a ride or the ride screen closes.
- Do not commit Firebase credentials or real rider location data.
- Enforce membership and rider limits in Firestore transactions and security rules, not only in the UI.
- Keep the six-rider maximum consistent across the app and backend rules.

## Pull requests

Describe the behaviour change, Firebase assumptions, simulator/device verification, and any migration or security-rule changes.
