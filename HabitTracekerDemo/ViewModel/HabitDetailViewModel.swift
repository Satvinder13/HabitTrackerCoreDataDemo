import Foundation
import CoreData

class HabitDetailViewModel: ObservableObject {
    @Published private(set) var habit: Habit
    private let context: NSManagedObjectContext

    init(habit: Habit, context: NSManagedObjectContext = PersistenceController.shared.container.viewContext) {
        self.habit = habit
        self.context = context
    }

    // MARK: - Logs handling
    func isCompleted(on date: Date) -> Bool {
        habit.log(for: date, context: context)?.completed ?? false
    }

    func toggleCompletion(for date: Date) {
        let start = Date.startOfDay(date)
        if let existing = habit.log(for: start, context: context) {
            existing.completed.toggle()
        } else {
            _ = HabitLog.make(in: context, date: start, completed: true, habit: habit)
        }
        save()
    }

    func completionsCount() -> Int {
        habit.logsArray.filter { $0.completed }.count
    }

    // Calculate current streak: consecutive days ending today where completed == true
    func currentStreak() -> Int {
        var streak = 0
        var day = Date.startOfDay(Date())
        while true {
            let log = habit.log(for: day, context: context)
            if log?.completed == true {
                streak += 1
                day = Calendar.current.date(byAdding: .day, value: -1, to: day)!
            } else {
                break
            }
        }
        return streak
    }

    func lastNDaysStatus(_ n: Int) -> [(date: Date, completed: Bool)] {
        (0..<n).map { offset in
            let date = Date.startOfDay(Date().addingDays(-offset))
            return (date, habit.log(for: date, context: context)?.completed ?? false)
        }
    }

    private func save() {
        do {
            try context.save()
            // refresh the habit object
            context.refresh(habit, mergeChanges: true)
            objectWillChange.send()
        } catch {
            print("Save log error: \(error)")
        }
    }
}
