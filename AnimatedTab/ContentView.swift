//
//  ContentView.swift
//  AnimatedTab
//  https://www.youtube.com/watch?v=8YiYCzx7Cws
//  Created by Nguyen Trong Thach on 19/5/26.
//

import SwiftUI

enum AppTab: AnimatedTabSelectionProtocol {
    case call
    case notifications
    case settings
    
    var title: String {
        switch self {
        case .call:
            return "Call"
        case .notifications:
            return "Notifications"
        case .settings:
            return "Settings"
        }
    }
    
    var symbolImage: String {
        switch self {
        case .call:
            return "phone.down.waves.left.and.right"
        case .notifications:
            return "bell.badge"
        case .settings:
            return "gearshape.fill"
        }
    }
    
}

struct ContentView: View {
    @State private var activeTab: AppTab = .call
    
    var body: some View {
        AnimatedTabView(selection: $activeTab) {
            Tab.init(AppTab.call.title, systemImage: AppTab.call.symbolImage, value: AppTab.call) {
                Text("Call")
            }
            Tab.init(AppTab.notifications.title, systemImage: AppTab.notifications.symbolImage, value: AppTab.notifications) {
                Text("Notifications")
            }
            Tab.init(AppTab.settings.title, systemImage: AppTab.settings.symbolImage, value: AppTab.settings) {
                Text("Settings")
            }
        } effects: { tab in
            switch tab {
            case .call: [.bounce.up]
            case .notifications: [.wiggle]
            case .settings: [.rotate]
            }
        }
    }
}

#Preview {
    ContentView()
}
