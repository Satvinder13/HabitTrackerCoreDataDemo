//
//  HabitTracekerDemoApp.swift
//  HabitTracekerDemo
//
//  Created by Paras Technologies on 06/10/25.
//

import SwiftUI

@main
struct HabitTracekerDemoApp: App {
    let persistenceController = PersistenceController.shared

        var body: some Scene {
            WindowGroup {
                HabitsListView()
                    .environment(\.managedObjectContext, persistenceController.container.viewContext)
            }
        }
}
