//
//  ContentView.swift
//  ModernTodo
//
//  Created by ssg on 8/12/25.
//

import SwiftUI

struct ContentView: View {
    @State private var store = TodoStore()
    @State private var showAddSheet = false
    @State private var newTodoTitle = ""
    @State private var newTodoPriority: Todo.Priority = .medium
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Background gradient
                LinearGradient(
                    colors: [Color.blue.opacity(0.1), Color.purple.opacity(0.1)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Stats Card
                    StatsCard(store: store)
                        .padding()
                    
                    // Filter Bar
                    FilterBar(store: $store)
                        .padding(.horizontal)
                        .padding(.bottom, 8)
                    
                    // Todo List
                    if store.filteredTodos.isEmpty {
                        EmptyStateView()
                    } else {
                        List {
                            ForEach(store.filteredTodos) { todo in
                                TodoRow(todo: todo, store: store)
                                    .listRowBackground(Color.clear)
                                    .listRowSeparator(.hidden)
                            }
                        }
                        .listStyle(.plain)
                        .scrollContentBackground(.hidden)
                    }
                }
            }
            .navigationTitle("할 일 목록")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAddSheet = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                            .symbolRenderingMode(.hierarchical)
                    }
                }
                
                ToolbarItem(placement: .topBarLeading) {
                    if store.todos.contains(where: { $0.isCompleted }) {
                        Button {
                            store.deleteCompleted()
                        } label: {
                            Label("완료 항목 삭제", systemImage: "trash")
                                .labelStyle(.iconOnly)
                        }
                    }
                }
            }
            .searchable(text: $store.searchText, prompt: "할 일 검색")
            .sheet(isPresented: $showAddSheet) {
                AddTodoSheet(
                    title: $newTodoTitle,
                    priority: $newTodoPriority,
                    onAdd: {
                        if !newTodoTitle.isEmpty {
                            store.addTodo(newTodoTitle, priority: newTodoPriority)
                            newTodoTitle = ""
                            newTodoPriority = .medium
                            showAddSheet = false
                        }
                    }
                )
                .presentationDetents([.medium])
                .presentationDragIndicator(.visible)
            }
        }
        .task {
            store.loadTodos()
        }
    }
}

#Preview {
    ContentView()
}
