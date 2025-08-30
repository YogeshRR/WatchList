//
//  NewMovieFormView.swift
//  WatchList
//
//  Created by apple on 25/08/25.
//

import SwiftUI

struct NewMovieFormView: View {
    //MARK: - PROPERTIES
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var title : String = ""
    @State private var selectedGenere : Gener = .kids
    
    //MARK: - FUNCTION
    
    func addNewMovie() {
        let newMovie = Movie(title: title, genere: selectedGenere)
        modelContext.insert(newMovie)
        title = ""
        selectedGenere = .kids
    }
    var body: some View {
        Form {
            List {
                //MARK: - HEADER
                Text("What to Watch")
                    .font(.largeTitle.weight(.bold))
                    .foregroundStyle(.blue.gradient)
                    .frame(minWidth: 0, maxWidth: .infinity, alignment: .center)
                    .padding(.vertical)
                
                //MARK: - TITLE
                    TextField("Movie Title", text: $title)
                    .textFieldStyle(.roundedBorder)
                    .font(.largeTitle.weight(.light))
                
                //MARK: - GENERE
                Picker("Genre", selection: $selectedGenere) {
                    ForEach(Gener.allCases) { genre in
                        Text(genre.name)
                            .tag(genre)
                    }
                }
                
                //MARK: - SAVE BUTTON
                Button {
                    if title.isEmpty || title
                        .trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                        print("Invalid input")
                        return
                    }else {
                        print("Valid input \(title) - \(selectedGenere)")
                        addNewMovie()
                        dismiss()
                    }
                    
                } label: {
                    Text("Save")
                        .font(.title2.weight(.medium))
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.extraLarge)
                .buttonBorderShape(.roundedRectangle)
                .disabled(title.isEmpty || title
                    .trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                
                //MARK: - CANCEL BUTTON
                
                Button {
                    dismiss()
                } label: {
                    Text("Close")
                        .font(.title2.weight(.medium))
                        .frame(maxWidth: .infinity)
                }
                
                
            }// List :-
            .listRowSeparator(.hidden)
        }
    }
}

#Preview {
    NewMovieFormView()
}
