# iOS components and source map

```mermaid
flowchart TB
    OS[iOS application lifecycle] --> Delegate[AppDelegate]
    Story[Main storyboard] --> VC[ViewController]
    Delegate --> Firebase[Firebase configuration and Messaging delegate]
    Delegate --> Center[UNUserNotificationCenter delegate]
    Firebase --> Prefs[UserDefaults: token and URL]
    Firebase --> VC
    Center --> Events[NotificationCenter pushReceiver event]
    Events --> VC
    Delegate -->|Incoming URL query| VC
    VC --> Browser[WKWebView outlet]
    Prefs --> VC
```

| Component | Source responsibility |
| --- | --- |
| `AppDelegate` | Configures Firebase, requests notification authorization, registers remote notifications, handles incoming URL callbacks, and receives messaging callbacks. |
| `UNUserNotificationCenterDelegate` extension | Requests foreground presentation and forwards tapped-notification data through `NotificationCenter`. |
| `MessagingDelegate` extension | Receives FCM registration tokens, stores them in preferences, posts an event, and calls the root controller's explicit-token loading method. |
| `ViewController` | Main storyboard controller; restores URL/token context, observes notification navigation, and loads web content in its WKWebView outlet. |
| `UserDefaults` | Stores token and destination context used by the native wrapper. |
| `Main.storyboard` | Declares the initial `ViewController` and connects the web view. |
| `Info.plist` / entitlements | Bundle metadata, URL types, usage descriptions, background declarations, and push entitlement. |

## Auxiliary source is not an established product flow

`LinkViewController.swift` contains a Plaid sample-style controller with placeholder initialization values and retained attribution. It is listed in the Xcode sources, but the main storyboard launches `ViewController`, and no invocation from the reviewed main flow was established. Its presence is not evidence that Carpool has a completed native banking or payment integration. Its original attribution remains in the file.

## Source anchors

- [Application and delegate callbacks](../Kombicar/AppDelegate.swift)
- [Main web controller](../Kombicar/ViewController.swift)
- [Main storyboard](../Kombicar/Base.lproj/Main.storyboard)
- [Launch storyboard](../Kombicar/Base.lproj/LaunchScreen.storyboard)
- [Auxiliary controller](../Kombicar/LinkViewController.swift)
- [Xcode project](../Kombicar.xcodeproj/project.pbxproj)

## Evidence and scope

This guide describes the historical source through static inspection. It is not a claim that a device build, provider delivery, permission dialog, or store submission has been tested. The publication changes documentation and configuration examples, not application logic. Runtime behavior depends on the platform version, provider configuration, and web deployment.
