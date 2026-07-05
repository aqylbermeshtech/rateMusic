//
//  MockStruct.swift
//  rateMusic
//
//  Created by Nurtore on 05.07.2026.
//

import UIKit

struct ScreenResponse: Decodable {
    let screenName: String
    let components: [UIComponent]
    enum CodingKeys: String, CodingKey {
        case screenName = "screen_name"
        case components
    }
}

enum UIComponent: Decodable {
    case header(HeaderModel)
    case trackRow(SimpleTrackModel)

    enum CodingKeys: String, CodingKey {
        case type
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let type = try container.decode(String.self, forKey: .type)
        switch type {
        case "header":
            let model = try HeaderModel(from: decoder)
            self = .header(model)
        case "trackRow":
            let model = try SimpleTrackModel(from: decoder)
            self = .trackRow(model)
        default:
            let fallback = HeaderModel(title: "Неподдерживаемый элемент")
            self = .header(fallback)
        }
    }
}

struct HeaderModel: Decodable {
    let title: String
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
