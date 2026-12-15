//
//  MonthListView.swift
//  MyApp
//
//  Created by Jonathan Guerrero on 12/14/26.
//

import SwiftUI
import SwiftData

struct MonthListView: View {
    
    @State private var newMonth: Month?
    @Query private var months: [Month]
    @State private var selectedMonth: Month?
    
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(colors: [Color("Deep Purple"), Color("Blush Pink")], startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea()
                
                VStack(alignment: .leading){
                    Text("Yearly View")
                        .font(Font.screenHeading)
                        .foregroundStyle(Color.white)
                    
                    if months.count > 0 {
                        
                        ScrollView (showsIndicators: false) {
                            VStack(alignment: .leading, spacing: 26) {
                                
                                ForEach(months) { month in
                                    // TODO: replace with MonthCardView later
                                    VStack(alignment: .leading) {
                                        Text(month.name)
                                            .font(.title2)
                                            .foregroundStyle(.white)
                                        Text(month.startDate, style: .date)
                                            .font(.subheadline)
                                            .foregroundStyle(.white.opacity(0.8))
                                    }
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding()
                                    .background(Color.black.opacity(0.3))
                                    .cornerRadius(12)
                                    .onTapGesture {
                                        selectedMonth = month
                                    }
                                    .onLongPressGesture {
                                        newMonth = month
                                    }
                                }
                            }
                        }
                    }
                    else {
                        // No projects
                        Spacer()
                        HStack {
                            Spacer()
                            Button("Tap to add a new month") {
                                newMonth = Month()
                            }
                            .buttonStyle(.bordered)
                            .foregroundStyle(.white)
                            Spacer()
                        }
                        Spacer()
                    }
                }
                .padding()
                
                VStack {
                    Spacer()
                    HStack {
                        Button(action: {
                            // Create new project
                            self.newMonth = Month()
                        }, label: {
                            ZStack {
                                Circle()
                                    .frame(width: 65)
                                    .foregroundColor(.black)
                                Image("Cross")
                            }
                        })
                        Spacer()
                    }
                }
                .padding(.leading)
            }
            .navigationDestination(item: $selectedMonth) { month in
                //TODO: replace with MonthDetailView later
                                Text("Detail for \(month.name)")
                                    .foregroundStyle(.white)
            }
        }
        .sheet(item: $newMonth) { month in
            
            let isEdit = month.name.trimmingCharacters(in: .whitespacesAndNewlines) != ""
            
            EditMonthView(month: month, isEditMode: isEdit)
                .presentationDetents([.fraction(0.2)])
                .background(Color.black)
        }
    }
}

#Preview {
    MonthListView()
}
