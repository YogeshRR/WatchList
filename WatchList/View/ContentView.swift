//
//  ContentView.swift
//  WatchList
//
//  Created by apple on 25/08/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    //MARK: - PROPERTIES
    
    @Environment(\.modelContext) var modelContext
    @Query private var movies : [Movie]
    @State private var isSheetPresented : Bool = false
    var body: some View {
        List {
            ForEach(movies) { movie in
                HStack {
                    Text(movie.title)
                    
                    Spacer()
                    
                    Text(movie.genere.name)
                } // List Row
                
                .swipeActions {
                    Button(role: .destructive) {
                        withAnimation {
                            modelContext.delete(movie)
                        }
                    } label: {
                        Label("Delete", systemImage: "Trash")
                    }

                }
            }
        }
        .overlay {
            if movies.isEmpty {
                EmptyListView()
            }
        }
        .safeAreaInset(edge : .bottom, alignment : .center) {
            //NEW MOVIE BUTTON
            
            Button {
                isSheetPresented.toggle()
            }label: {
                ButtonImageView(symbolImage: "plus.circle.fill")
            }
        } // SAFE AREA :-
        .sheet(isPresented: $isSheetPresented) {
            NewMovieFormView()
        }
    }
        
}

#Preview("Sample Data") {
    ContentView()
        .modelContainer(Movie.preview)
}

#Preview("Empty List") {
    ContentView()
        .modelContainer(for: Movie.self, inMemory: true)
}
