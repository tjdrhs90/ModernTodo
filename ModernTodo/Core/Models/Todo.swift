//
//  Todo.swift
//  ModernTodo
//
//  Created by ssg on 8/12/25.
//

import SwiftUI

struct Todo: Identifiable, Codable {
    var id = UUID()
    var title: String
    var isCompleted: Bool = false
    var priority: Priority = .medium
    var createdAt = Date()
    
    enum Priority: String, CaseIterable, Codable {
        case low = "낮음"
        case medium = "보통"
        case high = "높음"
        
        var color: Color {
            switch self {
            case .low: .gray
            case .medium: .blue
            case .high: .red
            }
        }
    }
}
