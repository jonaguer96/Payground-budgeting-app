//
//  Bill.swift
//  MyApp
//
//  Created by Jonathan Guerrero on 12/14/26.
//

import Foundation
import SwiftData

@Model
class Bill {
    @Attribute(.unique) var id: String
    var name: String               // "Rent 1/4", "Groceries", "Apple", etc.
    var amount: Double
    var category: String           // "Living", "Debt", "Food", "Giving", "Bills", "Misc."
    
    var paycheck: Paycheck?
    
    init(name: String, amount: Double, category: String = "Misc.") {
        self.id = UUID().uuidString
        self.name = name
        self.amount = amount
        self.category = category
    }
}
