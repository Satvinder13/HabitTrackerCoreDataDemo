//
//  ContentView.swift
//  HabitTracekerDemo
//
//  Created by Paras Technologies on 06/10/25.
//

import SwiftUI

struct HabitsListView: View {
    @Environment(\.managedObjectContext) private var context
    @StateObject private var vm: HabitsViewModel
    @State private var showAdd = false

    init() {
        _vm = StateObject(wrappedValue: HabitsViewModel())
    }

    var body: some View {
        NavigationView {
            List {
                ForEach(vm.habits, id: \.id) { habit in
                    NavigationLink(destination: HabitDetailView(habit: habit)) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text(habit.title ?? "Untitled")
                                    .font(.headline)
                                if let goal = habit.goal, !goal.isEmpty {
                                    Text(goal)
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                }
                            }
                            Spacer()
                            VStack(alignment: .trailing) {
                                Text("\(HabitDetailViewModel(habit: habit).currentStreak())")
                                    .font(.title3)
                                    .bold()
                                Text("streak")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .padding(.vertical, 6)
                    }
                }
                .onDelete(perform: delete)
            }
            .navigationTitle("Habits")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    EditButton()
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showAdd.toggle() }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAdd) {
                AddHabitView { title, goal in
                    vm.addHabit(title: title, goal: goal)
                    showAdd = false
                }
            }
            .onAppear {
                vm.fetchHabits()
            }
        }
    }

    private func delete(at offsets: IndexSet) {
        offsets.forEach { i in
            let habit = vm.habits[i]
            vm.deleteHabit(habit)
        }
    }
}
