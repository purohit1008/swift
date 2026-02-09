import SwiftUI

@main
struct FirstAidCompanionApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                EmergencyView()
                    .tabItem {
                        Label("Emergency", systemImage: "exclamationmark.triangle.fill")
                    }
                
                ProceduresView()
                    .tabItem {
                        Label("Procedures", systemImage: "list.bullet.clipboard.fill")
                    }
                
                CPRView()
                    .tabItem {
                        Label("CPR Practice", systemImage: "heart.fill")
                    }
                
                ChecklistView()
                    .tabItem {
                        Label("Checklist", systemImage: "checklist")
                    }
                
                MedicalView()
                    .tabItem {
                        Label("Medical ID", systemImage: "person.text.rectangle.fill")
                    }
            }
            .accentColor(.red)
        }
    }
}

// MARK: - Emergency View
struct EmergencyView: View {
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 25) {
                    // Header
                    VStack {
                        Image(systemName: "cross.case.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.red)
                        
                        Text("First Aid Companion")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        Text("Emergency help when you need it most")
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 40)
                    
                    // Emergency Button
                    Button(action: {}) {
                        HStack {
                            Image(systemName: "phone.fill")
                                .font(.title2)
                            Text("Emergency Call")
                                .fontWeight(.bold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(15)
                    }
                    .padding(.horizontal)
                    
                    // Quick Guides
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Quick Emergency Guides")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        GuideCard(icon: "person.fill", title: "Choking", color: .red)
                        GuideCard(icon: "drop.fill", title: "Bleeding", color: .red)
                        GuideCard(icon: "heart.fill", title: "CPR", color: .red)
                        GuideCard(icon: "allergens.fill", title: "Allergic Reaction", color: .red)
                    }
                    .padding(.horizontal)
                    
                    // Safety Tips
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Safety First")
                            .font(.headline)
                        
                        TipRow(text: "1. Stay calm and assess the situation")
                        TipRow(text: "2. Call for help immediately")
                        TipRow(text: "3. Protect yourself first")
                        TipRow(text: "4. Follow proper procedures")
                    }
                    .padding()
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(12)
                    .padding(.horizontal)
                }
                .padding(.bottom, 30)
            }
            .navigationBarHidden(true)
        }
    }
}

struct GuideCard: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)
                .frame(width: 50, height: 50)
                .background(color.opacity(0.1))
                .cornerRadius(10)
            
            Text(title)
                .font(.headline)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 2)
    }
}

struct TipRow: View {
    let text: String
    
    var body: some View {
        HStack(alignment: .top) {
            Circle()
                .fill(Color.blue)
                .frame(width: 8, height: 8)
                .padding(.top, 6)
            
            Text(text)
            
            Spacer()
        }
    }
}

// MARK: - Procedures View
struct ProceduresView: View {
    var body: some View {
        NavigationView {
            List {
                Section(header: Text("Life-Threatening")) {
                    ProcedureRow(icon: "person.fill", title: "Choking", emergency: true)
                    ProcedureRow(icon: "drop.fill", title: "Severe Bleeding", emergency: true)
                    ProcedureRow(icon: "heart.fill", title: "CPR", emergency: true)
                    ProcedureRow(icon: "allergens.fill", title: "Anaphylaxis", emergency: true)
                }
                
                Section(header: Text("Common Injuries")) {
                    ProcedureRow(icon: "flame.fill", title: "Burns", emergency: false)
                    ProcedureRow(icon: "figure.walk", title: "Sprains", emergency: false)
                    ProcedureRow(icon: "bolt.fill", title: "Electric Shock", emergency: false)
                    ProcedureRow(icon: "thermometer", title: "Fever", emergency: false)
                }
                
                Section(header: Text("Environmental")) {
                    ProcedureRow(icon: "sun.max.fill", title: "Heat Stroke", emergency: false)
                    ProcedureRow(icon: "snowflake", title: "Hypothermia", emergency: false)
                    ProcedureRow(icon: "bolt.fill", title: "Lightning Strike", emergency: false)
                }
            }
            .navigationTitle("First Aid Procedures")
        }
    }
}

struct ProcedureRow: View {
    let icon: String
    let title: String
    let emergency: Bool
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(emergency ? .red : .blue)
                .frame(width: 30)
            
            Text(title)
            
            Spacer()
            
            if emergency {
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundColor(.red)
            }
        }
        .padding(.vertical, 4)
    }
}

