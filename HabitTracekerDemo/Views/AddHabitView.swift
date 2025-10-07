//
//  AddHabitView.swift
//  HabitTracekerDemo
//
//  Created by Paras Technologies on 06/10/25.
//


import SwiftUI

struct AddHabitView: View {
    @Environment(\.dismiss) var dismiss
    @State private var title = ""
    @State private var goal = ""
    var onSave: (String, String?) -> Void

    var body: some View {
        NavigationView {
            Form {
                Section("Habit") {
                    TextField("Title (e.g., Drink Water)", text: $title)
                }
                Section("Goal (optional)") {
                    TextField("Goal (e.g., 8 glasses)", text: $goal)
                }
            }
            .navigationTitle("New Habit")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        onSave(title, goal.isEmpty ? nil : goal)
                        dismiss()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
}
