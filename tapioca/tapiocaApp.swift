//
//  tapiocaApp.swift
//  tapioca
//
//  Created by iOSLab 11 on 04/10/25.
//

import SwiftUI

@main
struct tapiocaApp: App {
    var body: some Scene {
        WindowGroup {
            TapiocaTabView()
        }
    }
}

struct TapiocaTabView: View {
    var body: some View {
        TabView {
            ContentView()
                .tabItem {
                    Image(systemName: "person.fill")
                }
            HomeScreen()
                .tabItem {
                    Image(systemName: "figure.cooldown")
                }
            MealScreen()
                .tabItem{
                    Image(systemName: "fork.knife")
                }
        }
    }
}

#Preview{
    TapiocaTabView()
}
