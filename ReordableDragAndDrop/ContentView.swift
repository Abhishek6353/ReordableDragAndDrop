//
//  ContentView.swift
//  ReordableDragAndDrop
//
//  Created by Abhishek on 26/11/25.
//

import SwiftUI

// MARK: - Model
struct ReminderList: Identifiable, Hashable {
    let id = UUID()
    var name: String
    var count: Int
    var color: Color
    var systemImage: String
}

// MARK: - View
struct ContentView: View {
    @State private var lists: [ReminderList] = [
        .init(name: "Food",            count: 2, color: .red,    systemImage: "fork.knife.circle.fill"),
        .init(name: "Reminders",       count: 3, color: .orange, systemImage: "list.bullet.circle.fill"),
        .init(name: "Notes",           count: 0, color: .blue,   systemImage: "list.bullet.circle.fill"),
        .init(name: "Projects",        count: 0, color: .blue,   systemImage: "list.bullet.circle.fill"),
        .init(name: "Shopping",        count: 0, color: .blue,   systemImage: "list.bullet.circle.fill"),
        .init(name: "Kids",            count: 0, color: .green,  systemImage: "list.bullet.circle.fill"),
        .init(name: "Recently Deleted",count: 1, color: .gray,   systemImage: "trash.circle.fill")
    ]

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(lists) { item in
                        row(for: item)
                    }
                    .onMove(perform: move)
                } header: {
                    Text("My Lists")
                        .font(.title3.bold())
                        .textCase(nil)
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("My Lists")
            .toolbar { EditButton() }
        }
    }

    // MARK: - Row
    @ViewBuilder
    private func row(for item: ReminderList) -> some View {
        HStack(spacing: 12) {
            rowIcon(color: item.color, systemImage: item.systemImage)

            VStack(alignment: .leading, spacing: 4) {
                Text(item.name)
                    .font(.body)
                    .foregroundStyle(.primary)
                Divider().opacity(0)
            }

            Spacer()

            Text("\(item.count)")
                .foregroundStyle(.secondary)
            Image(systemName: "chevron.right")
                .font(.footnote)
                .foregroundStyle(.tertiary)
        }
        .padding(.vertical, 6)
        .contentShape(Rectangle())
    }

    private func rowIcon(color: Color, systemImage: String) -> some View {
        ZStack {
            Circle()
                .fill(color.gradient)
                .frame(width: 30, height: 30)
            Image(systemName: systemImage)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(.white)
        }
        .accessibilityHidden(true)
    }

    // MARK: - Reordering logic
    private func move(from source: IndexSet, to destination: Int) {
        withAnimation(.spring(response: 0.25, dampingFraction: 0.9)) {
            lists.move(fromOffsets: source, toOffset: destination)
        }
    }
}

#Preview {
    ContentView()
}
