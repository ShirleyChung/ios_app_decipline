# Copilot Instructions

## Project Overview

**ShirleysApp** is a macOS SwiftUI app that embeds a `WKWebView` to display web content inside a native Mac window.

- **Platform:** macOS 15.5+
- **Language:** Swift 5.0
- **Bundle ID:** `SLY.ShirleysApp`
- **UI Framework:** SwiftUI (with AppKit bridging via `NSViewRepresentable`)

## Build & Run

Open `ShirleysApp.xcodeproj` in Xcode and press **⌘R** to build and run.

From the command line:
```bash
# Build
xcodebuild -project ShirleysApp.xcodeproj -scheme ShirleysApp -configuration Debug build

# Run tests (if added)
xcodebuild test -project ShirleysApp.xcodeproj -scheme ShirleysApp -destination 'platform=macOS'
```

## Architecture

The app has a minimal two-file structure:

- **`ShirleysAppApp.swift`** — `@main` entry point; hosts `ContentView` in a `WindowGroup`.
- **`ContentView.swift`** — Contains two types:
  - `WebView`: An `NSViewRepresentable` wrapping `WKWebView` for use in SwiftUI.
  - `ContentView`: The root SwiftUI view that renders `WebView`.

## Key Conventions

- **Non-persistent web data store:** `WebView` always uses `WKWebViewConfiguration` with `.nonPersistent()` to avoid sandbox cache access issues. Keep this when modifying the web view.
- **App Sandbox entitlements** (`ShirleysApp.entitlements`): The app has `com.apple.security.network.client` and `com.apple.security.network.server` enabled. Any new network or file capabilities must be added here.
- **`updateNSView`** reloads the URL on every SwiftUI update — if the URL becomes dynamic (e.g., driven by `@State`), guard against unnecessary reloads.
