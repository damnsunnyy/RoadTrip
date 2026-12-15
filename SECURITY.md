# Security policy

## Reporting

Report security issues privately to **shubham.meghani.work@gmail.com**. Include the affected component, reproduction steps, impact, and a mitigation if known. Do not publish Firebase configuration, database contents, or rider location data.

## Firebase configuration

Keep `GoogleService-Info.plist` private to the local Xcode project. Never commit service credentials, production Firestore exports, access tokens, or user data.

## Location privacy

Location must be shared only during an active ride and only with authorized ride members. Stop updates when the user leaves or the ride screen disappears. Configure Firestore rules to enforce access by authenticated ride membership; client-side checks are not a security boundary.
