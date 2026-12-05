# Local configuration

The Xcode project expects `Kombicar/GoogleService-Info.plist`. Obtain configuration for a separate Firebase iOS app matching your local bundle identifier, and place the file at that path. `docs/examples/GoogleService-Info.plist.example` contains intentionally invalid illustrative values and is not a working Firebase configuration.

Select your own development team and signing configuration in Xcode when running on a device. Existing project identifiers and entitlements describe the historical project; they do not provide signing credentials. Configure APNs/Firebase delivery separately if testing notifications. No private signing key or provisioning profile is supplied.

Per-user Xcode state, local machine files, and historical simulator screenshots are excluded from the publication history. App assets, storyboards, Swift sources, shared project configuration, and package-resolution data are retained.

## Runtime boundary

The app source still contains its historical website destination. Review that destination and point an isolated test setup at an environment you control before running the app. This cleanup did not contact the website or providers, issue tokens, send notifications, or revoke credentials.

Firebase client configuration identifies a client application; it is different from a server service-account private key. The real project configuration and API-key values were removed from the publication copy and its reachable history, irrespective of whether the provider permits such client values to be distributed.

Navigation and notification logic are preserved. This is a source/history sanitization, not a toolchain upgrade, a runtime security audit, or a verified device build. The later modernization should independently define device-token transport, logging, permissions, and WebView policies.
