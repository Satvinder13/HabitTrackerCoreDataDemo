//
//  DateUtils.swift.swift
//  HabitTracekerDemo
//
//  Created by Paras Technologies on 06/10/25.
//

import Foundation

extension Date {
    static func startOfDay(_ date: Date = Date()) -> Date {
        Calendar.current.startOfDay(for: date)
    }

    func daysBetween(_ to: Date) -> Int {
        let start = Calendar.current.startOfDay(for: self)
        let end = Calendar.current.startOfDay(for: to)
        let comps = Calendar.current.dateComponents([.day], from: start, to: end)
        return comps.day ?? 0
    }

    func addingDays(_ days: Int) -> Date {
        Calendar.current.date(byAdding: .day, value: days, to: self) ?? self
    }
}
