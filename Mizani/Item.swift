//
//  Item.swift
//  Mizani
//
//  Created by Juan Pablo Gramajo on 8/02/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
