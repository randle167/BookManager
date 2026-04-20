//
//  ContentView.swift
//  BookManager
//
//  Created by Ashley Randle on 4/20/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    @AppStorage("SETTINGS_APPEARANCE_THEME_KEY") private var theme: Theme = .system
    
    private var currentTheme: ColorScheme? {
        switch theme {
            case .system:
                return nil
            case .light:
                return .light
            case .dark:
                return .dark
        }
    }
    
    var body: some View {
        
        TabView{
            BookListView()
                .tabItem{
                    Label("Books",systemImage: "books.vertical.fill")
                }
            FavoritesView()
                .tabItem {
                    Label("Favorites",systemImage: "heart.fill")
            }
            SettingsView()
                .tabItem{
                    Label("Settings", systemImage: "gearshape")
                }
        }
        .preferredColorScheme(currentTheme)
    }
}


#Preview {
    var modelContainer: ModelContainer = try! ModelContainer(
        for: PersistentBook.self,
        configurations:ModelConfiguration(isStoredInMemoryOnly: true)
    )
//    let mockBook: PersistentBook = PersistentBook(title:"Title of the book")
//    addMockBook(book:mockBook, modelContext:modelContainer.mainContext)
    ContentView()
        .modelContainer(modelContainer)
}

func addMockBook(book:PersistentBook, modelContext:ModelContext) {
    modelContext.insert(book)
    try? modelContext.save()
}
