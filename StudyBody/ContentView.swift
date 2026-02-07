//
//  ContentView.swift
//  StudyBody
//
//  Created by Eduardo Cruz on 07/02/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var selectionTab: Int = 0
    @State private var timerManager = TimeManager()
    @State private var flashCradsStore = FlashCardStore(currentIndex: 0)
    
    var body: some View {
        TabView(selection: $selectionTab) {
            TimerView(timerManager: timerManager)
                .tabItem {
                    Label("Timer", systemImage: "timer")
                }
                .tag(0)
            FlashCardView(store: flashCradsStore)
                .tabItem {
                    Label("Flash cards", systemImage: "rectangle.on.rectangle")
                }.tag(1)
            
//            IneropDemoView()
//                .tabItem {
//                    Label(title: "UIKit DEMO", systemImage: "uiwindow.split.2x1")
//                }.tag(2)
        }
    }
}

#Preview {
    ContentView()
}
