//
//  MainView.swift
//  TaskTick
//
//  Created by Work on 17/04/2024.
//

import SwiftUI

struct MainView: View {
    @State private var newTodoTitle = ""
    @State private var newTodoDuration = 0
    @State private var newTodoPriority = Priority.medium
    @State private var newTodoDueDate = Date()
    @State private var showingAlert = false
    @ObservedObject var viewModel = TodoViewModel()
    
    var body: some View {
        VStack(alignment: .leading) {
            NavigationBarTitleView()
                .padding()
            
            List {
                Section(header: Text("Add new task")) {
                    TextField("Enter task name", text: $newTodoTitle)
                    Stepper("Duration (minutes): \(newTodoDuration)", value: $newTodoDuration, in: 0...1440)
                    Picker("Priority", selection: $newTodoPriority) {
                        ForEach(Priority.allCases, id: \.self) { priority in
                            Text(priority.rawValue).tag(priority)
                        }
                    }
                    DatePicker("Due Date", selection: $newTodoDueDate, displayedComponents: .date)
                    Button("Add") {
                        if newTodoTitle.trimmingCharacters(in: .whitespaces).isEmpty {
                            showingAlert = true
                            viewModel.errorType = 0
                        }
                        else if newTodoDuration <= 0 {
                            showingAlert = true
                            viewModel.errorType = 1
                        }
                        else if newTodoDueDate < Date() {
                            showingAlert = true
                            viewModel.errorType = 2
                        }
                        else {
                            viewModel.addItem(title: newTodoTitle, duration: newTodoDuration, priority: newTodoPriority, dueDate: newTodoDueDate)
                            resetFields()
                        }
                    }
                }
                
                Section(header: Text("To-Do List")) {
                    ForEach(viewModel.items) { item in
                        HStack {
                            completionIndicator(item: item)
                            VStack(alignment: .leading) {
                                Text(item.title)
                                    .strikethrough(item.isCompleted, color: .green)
                                Text("Duration: \(item.duration) min")
                                    .strikethrough(item.isCompleted, color: .green)
                                Text("Priority: \(item.priority.rawValue)")
                                    .strikethrough(item.isCompleted, color: .green)
                                Text("Due on \(item.dueDate, formatter: dateFormatter)")
                                    .strikethrough(item.isCompleted, color: .green)
                            }
                        }
                    }
                    .onDelete(perform: viewModel.deleteItem)
                }
            }
            .alert(isPresented: $showingAlert) {
                Alert(title: Text("Error"), message: Text(viewModel.returnErrorMessage()), dismissButton: .default(Text("OK")))
            }
        }
        .background(.ultraThinMaterial)
    }
    
    
    @ViewBuilder
    private func completionIndicator(item: TodoItem) -> some View {
        Circle()
            .stroke(lineWidth: 2)
            .background(item.isCompleted ? Circle().fill(Color.green) : Circle().fill(Color.clear))
            .frame(width: 20, height: 20)
            .onTapGesture {
                viewModel.toggleComplete(item: item)
            }
    }
    
    private struct NavigationBarTitleView: View {
        var body: some View {
            HStack {
                Image("AppImage")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 48, height: 48)
                Text("TaskTick")
                    .font(.title)
                    .fontWeight(.bold)
            }
        }
    }
    
    private func resetFields() {
        newTodoTitle = ""
        newTodoDuration = 0
        newTodoPriority = .medium
        newTodoDueDate = Date()
    }
    
    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter
    }
    
    private func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}

#Preview {
    MainView()
}
