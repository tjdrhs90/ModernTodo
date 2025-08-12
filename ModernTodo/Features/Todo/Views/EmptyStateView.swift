//
//  EmptyStateView.swift
//  ModernTodo
//
//  Created by ssg on 8/12/25.
//

import SwiftUI

struct EmptyStateView: View {
    var body: some View {
        ContentUnavailableView {
            Label("할 일이 없습니다", systemImage: "checklist")
        } description: {
            Text("+ 버튼을 눌러 새로운 할 일을 추가해보세요")
        }
    }
}

#Preview {
    EmptyStateView()
}
