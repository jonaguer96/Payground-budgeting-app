import SwiftUI
import SwiftData

@main struct Payground: App {
    var body: some Scene {
        WindowGroup {
            MonthListView()
                .modelContainer(for: [Month.self, Paycheck.self, Bill.self])
        }
    }
}