// MARK: - CPR Practice View
struct CPRView: View {
    @State private var bpm = 100
    @State private var isPlaying = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 30) {
                    // Header
                    VStack {
                        Image(systemName: "heart.fill")
                            .font(.system(size: 70))
                            .foregroundColor(.red)
                        
                        Text("CPR Practice")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        Text("Learn the lifesaving rhythm")
                            .foregroundColor(.gray)
                    }
                    .padding(.top, 30)
                    
                    // Visual Metronome
                    ZStack {
                        Circle()
                            .stroke(Color.gray.opacity(0.3), lineWidth: 4)
                            .frame(width: 220, height: 220)
                        
                        Circle()
                            .fill(Color.red)
                            .frame(width: 100, height: 100)
                            .scaleEffect(isPlaying ? 1.2 : 1.0)
                            .animation(
                                isPlaying ? Animation.easeInOut(duration: 60.0/Double(bpm)).repeatForever(autoreverses: true) : .default,
                                value: isPlaying
                            )
                        
                        Text("\(bpm)")
                            .font(.system(size: 50, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text("BPM")
                            .font(.headline)
                            .foregroundColor(.white)
                            .offset(y: 35)
                    }
                    
                    // Controls
                    VStack(spacing: 20) {
                        VStack {
                            Text("Adjust Speed")
                                .font(.headline)
                            
                            HStack {
                                Text("80")
                                    .foregroundColor(.gray)
                                
                                Slider(value: Binding(
                                    get: { Double(bpm) },
                                    set: { bpm = Int($0) }
                                ), in: 80...140)
                                .accentColor(.red)
                                
                                Text("140")
                                    .foregroundColor(.gray)
                            }
                            
                            Text("Current: \(bpm) BPM")
                                .font(.headline)
                                .foregroundColor(bpm >= 100 && bpm <= 120 ? .green : .orange)
                        }
                        
                        Button(action: {
                            isPlaying.toggle()
                        }) {
                            HStack {
                                Image(systemName: isPlaying ? "pause.circle.fill" : "play.circle.fill")
                                    .font(.title2)
                                Text(isPlaying ? "Stop Practice" : "Start Practice")
                                    .fontWeight(.bold)
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(isPlaying ? Color.orange : Color.green)
                            .foregroundColor(.white)
                            .cornerRadius(15)
                        }
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(15)
                    .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 2)
                    .padding(.horizontal)
                    
                    // Instructions
                    VStack(alignment: .leading, spacing: 15) {
                        Text("How to Perform CPR")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        InstructionStep(number: 1, text: "Check for responsiveness")
                        InstructionStep(number: 2, text: "Call emergency services")
                        InstructionStep(number: 3, text: "Place hands on chest center")
                        InstructionStep(number: 4, text: "Push hard and fast (2 inches)")
                        InstructionStep(number: 5, text: "Give 2 breaths after 30 compressions")
                        InstructionStep(number: 6, text: "Continue until help arrives")
                    }
                    .padding()
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(15)
                    .padding(.horizontal)
                }
                .padding(.bottom, 30)
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct InstructionStep: View {
    let number: Int
    let text: String
    
    var body: some View {
        HStack(alignment: .top) {
            Text("\(number).")
                .font(.headline)
                .foregroundColor(.blue)
                .frame(width: 30)
            
            Text(text)
            
            Spacer()
        }
    }
}

// MARK: - Checklist View
struct ChecklistView: View {
    @State private var items = [
        ("Adhesive bandages", false),
        ("Sterile gauze pads", false),
        ("Medical tape", false),
        ("Antiseptic wipes", false),
        ("Scissors", false),
        ("Tweezers", false),
        ("Disposable gloves", false),
        ("Digital thermometer", false),
        ("Instant cold pack", false),
        ("Emergency blanket", false),
        ("CPR face shield", false),
        ("First aid manual", false)
    ]
    
    var completedCount: Int {
        items.filter { $0.1 }.count
    }
    
    var body: some View {
        NavigationView {
            VStack {
                // Progress
                VStack {
                    Text("First Aid Kit Checklist")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("\(completedCount)/\(items.count) items")
                        .font(.headline)
                        .foregroundColor(.blue)
                    
                    ProgressView(value: Double(completedCount), total: Double(items.count))
                        .progressViewStyle(LinearProgressViewStyle(tint: .green))
                        .frame(height: 8)
                        .padding(.horizontal)
                }
                .padding()
                .background(Color.white)
                .cornerRadius(12)
                .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 2)
                .padding(.horizontal)
                .padding(.top)
                
                // Checklist
                List {
                    ForEach(Array(items.enumerated()), id: \.offset) { index, item in
                        HStack {
                            Button(action: {
                                items[index].1.toggle()
                            }) {
                                HStack {
                                    Image(systemName: item.1 ? "checkmark.circle.fill" : "circle")
                                        .foregroundColor(item.1 ? .green : .gray)
                                        .font(.title2)
                                    
                                    Text(item.0)
                                        .strikethrough(item.1)
                                        .foregroundColor(item.1 ? .gray : .primary)
                                    
                                    Spacer()
                                }
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                }
                .listStyle(InsetGroupedListStyle())
            }
            .navigationTitle("Your First Aid Kit")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Reset") {
                        items = items.map { ($0.0, false) }
                    }
                    .foregroundColor(.red)
                }
            }
        }
    }
}

// MARK: - Medical ID View
struct MedicalView: View {
    @AppStorage("medicalName") private var name = ""
    @AppStorage("medicalAge") private var age = ""
    @AppStorage("medicalBlood") private var bloodType = "Unknown"
    @AppStorage("medicalAllergies") private var allergies = ""
    @AppStorage("medicalContact") private var contact = ""
    
    let bloodTypes = ["Unknown", "A+", "A-", "B+", "B-", "AB+", "AB-", "O+", "O-"]
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Personal Information")) {
                    TextField("Full Name", text: $name)
                    TextField("Age", text: $age)
                    
                    Picker("Blood Type", selection: $bloodType) {
                        ForEach(bloodTypes, id: \.self) { type in
                            Text(type)
                        }
                    }
                }
                
                Section(header: Text("Medical Details")) {
                    TextField("Allergies (if any)", text: $allergies)
                }
                
                Section(header: Text("Emergency Contact")) {
                    TextField("Contact Name & Number", text: $contact)
                }
                
                Section {
                    Button(action: {
                        // Save action
                    }) {
                        HStack {
                            Spacer()
                            Text("Save Information")
                                .fontWeight(.bold)
                            Spacer()
                        }
                    }
                    .listRowBackground(Color.blue)
                }
                .foregroundColor(.white)
                
                Section(header: Text("Important Note")) {
                    Text("This information is stored locally on your device and is accessible offline in emergencies.")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
            .navigationTitle("Medical ID")
        }
    }
}
