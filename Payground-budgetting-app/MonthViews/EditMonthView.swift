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
    
    var month: Month
    var isEditMode: Bool
    
    @State private var monthName: String = ""
    @State private var showConfirmation: Bool = false
    
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            
            VStack(alignment: .leading) {
                Text(isEditMode ? "Edit Month" : "Add Month")
                    .font(.bigHeadline)
                    .foregroundStyle(.white)
                
                HStack {
                    TextField("Month name", text: $monthName)
                        .textFieldStyle(.roundedBorder)
                    
                    Button(isEditMode ? "Save" : "Add") {
                        if isEditMode {
                            month.name = monthName
                        } else {
                            withAnimation {
                                month.name = monthName
                                context.insert(month)
                                try? context.save()
                            }
                        }
                        dismiss()
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.blue)
                    .disabled(monthName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    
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
        .onAppear {
            monthName = month.name
        }
        .padding(.horizontal)
        .padding(.top)
    }
}
