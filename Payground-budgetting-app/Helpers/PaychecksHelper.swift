//
//  PaychecksHelper.swift
//  Payground-budgetting-app
//
//  Created by Jonathan Guerrero on 12/15/26.
//
import Foundation
import SwiftData

func generatePaychecks(for month: Month, context: ModelContext) {
    let calendar = Calendar.current
    let start = calendar.startOfDay(for: month.startDate)
    // Get the first day of the month and the number of days in it
    guard let range = calendar.range(of: .day, in: .month, for: start),
          let monthStart = calendar.date(from: calendar.dateComponents([.year, .month], from: start))
    else {return}
    
    var dates: [Date] = []
    // Loop over every day number in the month (1...28/29/30/31)
    for day in range {
        if let date = calendar.date(byAdding: .day, value: day - 1, to: monthStart) {
            let weekday = calendar.component(.weekday, from: date)
            if weekday == month.payDay {
                dates.append(date)
            }
        }
    }
    // for bi-weekly, take every other occurrence
    if month.payFrequency == "biweekly" {
        dates = stride(from: 0, to: dates.count, by: 2).map {dates[$0]}
    }
    // Turn each date into a real Paycheck and insert it
    for (index, date) in dates.enumerated() {
        let paycheck = Paycheck()
        paycheck.date = date
        paycheck.label = "Paycheck \(index + 1)"
        paycheck.amount = 0
        paycheck.month = month
        context.insert(paycheck)
    }
    
    try? context.save()
}
