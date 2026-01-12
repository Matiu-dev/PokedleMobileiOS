//
//  GuessedPokemonModel.swift
//  PokedleMobileIOS
//
//  Created by UC2K on 11/01/2026.
//

import SwiftData

@Model
final class GuessedPokemonModel {
    var pokemonName: String
    
    init(pokemonName: String) {
        self.pokemonName = pokemonName
    }
}
