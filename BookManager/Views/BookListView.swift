//
//  BookListView.swift
//  BookManager
//
//  Created by Ashley Randle on 4/20/26.
//

import SwiftUI
import SwiftData

struct BookListView:View {
    
    @Query var books: [PersistentBook]
    
    @State private var showAddBook: Bool = false
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        NavigationStack {
            List(books){ book in
                NavigationLink(destination: BookDetailView(book: book)){
                    BookListItem(book: book)
                }
            }
            .navigationTitle("Book Manager")
            .navigationBarItems(trailing: Button("Add Book"){
                showAddBook.toggle()
            })
            .sheet(isPresented: $showAddBook){
                AddEditView(modelContext: modelContext)
            }
        }
    }
}
