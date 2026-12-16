//
//  PaycheckDetailView.swift
//  Payground-budgetting-app
//
//  Created by Jonathan Guerrero on 12/16/26.
//

import SwiftUI
import SwiftData

struct PaycheckDetailView: View {
    var paycheck: Paycheck
    
    @Environment(\.modelContext) private var context
    @State private var amountText: String = ""
    
    var body: some View {
        VStack(spacing: 24) {
            Text(paycheck.label)
                .font(.title)
                .foregroundStyle(.white)
            
            Text(paycheck.date, style: .date)
                .foregroundStyle(.white.opacity(0.8))
            
            TextField("Income amount", text: $amountText)
                .keyboardType(.decimalPad)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)
            
            Button("Save Income") {
                if let value = Double(amountText) {
                    paycheck.amount = value
                    try? context.save()
                }
            }
            .buttonStyle(.borderedProminent)
            
            Spacer()
        }
        .padding()
        .background(
            LinearGradient(colors: [Color("Deep Purple"), Color("Blush Pink")],
                           startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
        )
        .navigationTitle("Paycheck")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            amountText = paycheck.amount == 0 ? "" : String(paycheck.amount)
        }
    }
}
