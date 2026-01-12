//
//  EndGameScreen.swift
//  PokedleMobileIOS
//
//  Created by UC2K on 11/01/2026.
//

import SwiftUI

struct EndGameScreen: View {
    
    var numberOfShots: Int
    
    @State private var gameScreen = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black
                
                VStack {
                    Text("Gratulacje, trafiłeś za " + String(numberOfShots) + " razem").foregroundColor(Color.white)
                    
                    Button("Zakończ") {
                        if(true) {
                            gameScreen = true
                        }
                    }
                    .foregroundColor(Color.green)
                    .padding(.top, 10)
                }
            }
        }.navigationDestination(isPresented: $gameScreen) {
            ContentView().navigationBarBackButtonHidden(true)
        }
    }
}
