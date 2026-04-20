//
//  Book.swift
//  BookManager
//
//  Created by Ashley Randle on 4/20/26.
//

import Foundation

struct Book: Identifiable {
    let id: UUID = UUID()
    var title: String
    var author: String
    var summary: String
    var cover: String
    
    var rating: Int = 0
    var review: String = ""
    
    var isFavorite: Bool = false
    
    // genre
    var genre: Genre = .unknown
    // reading status
    var readingStatus: ReadingStatus = .unknown
}
