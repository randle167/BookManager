//
//  Untitled.swift
//  BookManager
//
//  Created by Ashley Randle on 4/20/26.
//

import SwiftUI

struct BookListItem: View {
    var book: PersistentBook
    
    var body: some View {
        HStack{
            Image(uiImage:book.cover)
                .resizable()
                .scaledToFit()
                .frame(width: 60, height: 80)
            VStack(alignment: .leading){
                Text(book.title)
                    .font(.headline)
                if(!book.author.isEmpty){
                    Text("by \(book.author)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                if(book.rating >= 1){
                    StarRatingView(rating: book.rating, style:.compact)
                }
            }
        }
    }
}
