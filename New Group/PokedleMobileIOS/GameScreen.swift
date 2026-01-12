//
//  GameScreen.swift
//  PokedleMobileIOS
//
//  Created by UC2K on 11/01/2026.
//

import SwiftUI
import SwiftData

struct GameScreen: View {
    
    var chosenPokemon: String
    
    @Environment(\.modelContext) private var modelContext
    @Query var guessedPokemon: [GuessedPokemonModel]
    
    @State private var guessedPokemonName: String = ""
    @State private var gameScreen = false
    @State private var numberOfShots: Int = 0
    
    var body: some View {
        
        NavigationStack {
            ZStack {
                Color.black
                
                VStack {
                    TextField(
                        "Wpisz nazwę pokemona",
                        text: $guessedPokemonName,
                    )
                        .padding(.leading, 20)
                        .frame(height: 50)
                        .foregroundColor(Color.white)
                        .background(Color.gray.opacity(0.2))
                        .padding(.top, 10)

                    Button("Sprawdź") {
                        numberOfShots += 1
                        if(guessedPokemonName.lowercased() == chosenPokemon) {
                            deletePokemon()
                            gameScreen = true
                            guessedPokemonName = ""
                        }
                    }
                    .foregroundColor(Color.green)
                    .padding(.top, 10)
                    
                    Text("Podpowiedź: " + chosenPokemon).tint(Color.white).foregroundColor(Color.white)
                    
                    Spacer()
                }
            }
        }.navigationDestination(isPresented: $gameScreen) {
            EndGameScreen(numberOfShots: numberOfShots).navigationBarBackButtonHidden(true)
        }

    }
    
    private func deletePokemon() {
        if let pokemonToDelete = guessedPokemon.first(where: {$0.pokemonName == chosenPokemon}) {
            modelContext.delete(pokemonToDelete)
            try? modelContext.save()
        }
    }
}
