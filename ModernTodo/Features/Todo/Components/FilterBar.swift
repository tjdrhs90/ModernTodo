//
//  FilterBar.swift
//  ModernTodo
//
//  Created by ssg on 8/12/25.
//

import SwiftUI

struct FilterBar: View {
    @Binding var store: TodoStore
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                Toggle(isOn: $store.showCompletedOnly) {
                    Label("완료만", systemImage: "checkmark.circle.fill")
                        .labelStyle(.iconOnly)
                }
                .toggleStyle(.button)
                .buttonStyle(.bordered)
                .tint(store.showCompletedOnly ? .blue : .gray)
                
                Divider()
                    .frame(height: 20)
                
                ForEach(Todo.Priority.allCases, id: \.self) { priority in
                    Button {
                        withAnimation(.spring(response: 0.3)) {
                            store.selectedPriority = store.selectedPriority == priority ? nil : priority
                        }
                    } label: {
                        Label(priority.rawValue, systemImage: "flag.fill")
                            .labelStyle(.titleOnly)
                    }
                    .buttonStyle(.bordered)
                    .tint(store.selectedPriority == priority ? priority.color : .gray)
                }
            }
        }
    }
}
