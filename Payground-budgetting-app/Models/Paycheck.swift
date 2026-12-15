//
//  Paycheck.swift
//  MyApp
//
//  Created by Jonathan Guerrero on 12/14/26.
//

import Foundation
import SwiftData

@Model
class Paycheck: Identifiable {
    @Attribute(.unique) var id: String
    var label = ""
    var date = Date()
    var amount = 0.0
    var month: Month?
    
    @Relationship(deleteRule: .cascade, inverse: \Bill.paycheck)
    var bills: [Bill] = []
    
    init() {
        id = UUID().uuidString
    }
}
