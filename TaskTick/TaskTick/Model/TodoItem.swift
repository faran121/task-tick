//
//  TodoItem.swift
//  TaskTick
//
//  Created by Work on 17/04/2024.
//

import SwiftUI

struct TodoItem: Identifiable, Codable {
    var id = UUID()
    var title: String
    var isCompleted: Bool = false
    var duration: Int // Duration in minutes
    var priority: Priority
    var dueDate: Date
}

enum Priority: String, Codable, CaseIterable {
    case high = "High"
    case medium = "Medium"
    case low = "Low"
}
