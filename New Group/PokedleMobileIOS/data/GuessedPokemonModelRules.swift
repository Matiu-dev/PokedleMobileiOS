//
//  GuessedPokemonModelRules.swift
//  PokedleMobileIOS
//
//  Created by UC2K on 11/01/2026.
//

import SwiftData

@Model
final class GuessedPokemonModelRules {
    @Attribute(.unique) var pokemonName: String
    
    var guessedpokemon = [GuessedPokemonModel]()
    
    init(pokemonName: String) {
        self.pokemonName = pokemonName
    }
}
