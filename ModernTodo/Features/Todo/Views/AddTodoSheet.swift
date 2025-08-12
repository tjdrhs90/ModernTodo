//
//  AddTodoSheet.swift
//  ModernTodo
//
//  Created by ssg on 8/12/25.
//

import SwiftUI

struct AddTodoSheet: View {
    @Binding var title: String
    @Binding var priority: Todo.Priority
    let onAdd: () -> Void
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                TextField("새로운 할 일", text: $title)
                    .textFieldStyle(.roundedBorder)
                    .font(.title3)
                
                Picker("우선순위", selection: $priority) {
                    ForEach(Todo.Priority.allCases, id: \.self) { priority in
                        Label(priority.rawValue, systemImage: "flag.fill")
                            .tag(priority)
                    }
                }
                .pickerStyle(.segmented)
                
                Spacer()
            }
            .padding()
            .navigationTitle("할 일 추가")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("취소") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button("추가") {
                        onAdd()
                    }
                    .fontWeight(.semibold)
                    .disabled(title.isEmpty)
                }
            }
        }
    }
}
