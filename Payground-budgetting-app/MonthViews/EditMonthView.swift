//
//  MonthCardView.swift
//  MyApp
//
//  Created by Jonathan Guerrero on 12/14/26.
//
import SwiftUI
import SwiftData

struct EditMonthView: View {
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    
    @State private var showConfirmation: Bool = false
    @State private var selectedYear: Int = 2027
    @State private var selectedMonth: Int = 1
    
    var month: Month
    var isEditMode: Bool

    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            
            VStack(alignment: .leading) {
                Text(isEditMode ? "Edit Month" : "Add Month")
                    .font(.bigHeadline)
                    .foregroundStyle(.white)
                
                HStack {
                    Picker("Month", selection: $selectedMonth) {
                        ForEach(1...12, id: \.self) { month in
                            Text(monthName(for: month)).tag(month)
                        }
                    }
                    .pickerStyle(.menu)
                    
                    Picker("Year", selection: $selectedYear) {
                        ForEach(2024...2124, id: \.self) { year in
                            Text(String(year)).tag(year)
                        }
                    }
                    .pickerStyle(.menu)
                    
                    Button(isEditMode ? "Save" : "Add") {
                        var components = DateComponents()
                            components.year = selectedYear
                            components.month = selectedMonth
                            components.day = 1

                        if isEditMode {
                            // If in isEditMode then,

                            if let firstDay = Calendar.current.date(from: components) {
                                month.startDate = firstDay
                                month.name = monthName(for: selectedMonth) + " \(selectedYear)"
                            }
                        } else {
                            // if not on isEditMode, then Add it!
                            withAnimation {

                                
                                if let firstDay = Calendar.current.date(from: components) {
                                    month.startDate = firstDay
                                    month.name = monthName(for: selectedMonth) +  " \(selectedYear)"
                                }
                                context.insert(month)
                                try? context.save()
                            }
                        }
                        dismiss()
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.blue)
                    
                    if isEditMode {
                        Button("Delete") {
                            showConfirmation = true
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.red)
                    }
                }
            }
            Spacer()
        }
        .confirmationDialog("Really Delete?", isPresented: $showConfirmation, titleVisibility: .visible) {
            Button("Yes, delete it") {
                withAnimation {
                    context.delete(month)
                    try? context.save()
                }
                dismiss()
            }
        }
        .padding(.horizontal)
        .padding(.top)
    }
}
