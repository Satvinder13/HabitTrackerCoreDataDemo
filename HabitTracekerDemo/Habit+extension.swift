//
//  Habit+extension.swift
//  HabitTracekerDemo
//
//  Created by Paras Technologies on 06/10/25.
//

import Foundation
import CoreData

extension Habit {
    static func fetchAllRequest() -> NSFetchRequest<Habit> {
        let request: NSFetchRequest<Habit> = Habit.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(key: "createdAt", ascending: false)]
        return request
    }

    var logsArray: [HabitLog] {
        let set = logs as? Set<HabitLog> ?? []
        return set.sorted { ($0.date ?? Date()) > ($1.date ?? Date()) }
    }

    func log(for date: Date, context: NSManagedObjectContext) -> HabitLog? {
        let start = Date.startOfDay(date)
        return logsArray.first { Calendar.current.isDate($0.date ?? Date(), inSameDayAs: start) }
    }
}

extension HabitLog {
    static func make(in context: NSManagedObjectContext, date: Date, completed: Bool, habit: Habit) -> HabitLog {
        let log = HabitLog(context: context)
        log.id = UUID()
        log.date = Date.startOfDay(date)
        log.completed = completed
        log.habit = habit
        return log
    }
}
