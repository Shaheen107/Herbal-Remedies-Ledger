import SwiftUI

struct ContentView: View {
    // Managers for each tab
    @StateObject private var plantManager      = PlantManager()
    @StateObject private var remedyManager     = RemedyManager()
    @StateObject private var culturalManager   = CulturalNoteManager()
    @StateObject private var safetyManager     = SafetyManager()
    
    var body: some View {
        TabView {
            // 1️⃣ Plants
            PlantListView()
                .environmentObject(plantManager)
                .tabItem {
                    Image(systemName: "leaf.fill")
                    Text("Plants")
                }
            
            // 2️⃣ Remedies
            RemedyListView()
                .environmentObject(remedyManager)
                .tabItem {
                    Image(systemName: "cross.case.fill")
                    Text("Remedies")
                }
            
            // 3️⃣ Cultural Notes
            CulturalNoteListView()
                .environmentObject(culturalManager)
                .tabItem {
                    Image(systemName: "book.pages.fill")
                    Text("Cultural")
                }
            
            // 4️⃣ Safety
            SafetyListView()
                .environmentObject(safetyManager)
                .tabItem {
                    Image(systemName: "exclamationmark.triangle.fill")
                    Text("Safety")
                }
        }
    }
}
