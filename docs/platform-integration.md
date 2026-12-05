# iOS platform integration and configuration surfaces

## Declared capabilities

`Info.plist` contains usage-description keys for camera, location, and media-related access, together with background-mode and URL-type declarations. `Kombicar.entitlements` declares the APNs environment. A usage-description string is a platform declaration; by itself it is not proof that a native camera, geolocation, or media workflow has been implemented and tested.

The main controller hosts WKWebView. Unlike the Android source, the reviewed main iOS controller does not implement a custom camera/image chooser or a native connection-retry screen. Those Android behaviors should not be copied into the iOS feature description.

## Notification authorization

Startup requests alert, badge, and sound authorization through `UNUserNotificationCenter`, then registers for remote notifications. The app also supplies a foreground-presentation callback. Authorization granted, registration obtained, and notification delivered are distinct outcomes.

## Local state and data

`UserDefaults` stores the token and URL context used by the native wrapper. WKWebView has a separate browser-storage context. No native Core Data/SQLite journey model, offline reservation queue, or separate native chat database is established in the reviewed source.

## Project setup

The source uses bundle identifier `com.kombicar.kombicar`. Xcode project version values belong to this historical client and should not be treated as equivalent to the Android version numbering. Firebase configuration must match the locally selected bundle identifier.

The Google service plist is intentionally untracked in the sanitized copy. Use the [configuration guide](configuration.md), select a valid development team, and configure APNs/Firebase privately when preparing a device run. Existing project/team metadata does not grant signing capability.

## Source anchors

[Info.plist](../Kombicar/Info.plist) · [Entitlements](../Kombicar/Kombicar.entitlements) · [Project settings](../Kombicar.xcodeproj/project.pbxproj) · [Application delegate](../Kombicar/AppDelegate.swift)

## Evidence and scope

This guide describes the historical source through static inspection. It is not a claim that a device build, provider delivery, permission dialog, or store submission has been tested. The publication changes documentation and configuration examples, not application logic. Runtime behavior depends on the platform version, provider configuration, and web deployment.
