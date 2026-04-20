//
//  BookDetailView.swift
//  BookManager
//
//  Created by Ashley Randle on 4/20/26.
//

import SwiftUI
import SwiftData

struct BookDetailView: View {
    
    var book: PersistentBook
    @State private var isFavorite: Bool
    @State private var showEditBookSheet: Bool = false
    @Environment(\.modelContext) private var modelContext
    
    init(book: PersistentBook) {
        self.book = book
        print("current book : \(book.isFavorite)")
        self.isFavorite = book.isFavorite
    }
    
    var body: some View {
        NavigationStack{
            VStack(alignment: .leading){
                HStack{
                    Image(uiImage: book.cover)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 150)
                    VStack{
                        Text(book.title)
                            .font(.headline)
                        if(!book.author.isEmpty){
                            Text("by: \(book.author)")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        ColoredCapsule(text:book.genre.rawValue)
                    }
                    Spacer()
                    HStack{
                        Spacer()
                        FavoriteToggle(isFavorite: $isFavorite)
                            .onChange(of: isFavorite){
                                print("Changing is favorite to: \(isFavorite)")
                                book.isFavorite = isFavorite
                                do{
                                    try modelContext.save()
                                } catch{
                                    print("Error?")
                                }
                            }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.bottom)
                Text(book.summary)
                    .padding(.bottom)
                //
                HStack{
                    Text("My review")
                        .font(.title2)
                    Spacer()
                    ColoredCapsule(
                        text:book.readingStatus.rawValue,
                        color:.orange
                    )
                }.padding(.bottom)
                StarRatingView(rating: book.rating)
                Text(book.review)
                    .padding(8)
                Spacer()
            }
            .padding()
            .navigationTitle("Book Details")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(trailing: Button("Edit"){
                showEditBookSheet.toggle()
            })
            .sheet(isPresented: $showEditSheet) {
                AddEditView(book: book)
            }
        }
    }
}
