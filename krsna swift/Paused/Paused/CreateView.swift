import SwiftUI
import SwiftData

struct CreateView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) var dismiss
    
    @State private var title = ""
    @State private var topic = ""
    @State private var selectedStatus = "Stuck"
    @State private var selectedMood = "☕️"
    
    let statuses = ["Stuck", "Cruising", "Done"]
    let moods = ["☕️", "🤯", "🚀", "💡", "😴"]

    var body: some View {
        NavigationStack {
            Form {
                Section("Project Basics") {
                    TextField("Project Name", text: $title)
                    TextField("Where did you stop?", text: $topic)
                }
                
                Section("Current Vibe") {
                    Picker("Status", selection: $selectedStatus) {
                        ForEach(statuses, id: \.self) { Text($0) }
                    }
                    .pickerStyle(.segmented)
                    
                    Picker("Mood", selection: $selectedMood) {
                        ForEach(moods, id: \.self) { Text($0) }
                    }
                }
            }
            .navigationTitle("New Pause")
            .toolbar {
                Button("Save") {
                    let newPause = Pause(title: title, topic: topic, status: selectedStatus, mood: selectedMood)
                    modelContext.insert(newPause)
                    
                    // This is the secret fix:
                    try? modelContext.save()
                    
                    dismiss()
                }
                .disabled(title.isEmpty)
            }
        }
    }
}
