//
//  ResponseModels.swift
//  OrderApp
//
//  Created by user285102 on 9/13/25.
//

import Foundation

struct MenuResponse: Codable{
    let items:[MenuItem]
}
struct CategoriesResponse: Codable{
    let categories: [String]
}
struct OrderResponse: Codable{
    let prepTime: Int
    
    enum CodingKeys: String, CodingKey{
        case prepTime="preparation_time"
    }
}
