//
//  ContentView.swift
//  PokedleMobileIOS
//
//  Created by Mateusz Wróblewski on 19/11/2025.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query var guessedPokemon: [GuessedPokemonModel]
    @State private var gameScreen = false
    @State private var path = NavigationPath()

    var pokemonList = Pokemons.pokemonNames
    @State private var chosedPokemon: String = ""
    
    
    init() {
//        chosedPokemon = pokemonList[Int.random(in: 0..<pokemonList.count)]
    }

    var body: some View {
    
        
        NavigationStack(path: $path) {
            
            ZStack {
                
                Color.black
                    .edgesIgnoringSafeArea(.all)
                
                VStack {
                    Image("PokeBall")
                }
                
                VStack {
                    Spacer()
                    Button("Znajdź pokemona"){
                        savePokemon(pokemonToSave: chosedPokemon)
                        gameScreen = true
                    }
                    .padding(.bottom, 30)
                    .foregroundColor(Color.green)
                }

            }
            .navigationDestination(isPresented: $gameScreen) {
                GameScreen(chosenPokemon: chosedPokemon)
            }
        }
        .onAppear {
            if guessedPokemon.count > 0 {
                loadPokemon()
            } else {
                chosedPokemon = pokemonList[Int.random(in: 0..<pokemonList.count)]
            }
            
        }
    }
    
    private func savePokemon(pokemonToSave: String) {
        let choosenPokemon = GuessedPokemonModel(pokemonName: pokemonToSave)
        modelContext.insert(choosenPokemon)
        try? modelContext.save()
    }
    
    private func loadPokemon() {
        print(guessedPokemon[0].pokemonName)
        chosedPokemon = guessedPokemon[0].pokemonName
        gameScreen = true
        
    }
}

#Preview {
    ContentView()
}
