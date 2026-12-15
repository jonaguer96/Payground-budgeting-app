# Payground

An offline, paycheck-to-paycheck budgeting app built with SwiftUI and SwiftData.

The app is organized as **Months → Paychecks → Bills**: each month holds its paychecks, and each paycheck holds the bills it covers.

## Done

- [x] `Month`, `Paycheck`, and `Bill` SwiftData models with cascade-delete relationships
- [x] `MonthListView` with add, rename, and delete for months (`EditMonthView`)
- [x] `MonthDetailView` with pay frequency (weekly / bi-weekly) and payday setup
- [x] Auto-generate a month's paychecks (`Helpers/PaychecksHelper.swift`)

## To-do

### Fixes

- [ ] **Set the month's start date.** `Month.startDate` is never set from the add-month sheet, so every month defaults to today and gets the current month's paydays. Add a `DatePicker` (or month picker) to `EditMonthView` and save it to `month.startDate`.
- [ ] **Fix bi-weekly drift.** Taking every other payday inside a month restarts the count each month. Store one known payday as an anchor date and step forward 14 days at a time, keeping only dates that fall inside the month.
- [ ] **Edit paycheck amounts.** Paychecks are generated at $0 and can't be changed yet. Make each paycheck card tappable and open a sheet to edit its amount and label (same pattern as `EditMonthView`).
- [ ] **Sort the months list.** Change `@Query private var months: [Month]` to `@Query(sort: \Month.startDate)`.
- [ ] **Use an enum for pay frequency.** Replace the `payFrequency` string with `enum PayFrequency: String, Codable` so a typo like `"bi-weekly"` can't silently break generation.
- [ ] **Clean up indentation** in `MonthDetailView` (select all, then Ctrl+I in Xcode).

### Next features

- [ ] `PaycheckDetailView` listing a paycheck's bills and the amount left over
- [ ] Add / edit / delete bills on a paycheck
- [ ] `MonthCardView` to replace the placeholder month cards, with monthly totals
- [ ] A way to reset or regenerate a month's paychecks if the pay schedule changes
