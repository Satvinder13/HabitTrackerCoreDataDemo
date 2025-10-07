//
//  HabitDetailView.swift
//  HabitTracekerDemo
//
//  Created by Paras Technologies on 06/10/25.
//


import SwiftUI

struct HabitDetailView: View {
    @Environment(\.managedObjectContext) private var context
    @ObservedObject private var vm: HabitDetailViewModel

    init(habit: Habit) {
        vm = HabitDetailViewModel(habit: habit)
    }

    var body: some View {
        VStack {
            header
            Divider()
            last7DaysView
            Divider()
            statsView
            Spacer()
        }
        .padding()
       // .navigationTitle(vm.habit.title ?? "Habit")
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(vm.habit.title ?? "")
                .font(.largeTitle)
                .bold()
            if let g = vm.habit.goal, !g.isEmpty {
                Text(g)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
    }

    private var last7DaysView: some View {
        let arr = vm.lastNDaysStatus(7)
        return VStack(alignment: .leading) {
            Text("Last 7 days")
                .font(.headline)
            HStack(spacing: 12) {
                ForEach(arr, id: \.date) { item in
                    VStack {
                        Button(action: {
                            vm.toggleCompletion(for: item.date)
                        }) {
                            Image(systemName: item.completed ? "checkmark.circle.fill" : "circle")
                                .font(.title)
                        }
                        Text(shortDayString(item.date))
                            .font(.caption2)
                    }
                }
            }
        }
    }

    private func shortDayString(_ date: Date) -> String {
        let df = DateFormatter()
        df.dateFormat = "E"
        return df.string(from: date)
    }

    private var statsView: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                VStack(alignment: .leading) {
                    Text("Current streak")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(vm.currentStreak()) days")
                        .font(.title2)
                        .bold()
                }
                Spacer()
                VStack(alignment: .leading) {
                    Text("Total completions")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(vm.completionsCount())")
                        .font(.title2)
                        .bold()
                }
            }
        }
    }
}
