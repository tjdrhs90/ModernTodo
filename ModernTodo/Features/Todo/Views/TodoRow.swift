//
//  TodoRow.swift
//  ModernTodo
//
//  Created by ssg on 8/12/25.
//

import SwiftUI

struct TodoRow: View {
    let todo: Todo
    let store: TodoStore
    @State private var isPressed = false
    
    var body: some View {
        HStack(spacing: 12) {
            Button {
                store.toggleTodo(todo)
            } label: {
                Image(systemName: todo.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundStyle(todo.isCompleted ? .green : .gray)
                    .symbolEffect(.bounce, value: todo.isCompleted)
            }
            .buttonStyle(.plain)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(todo.title)
                    .strikethrough(todo.isCompleted)
                    .foregroundStyle(todo.isCompleted ? .secondary : .primary)
                
                HStack(spacing: 8) {
                    Label(todo.priority.rawValue, systemImage: "flag.fill")
                        .labelStyle(.titleAndIcon)
                        .font(.caption)
                        .foregroundStyle(todo.priority.color)
                    
                    Text(todo.createdAt, style: .time)
                        .font(.caption2)
                        .foregroundStyle(.tertiary)
                }
            }
            
            Spacer()
            
            Button {
                store.deleteTodo(todo)
            } label: {
                Image(systemName: "xmark.circle.fill")
                    .foregroundStyle(.red.opacity(0.6))
                    .symbolEffect(.pulse)
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 12)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(.regularMaterial)
                .shadow(color: .black.opacity(0.05), radius: 2, y: 1)
        )
        .scaleEffect(isPressed ? 0.98 : 1)
        .onTapGesture {
            withAnimation(.spring(response: 0.3)) {
                isPressed = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                isPressed = false
            }
        }
    }
}
