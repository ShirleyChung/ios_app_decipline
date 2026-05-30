# ShirleysApp

個人練習專案，示範如何在 macOS SwiftUI 應用程式中嵌入 `WKWebView`。

## 重點技術

- 用 `NSViewRepresentable` 將 AppKit 的 `WKWebView` 包裝成 SwiftUI 元件
- 使用 `nonPersistent()` 資料儲存避免 App Sandbox 快取存取問題
- 在 entitlements 中設定網路權限（`network.client` / `network.server`）

## 環境需求

| 項目 | 版本 |
|------|------|
| macOS | 15.5+ |
| Xcode | 16+ |
| Swift | 5.0 |

## 執行方式

用 Xcode 開啟 `ShirleysApp.xcodeproj`，按 **⌘R** 執行。
