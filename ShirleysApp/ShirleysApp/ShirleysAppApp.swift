//
//  ShirleysAppApp.swift
//  ShirleysApp
//
//  Created by 鐘妘甄 on 2025/8/13.
//

import SwiftUI

/// 應用程式進入點。
/// `WindowGroup` 會自動管理 macOS 的視窗生命週期（支援多視窗、狀態還原等）。
@main
struct ShirleysAppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
