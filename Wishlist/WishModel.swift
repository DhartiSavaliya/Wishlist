//
//  WishModel.swift
//  Wishlist
//
//  Created by Dharti Savaliya on 10/29/25.
//

// 1. create swiftdata

import Foundation
import SwiftData

@Model
class Wish {
    var title: String
    
    init(title: String) {
        self.title = title
    }
}
