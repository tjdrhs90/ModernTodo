//
//  TodoStore.swift
//  ModernTodo
//
//  Created by ssg on 8/12/25.
//

import SwiftUI

@Observable
final class TodoStore {
    var todos: [Todo] = []
    var searchText = ""
    var selectedPriority: Todo.Priority?
    var showCompletedOnly = false
    
    var filteredTodos: [Todo] {
        todos
            .filter { todo in
                searchText.isEmpty || todo.title.localizedCaseInsensitiveContains(searchText)
            }
            .filter { todo in
                selectedPriority == nil || todo.priority == selectedPriority
            }
            .filter { todo in
                !showCompletedOnly || todo.isCompleted
            }
            .sorted { !$0.isCompleted && $1.isCompleted }
    }
    
    var completionRate: Double {
        guard !todos.isEmpty else { return 0 }
        let completed = todos.filter { $0.isCompleted }.count
        return Double(completed) / Double(todos.count)
    }
    
    func addTodo(_ title: String, priority: Todo.Priority = .medium) {
        let todo = Todo(title: title, priority: priority)
        withAnimation(.spring(response: 0.3)) {
            todos.append(todo)
        }
        saveTodos()
    }
    
    func toggleTodo(_ todo: Todo) {
        if let index = todos.firstIndex(where: { $0.id == todo.id }) {
            withAnimation(.spring(response: 0.3)) {
                todos[index].isCompleted.toggle()
            }
            saveTodos()
        }
    }
    
    func deleteTodo(_ todo: Todo) {
        withAnimation(.spring(response: 0.3)) {
            todos.removeAll { $0.id == todo.id }
        }
        saveTodos()
    }
    
    func deleteCompleted() {
        withAnimation(.spring(response: 0.3)) {
            todos.removeAll { $0.isCompleted }
        }
        saveTodos()
    }
    
    // MARK: - Persistence
    private var documentsDirectory: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
    }
    
    private var todosURL: URL {
        documentsDirectory.appendingPathComponent("todos.json")
    }
    
    func loadTodos() {
        guard let data = try? Data(contentsOf: todosURL),
              let decoded = try? JSONDecoder().decode([Todo].self, from: data) else {
            // 샘플 데이터
            todos = [
                Todo(title: "SwiftUI 공부하기", priority: .high),
                Todo(title: "운동 30분", priority: .medium),
                Todo(title: "책 읽기", priority: .low)
            ]
            return
        }
        todos = decoded
    }
    
    private func saveTodos() {
        if let encoded = try? JSONEncoder().encode(todos) {
            try? encoded.write(to: todosURL)
        }
    }
}
