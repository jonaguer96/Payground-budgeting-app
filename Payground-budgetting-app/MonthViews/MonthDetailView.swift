//
//  MonthDetailView.swift
//  Payground-budgetting-app
//
//  Created by Jonathan Guerrero on 12/15/26.
//
import SwiftUI
import SwiftData

struct MonthDetailView: View {
    var month: Month
    
    @Environment(\.modelContext) private var context
    @State private var payFrequency: String = "weekly" // "weekly" or "biweekly"
    @State private var payDay: Int = 4 // 1 = Sun...7 = Sat.
    @State private var selectedPaycheck: Paycheck?
    
    // Sorted paychecks so the list is always in date order.
    private var sortedPaychecks: [Paycheck] {
        month.paycheck.sorted { $0.date < $1.date }
    }
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color("Deep Purple"), Color("Blush Pink")], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            if sortedPaychecks.isEmpty {
                setupView
            } else {
                paycheckList
            }
        }
        .navigationTitle(month.name)
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(item: $selectedPaycheck) { paycheck in
            PaycheckDetailView(paycheck: paycheck)
        }}
    
    // First time setup
    private var setupView: some View {
        VStack(spacing: 24) {
            Text("How often do you get paid?")
                .font(.title2)
                .foregroundStyle(.white)
            
            Picker("Frequency", selection: $payFrequency) {
                Text("Weekly").tag("weekly")
                Text("Bi-weekly").tag("biweekly")
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)
            
            Text("Which day?")
                .font(.title2)
                .foregroundStyle(.white)
            
            Picker("Pay day", selection: $payDay) {
                Text("Sunday").tag(1)
                Text("Monday").tag(2)
                Text("Tuesday").tag(3)
                Text("Wednesday").tag(4)
                Text("Thursday").tag(5)
                Text("Friday").tag(6)
                Text("Saturday").tag(7)
            }
            .pickerStyle(.menu)
            .tint(.white)
            
            Button("Generate Paychecks") {
                month.payFrequency = payFrequency
                month.payDay = payDay
                generatePaychecks(for: month, context: context)
            }
            .buttonStyle(.borderedProminent)
            .tint(.blue)
        }
        .padding()
}
        // Listing Paychecks if not empty
        private var paycheckList: some View {
            ScrollView {
                VStack(spacing: 16) {
                    ForEach(sortedPaychecks) { paycheck in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(paycheck.label)
                                .font(.headline)
                                .foregroundStyle(.white)
                            Text(paycheck.date, style: .date)
                                .font(.subheadline)
                                .foregroundStyle(.white.opacity(0.8))
                            Text(paycheck.amount, format: .currency(code: "USD"))
                                .font(.title3)
                                .foregroundStyle(.white)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(Color.black.opacity(0.3))
                        .cornerRadius(12)
                        .onTapGesture {
                            selectedPaycheck = paycheck
                        }
                    }
                }
                .padding()
            }
        }
    }

