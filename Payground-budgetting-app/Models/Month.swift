//
//  Month.swift
//  MyApp
//
//  Created by Jonathan Guerrero on 12/14/26.
//


import Foundation
import SwiftData

@Model
class Month: Identifiable {
    
    @Attribute(.unique) var id: String
    var name = ""
    var startDate = Date()
    var payFrequency: String = "weekly"
    var payDay: Int = 4
    
    @Relationship(deleteRule: .cascade, inverse: \Paycheck.month)
    var paycheck: [Paycheck] = []
    
    init() {
        id = UUID().uuidString
    }
}
