//
//  ButtonImageView.swift
//  WatchList
//
//  Created by apple on 25/08/25.
//

import SwiftUI

struct ButtonImageView: View {
    //MARK: - PROPERTIES
    let symbolImage : String
    var body: some View {
        Image(systemName: symbolImage)
            .resizable()
            .scaledToFit()
            .foregroundStyle(.blue.gradient)
            .padding(8)
            .background(
                Circle()
                    .fill(.ultraThinMaterial)
            )
            .frame(width: 80)
    }
     
}

#Preview {
    ButtonImageView(symbolImage: "plus.circle.fill")
}
