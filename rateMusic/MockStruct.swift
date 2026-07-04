//
//  MockStruct.swift
//  rateMusic
//
//  Created by Nurtore on 05.07.2026.
//

import UIKit

struct SimpleScreenResponse: Decodable {
    let screenName: String
    let tracks: [SimpleTrackModel]
    
    enum CodingKeys: String, CodingKey {
        case screenName = "screen_name"
        case tracks
    }
}

struct SimpleTrackModel: Decodable {
    let id: String
    let title: String
    let artist: String
    let rating: Double
    let imageUrl: String
    
    enum CodingKeys: String, CodingKey {
        case id, title, artist, rating
        case imageUrl = "image_url"
    }
}
