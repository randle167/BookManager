//
//  ReadingStatus.swift
//  BookManager
//
//  Created by Ashley Randle on 4/20/26.
//

enum ReadingStatus: String, CaseIterable, Codable {
    case planToRead = "Plan to read"
    case reading = "Reading"
    case dropped = "Dropped"
    case finished = "Finished"
    // Base case
    case unknown = "Unknown"
}
