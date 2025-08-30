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
    @State private var randomMovie: String = ""
    @State private var isShowingAlert : Bool = false
    
    //MARK: - FUNCTIONS
    
    func randomMovieGenerator() {
        randomMovie = movies.randomElement()!.title
    }
    var body: some View {
        List {
            if !movies.isEmpty {
                Section (header: VStack {
                    Text("Watchlist")
                        .font(.largeTitle.weight(.black))
                        .foregroundStyle(.blue.gradient)
                        .padding()
                    HStack  {
                        Label("Title", systemImage: "movieclapper")
                        Spacer()
                        Label("Genre", systemImage: "tag")
                    }
                }) {
                    ForEach(movies) { movie in
                        HStack {
                            Text(movie.title)
                                .font(.title.weight(.light))
                                .padding(.vertical, 2)
                            
                            Spacer()
                            
                            Text(movie.genere.name)
                                .font(.footnote.weight(.medium))
                                .padding(.horizontal, 6)
                                .padding(.vertical, 3)
                                .background {
                                    Capsule()
                                        .stroke(lineWidth: 1)
                                }
                                .foregroundStyle(.tertiary)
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
                }
            }
        .overlay {
            if movies.isEmpty {
                EmptyListView()
            }
        }
        .safeAreaInset(edge : .bottom, alignment : .center) {
            //NEW MOVIE BUTTON
            
            HStack {
                if movies.count >= 2 {
                    Button {
                        randomMovieGenerator()
                        isShowingAlert = true
                    } label: {
                        ButtonImageView(symbolImage: "arrow.trianglehead.2.clockwise.rotate.90.circle.fill")
                    }
                    .alert(randomMovie, isPresented: $isShowingAlert) {
                        Button("Okay", role: .cancel) {
                            
                        }
                    }
                    .accessibilityLabel("Random Movie")
                    .sensoryFeedback(.success, trigger: isShowingAlert)
                    Spacer()
                }
               
                Button {
                    isSheetPresented.toggle()
                }label: {
                    ButtonImageView(symbolImage: "plus.circle.fill")
                }
                .accessibilityLabel("New Movie")
                .sensoryFeedback(.success, trigger: isSheetPresented)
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
