//
//  Order.swift
//  OrderApp
//
//  Created by user285102 on 9/13/25.
//

import Foundation
struct Order: Codable{
    var menuItems:[MenuItem]
    init(menuItems: [MenuItem]=[]){
        self.menuItems=menuItems
    }
}
