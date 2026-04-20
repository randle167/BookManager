//
//  Genre.swift
//  BookManager
//
//  Created by Ashley Randle on 4/20/26.
//

enum Genre: String, CaseIterable, Codable {
    case fantasy = "Fantasy"
    case horror = "Horror"
    case romance = "Romance"
    case mystery = "Mystery"
    case sciFi = "Sci-Fi"
    case thriller = "Thriller"
    //base case
    case unknown = "Unknown"
}
