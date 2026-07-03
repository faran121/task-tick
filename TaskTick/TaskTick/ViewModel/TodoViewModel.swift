//
//  TodoViewModel.swift
//  TaskTick
//
//  Created by Work on 17/04/2024.
//
import SwiftUI

class TodoViewModel: ObservableObject {
    @Published var items: [TodoItem] = []
    var errorType: Int = 0

    func addItem(title: String, duration: Int, priority: Priority, dueDate: Date) {
        let newItem = TodoItem(title: title, isCompleted: false, duration: duration, priority: priority, dueDate: dueDate)
        items.append(newItem)
    }
    
    func toggleComplete(item: TodoItem) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index].isCompleted.toggle()
        }
    }

    func deleteItem(indexSet: IndexSet) {
        items.remove(atOffsets: indexSet)
    }
    
    func returnErrorMessage() -> String {
        switch errorType {
        case 0:
            return "Task name cannot be empty"
        case 1:
            return "Task duration should be greater than 0"
        case 2:
            return "Past dates are not allowed for due date"
        default:
            return "Please review the entered data and try again."
        }
    }
}
