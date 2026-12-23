//
//  MonthHelper.swift
//  Payground-budgetting-app
//
//  Created by Jonathan Guerrero on 12/22/26.
//

import Foundation

func monthName(for number: Int) ->
String {
    let names = ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"]
    guard number >= 1 && number <= 12 else {
        return "Unkown"}
    return names[number - 1]
}
