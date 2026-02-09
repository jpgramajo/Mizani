//
//  Transaction.swift
//  Mizani
//
//  Created by Juan Pablo Gramajo on 8/02/26.
//

import Foundation
import SwiftData

@Model
final class Transaction {
    var timestamp: Date
    var details: String
    var amount: Double
    var category: String // "Ingreso", "Ahorro", "Gasto"
    var isRecurring: Bool
    
    init(timestamp: Date = Date(), details: String = "", amount: Double = 0.0, category: String = "Gasto", isRecurring: Bool = false) {
        self.timestamp = timestamp
        self.details = details
        self.amount = amount
        self.category = category
        self.isRecurring = isRecurring
    }
}
