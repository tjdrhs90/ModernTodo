//
//  StatsCard.swift
//  ModernTodo
//
//  Created by ssg on 8/12/25.
//

import SwiftUI

struct StatsCard: View {
    let store: TodoStore
    
    var body: some View {
        VStack(spacing: 12) {
            HStack {
                VStack(alignment: .leading) {
                    Text("오늘의 진행률")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Text("\(Int(store.completionRate * 100))%")
                        .font(.largeTitle.bold())
                        .contentTransition(.numericText())
                }
                
                Spacer()
                
                CircularProgressView(progress: store.completionRate)
                    .frame(width: 60, height: 60)
            }
            
            HStack(spacing: 20) {
                StatItem(
                    icon: "checkmark.circle",
                    value: "\(store.todos.filter { $0.isCompleted }.count)",
                    label: "완료"
                )
                StatItem(
                    icon: "circle",
                    value: "\(store.todos.filter { !$0.isCompleted }.count)",
                    label: "대기"
                )
                StatItem(
                    icon: "list.bullet",
                    value: "\(store.todos.count)",
                    label: "전체"
                )
            }
        }
        .padding()
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
}
