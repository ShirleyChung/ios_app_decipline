//
//  ContentView.swift
//  ShirleysApp
//
//  Created by 鐘妘甄 on 2025/8/13.
//
//  練習重點：用 NSViewRepresentable 把 AppKit 的 WKWebView 包裝成 SwiftUI 元件，
//  讓 SwiftUI 介面可以直接嵌入功能完整的網頁瀏覽器。
//

import SwiftUI
import WebKit

// MARK: - WebView

/// 將 WKWebView 包裝為 SwiftUI 可用的元件。
///
/// SwiftUI 本身沒有內建網頁元件，必須透過 `NSViewRepresentable`
/// 橋接 AppKit 的 `WKWebView`。
struct WebView: NSViewRepresentable {
    let url: URL

    /// 建立並設定 WKWebView 實例（只在元件初次出現時呼叫一次）。
    func makeNSView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        // 使用非持久化資料儲存，避免在 App Sandbox 環境下產生快取存取錯誤
        config.websiteDataStore = .nonPersistent()

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.load(URLRequest(url: url))
        return webView
    }

    /// 當 SwiftUI 狀態改變時同步更新 WKWebView（例如 url 屬性變動時重新載入）。
    func updateNSView(_ nsView: WKWebView, context: Context) {
        nsView.load(URLRequest(url: url))
    }
}

// MARK: - ContentView

/// 應用程式的根視圖，示範如何在 SwiftUI 佈局中嵌入 WebView。
struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
            // 嵌入 WebView，載入 Google 首頁作為示範
            WebView(url: URL(string: "https://www.google.com")!)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
