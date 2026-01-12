//
//  PokedleMobileIOSApp.swift
//  PokedleMobileIOS
//
//  Created by Mateusz Wróblewski on 19/11/2025.
//

import SwiftUI
import SwiftData

@main
struct PokedleMobileIOSApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: GuessedPokemonModel.self)
    }
}
