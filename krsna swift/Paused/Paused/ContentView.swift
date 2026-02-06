import SwiftUI
import SwiftData

struct ContentView: View {
    // 1. Database Connection
    @Environment(\.modelContext) private var modelContext
    
    // 2. Fetching Offline History (Sorted by newest first)
    @Query(sort: \Pause.timestamp, order: .reverse) private var pauses: [Pause]
    
    @State private var showingCreate = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Background color for a clean iOS look
                Color(uiColor: .systemGroupedBackground).ignoresSafeArea()
                
                if pauses.isEmpty {
                    // Empty State if no history exists
                    ContentUnavailableView {
                        Label("No History", systemImage: "cup.and.saucer.fill")
                    } description: {
                        Text("Your paused projects will appear here.")
                    } actions: {
                        Button("Create First Pause") {
                            showingCreate = true
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.brown)
                    }
                } else {
                    // 3. THE HISTORY LIST
                    List {
                        ForEach(pauses) { pause in
                            HStack(spacing: 15) {
                                // Display Mood Emoji
                                Text(pause.mood)
                                    .font(.system(size: 30))
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(pause.title)
                                        .font(.headline)
                                    
                                    Text(pause.topic)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                    
                                    // Status Badge (Red for Stuck, Green for others)
                                    Text(pause.status)
                                        .font(.caption2).bold()
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 2)
                                        .background(pause.status == "Stuck" ? .red.opacity(0.1) : .green.opacity(0.1))
                                        .foregroundStyle(pause.status == "Stuck" ? .red : .green)
                                        .clipShape(Capsule())
                                }
                                
                                Spacer()
                                
                                // Date of Pause
                                Text(pause.timestamp, style: .date)
                                    .font(.caption2)
                                    .foregroundStyle(.secondary)
                            }
                            .padding(.vertical, 4)
                        }
                        .onDelete(perform: deletePauses) // Slide to delete feature
                    }
                    // 4. THE REFRESH FIX: This forces the screen to update instantly when data changes
                    .animation(.default, value: pauses)
                }
            }
            .navigationTitle("History")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: { showingCreate = true }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title3)
                            .foregroundStyle(.brown)
                    }
                }
            }
            .sheet(isPresented: $showingCreate) {
                CreateView()
            }
        }
    }
    
    // Helper function for deletion
    private func deletePauses(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(pauses[index])
            }
            // Ensure the deletion is saved to the device disk
            try? modelContext.save()
        }
    }
}
