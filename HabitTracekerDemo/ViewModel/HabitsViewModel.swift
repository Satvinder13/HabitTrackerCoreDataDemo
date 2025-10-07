//
//  HabitsViewModel.swift
//  HabitTracekerDemo
//
//  Created by Paras Technologies on 06/10/25.
//


import Foundation
import CoreData
import Combine

class HabitsViewModel: ObservableObject {
    @Published var habits: [Habit] = []
    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext = PersistenceController.shared.container.viewContext) {
        self.context = context
        fetchHabits()
    }

    func fetchHabits() {
        do {
            habits = try context.fetch(Habit.fetchAllRequest())
        } catch {
            print("Fetch habits error: \(error)")
            habits = []
        }
    }

    func addHabit(title: String, goal: String?) {
        let habit = Habit(context: context)
        habit.id = UUID()
        habit.title = title
        habit.goal = goal
        habit.createdAt = Date()
        saveAndRefresh()
    }

    func deleteHabit(_ habit: Habit) {
        context.delete(habit)
        saveAndRefresh()
    }

    func updateHabit(_ habit: Habit, title: String, goal: String?) {
        habit.title = title
        habit.goal = goal
        saveAndRefresh()
    }

    private func saveAndRefresh() {
        do {
            try context.save()
            fetchHabits()
        } catch {
            print("Save habit error: \(error)")
        }
    }
}
