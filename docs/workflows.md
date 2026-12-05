# iOS startup, registration, and navigation workflows

## Startup and initial web load

```mermaid
sequenceDiagram
    participant OS as iOS
    participant A as AppDelegate
    participant F as Firebase Messaging
    participant V as ViewController
    participant P as UserDefaults
    participant W as WKWebView
    OS->>A: didFinishLaunching
    A->>F: Configure Firebase and messaging delegate
    A->>OS: Request notification authorization / registration
    OS->>V: Load initial storyboard controller
    V->>P: Read stored token and destination
    V->>V: Choose stored or default URL
    alt Stored token is present
        V->>W: Load URL with device=ios and registrationToken
    else Stored token is empty
        V->>V: Skip this load attempt
    end
    F-->>A: Registration token callback
    A->>P: Store token
    A->>V: Load default URL with supplied token
    V->>W: URLRequest with registration context
```

The diagram expresses the two code paths, not a guaranteed ordering of asynchronous callbacks. `ViewController` reads the stored token into an instance property during `viewDidLoad`; the delegate's other load call supplies a token argument. The timing of notification navigation versus token arrival must be tested separately.

The controller chooses a stored nonempty URL when available, otherwise the default destination, and resets the stored URL to the default before its initial load attempt. This is native destination context, not a native booking/session database.

## Notification presentation and tap

```mermaid
sequenceDiagram
    participant OS as iOS notification system
    participant A as Notification delegate
    participant C as NotificationCenter
    participant V as ViewController
    participant W as WKWebView
    OS->>A: willPresent notification
    A-->>OS: Request alert, badge and sound presentation
    OS->>A: Participant selects notification
    A->>C: Post pushReceiver with userInfo
    C->>V: Invoke pushReceiver observer
    V->>V: Read url from payload
    V->>W: Load URL using existing token context
```

The launch-options branch posts a separate placeholder-named notification. A complete terminated-state routing path was not established merely by that branch's presence. Foreground, background, and cold-start behavior should therefore be verified independently rather than documented as identical.

## Incoming application URL

```mermaid
sequenceDiagram
    participant OS as iOS URL open callback
    participant A as AppDelegate
    participant P as UserDefaults
    participant V as ViewController
    OS->>A: Open URL
    A->>A: Extract query parameter named url
    opt Parameter is present
        A->>P: Store destination URL
        A->>V: Load destination
    end
```

The helper reads a query parameter named `url` from the incoming URL. This is not proof of a configured Universal Links service, association file, or support for every deep-link form. URL types are declared in the app's plist; the runtime flow should be read alongside those declarations.

## APNs and FCM identities

The app registers with the platform for remote notifications and receives an APNs device-token callback. Separately, the Firebase messaging callback supplies the registration token forwarded to the web application. These callbacks and token types are not interchangeable. The reviewed APNs callback formats a token; the web handoff described here uses the Firebase token.

[Delegate implementation](../Kombicar/AppDelegate.swift) · [Web loading and notification observer](../Kombicar/ViewController.swift)

## Evidence and scope

This guide describes the historical source through static inspection. It is not a claim that a device build, provider delivery, permission dialog, or store submission has been tested. The publication changes documentation and configuration examples, not application logic. Runtime behavior depends on the platform version, provider configuration, and web deployment.
