//
//  Movie.swift
//  WatchList
//
//  Created by apple on 25/08/25.
//

import Foundation
import SwiftData

@Model
class Movie {
    var title : String
    var genere : Gener
    
    init(title: String, genere: Gener) {
        self.title = title
        self.genere = genere
    }
}

extension Movie {
    @MainActor
    static var preview : ModelContainer{
        let container = try! ModelContainer(
            for: Movie.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
            )
        
        
        
        container.mainContext.insert(Movie(title: "John Wick", genere: Gener(rawValue: 1)!))
        container.mainContext
            .insert(Movie(title: "Groundhog Day", genere: Gener(rawValue: 2)!))
        container.mainContext
            .insert(Movie(title: "Toy Story", genere: Gener(rawValue: 7)!))
        container.mainContext
            .insert(Movie(title: "Blade Runner", genere: Gener(rawValue: 9)!))
        container.mainContext
            .insert(
                Movie(title: "Lord of the Rings", genere: Gener(rawValue: 6)!)
            )
        container.mainContext
            .insert(
                Movie(title: "Magnificent Seven", genere: Gener(rawValue: 12)!)
            )
        container.mainContext
            .insert(Movie(title: "The Revenant", genere: Gener(rawValue: 5)!))
        
        container.mainContext
            .insert(Movie(title: "Dirty Dancing", genere: Gener(rawValue: 10)!))
        return container
    }
}
