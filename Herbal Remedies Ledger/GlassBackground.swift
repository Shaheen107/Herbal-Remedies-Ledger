import SwiftUI

// MARK: - Shared Components
struct OverviewCard: View {
    let title: String
    let value: String
    let subtitle: String
    let icon: String
    let gradientColors: [Color]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: icon)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(.white)
                    .frame(width: 40, height: 40)
                    .background(
                        LinearGradient(
                            colors: gradientColors,
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                Spacer()
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(value)
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                
                Text(title)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.green)
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(.white)
                .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)
        )
    }
}

struct CustomChip: View {
    let text: String
    let icon: String
    let backgroundColor: Color
    let foregroundColor: Color
    
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 10, weight: .medium))
                .foregroundColor(foregroundColor)
            
            Text(text)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(foregroundColor)
                .lineLimit(1)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(backgroundColor)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

// MARK: - Plant Views
struct PlantListView: View {
    @EnvironmentObject var appData: PlantManager
    @State private var showingAddEdit = false
    @State private var selected: PlantEntry? = nil
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Overview Section
                    PlantOverviewSection(manager: appData)
                    
                    // Plants List Section
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text("All Plants")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.primary)
                            Spacer()
                            Text("\(appData.entries.count) plants")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .padding(.horizontal, 20)
                        
                        LazyVStack(spacing: 12) {
                            ForEach(appData.entries) { entry in
                                NavigationLink(destination: AddEditPlantView(entryToEdit: entry)
                                    .environmentObject(appData)) {
                                    PlantCard(entry: entry)
                                        .contextMenu {
                                            Button(role: .destructive) {
                                                withAnimation(.spring()) {
                                                    if let index = appData.entries.firstIndex(where: { $0.id == entry.id }) {
                                                        appData.entries.remove(at: index)
                                                    }
                                                }
                                            } label: {
                                                Label("Delete", systemImage: "trash")
                                            }
                                        }
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                }
            }
            .background(
                LinearGradient(
                    colors: [Color(hex: "F8FAFC"), Color(hex: "E2E8F0")],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
            )
            .navigationTitle("Plants")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAddEdit = true }) {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [Color(hex: "1B5E20"), Color(hex: "4CAF50")],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 36, height: 36)
                            
                            Image(systemName: "plus")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.white)
                        }
                    }
                }
            }
            .sheet(isPresented: $showingAddEdit) {
                AddEditPlantView(entryToEdit: selected)
                    .environmentObject(appData)
            }
        }
    }
}

struct PlantOverviewSection: View {
    @ObservedObject var manager: PlantManager
    
    private var totalPlants: Int {
        manager.entries.count
    }
    
    private var endangered: Int {
        manager.entries.filter { $0.conservationStatus.lowercased() == "endangered" }.count
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Overview")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                Spacer()
            }
            .padding(.horizontal, 20)
            
            HStack(spacing: 16) {
                OverviewCard(
                    title: "Total Plants",
                    value: "\(totalPlants)",
                    subtitle: "+5% from last month",
                    icon: "leaf.fill",
                    gradientColors: [Color(hex: "1B5E20"), Color(hex: "4CAF50")]
                )
                
                OverviewCard(
                    title: "Endangered",
                    value: "\(endangered)",
                    subtitle: "Need Conservation",
                    icon: "exclamationmark.triangle.fill",
                    gradientColors: [Color(hex: "EF4444"), Color(hex: "FCA5A5")]
                )
            }
            .padding(.horizontal, 20)
        }
    }
}

struct PlantCard: View {
    let entry: PlantEntry
    
    private var statusColor: Color {
        switch entry.conservationStatus.lowercased() {
        case "common": return Color(hex: "10B981")
        case "rare": return Color(hex: "F59E0B")
        case "endangered": return Color(hex: "EF4444")
        default: return Color(hex: "6B7280")
        }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text(entry.commonName)
                        .font(.headline)
                        .fontWeight(.heavy)
                        .foregroundColor(.white)
                    
                    Text(entry.scientificName)
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.9))
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 6) {
                    Text(entry.partUsed)
                        .font(.headline)
                        .fontWeight(.heavy)
                        .foregroundColor(.white)
                    
                    Text(entry.regionFound)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))
                }
            }
            .padding(20)
            .background(
                LinearGradient(
                    colors: [Color(hex: "1B5E20"), Color(hex: "4CAF50")],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            
            // Content
            VStack(spacing: 16) {
                HStack(spacing: 12) {
                    CustomChip(
                        text: entry.plantFamily,
                        icon: "tree.fill",
                        backgroundColor: Color(hex: "E8F5E9"),
                        foregroundColor: Color(hex: "2E7D32")
                    )
                    
                    CustomChip(
                        text: entry.seasonality,
                        icon: "calendar",
                        backgroundColor: Color(hex: "E8F5E9"),
                        foregroundColor: Color(hex: "2E7D32")
                    )
                    
                    CustomChip(
                        text: entry.cultivationMethod,
                        icon: "leaf.arrow.circlepath",
                        backgroundColor: Color(hex: "E8F5E9"),
                        foregroundColor: Color(hex: "2E7D32")
                    )
                    
                    Spacer()
                }
                
                HStack {
                    HStack(spacing: 6) {
                        Circle()
                            .fill(statusColor)
                            .frame(width: 8, height: 8)
                        Text(entry.conservationStatus)
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(statusColor)
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 6) {
                        Image(systemName: "flask.fill")
                            .font(.caption)
                            .foregroundColor(Color(hex: "10B981"))
                        Text(entry.phytochemicals)
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(Color(hex: "10B981"))
                            .lineLimit(1)
                    }
                }
                
                Divider()
                    .background(Color(hex: "E5E7EB"))
                
                HStack {
                    HStack(spacing: 6) {
                        Image(systemName: "book.fill")
                            .font(.caption)
                            .foregroundColor(Color(hex: "6B7280"))
                        Text(entry.traditionalSystems)
                            .font(.caption)
                            .foregroundColor(Color(hex: "6B7280"))
                            .lineLimit(1)
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 6) {
                        Image(systemName: "note.text")
                            .font(.caption)
                            .foregroundColor(Color(hex: "6B7280"))
                        Text(entry.notes)
                            .font(.caption)
                            .foregroundColor(Color(hex: "6B7280"))
                            .lineLimit(1)
                    }
                }
            }
            .padding(16)
            .background(
                Color.white.opacity(0.9) // Glassmorphism effect
            )
        }
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 4)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color(hex: "E5E7EB"), lineWidth: 1)
        )
    }
}

// MARK: - Remedy Views
struct RemedyListView: View {
    @EnvironmentObject var appData: RemedyManager
    @State private var showingAddEdit = false
    @State private var selected: RemedyEntry? = nil
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Overview Section
                    RemedyOverviewSection(manager: appData)
                    
                    // Remedies List Section
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text("All Remedies")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.primary)
                            Spacer()
                            Text("\(appData.entries.count) remedies")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .padding(.horizontal, 20)
                        
                        LazyVStack(spacing: 12) {
                            ForEach(appData.entries) { entry in
                                NavigationLink(destination: AddEditRemedyView(entryToEdit: entry)
                                    .environmentObject(appData)) {
                                    RemedyCard(entry: entry)
                                        .contextMenu {
                                            Button(role: .destructive) {
                                                withAnimation(.spring()) {
                                                    if let index = appData.entries.firstIndex(where: { $0.id == entry.id }) {
                                                        appData.entries.remove(at: index)
                                                    }
                                                }
                                            } label: {
                                                Label("Delete", systemImage: "trash")
                                            }
                                        }
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                }
            }
            .background(
                LinearGradient(
                    colors: [Color(hex: "F8FAFC"), Color(hex: "E2E8F0")],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
            )
            .navigationTitle("Remedies")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAddEdit = true }) {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [Color(hex: "1E3A8A"), Color(hex: "3B82F6")],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 36, height: 36)
                            
                            Image(systemName: "plus")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.white)
                        }
                    }
                }
            }
            .sheet(isPresented: $showingAddEdit) {
                AddEditRemedyView(entryToEdit: selected)
                    .environmentObject(appData)
            }
        }
    }
}

struct RemedyOverviewSection: View {
    @ObservedObject var manager: RemedyManager
    
    private var totalRemedies: Int {
        manager.entries.count
    }
    
    private var oralRemedies: Int {
        manager.entries.filter { $0.administrationRoute.lowercased() == "oral" }.count
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Overview")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                Spacer()
            }
            .padding(.horizontal, 20)
            
            HStack(spacing: 16) {
                OverviewCard(
                    title: "Total Remedies",
                    value: "\(totalRemedies)",
                    subtitle: "+10% from last month",
                    icon: "pills.fill",
                    gradientColors: [Color(hex: "1E3A8A"), Color(hex: "3B82F6")]
                )
                
                OverviewCard(
                    title: "Oral Remedies",
                    value: "\(oralRemedies)",
                    subtitle: "Most Common Route",
                    icon: "mouth.fill",
                    gradientColors: [Color(hex: "1E40AF"), Color(hex: "60A5FA")]
                )
            }
            .padding(.horizontal, 20)
        }
    }
}

struct RemedyCard: View {
    let entry: RemedyEntry
    
    private var routeColor: Color {
        switch entry.administrationRoute.lowercased() {
        case "oral": return Color(hex: "10B981")
        case "topical": return Color(hex: "F59E0B")
        case "inhalation": return Color(hex: "3B82F6")
        default: return Color(hex: "6B7280")
        }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text(entry.remedyName)
                        .font(.headline)
                        .fontWeight(.heavy)
                        .foregroundColor(.white)
                    
                    Text(entry.illnessTreated)
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.9))
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 6) {
                    Text(entry.dosage)
                        .font(.headline)
                        .fontWeight(.heavy)
                        .foregroundColor(.white)
                    
                    Text(entry.duration)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))
                }
            }
            .padding(20)
            .background(
                LinearGradient(
                    colors: [Color(hex: "1B5E20"), Color(hex: "4CAF50")],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            
            // Content
            VStack(spacing: 16) {
                HStack(spacing: 12) {
                    CustomChip(
                        text: entry.preparationMethod,
                        icon: "flame.fill",
                        backgroundColor: Color(hex: "EFF6FF"),
                        foregroundColor: Color(hex: "1E40AF")
                    )
                    
                    CustomChip(
                        text: entry.administrationRoute,
                        icon: "pills.fill",
                        backgroundColor: Color(hex: "EFF6FF"),
                        foregroundColor: Color(hex: "1E40AF")
                    )
                    
                    CustomChip(
                        text: entry.storageInstructions,
                        icon: "archivebox.fill",
                        backgroundColor: Color(hex: "EFF6FF"),
                        foregroundColor: Color(hex: "1E40AF")
                    )
                    
                    Spacer()
                }
                
                HStack {
                    HStack(spacing: 6) {
                        Circle()
                            .fill(routeColor)
                            .frame(width: 8, height: 8)
                        Text(entry.administrationRoute)
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(routeColor)
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 6) {
                        Image(systemName: "doc.text.fill")
                            .font(.caption)
                            .foregroundColor(Color(hex: "10B981"))
                        Text(entry.clinicalEvidence)
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(Color(hex: "10B981"))
                            .lineLimit(1)
                    }
                }
                
                Divider()
                    .background(Color(hex: "E5E7EB"))
                
                HStack {
                    HStack(spacing: 6) {
                        Image(systemName: "book.fill")
                            .font(.caption)
                            .foregroundColor(Color(hex: "6B7280"))
                        Text(entry.culturalContext)
                            .font(.caption)
                            .foregroundColor(Color(hex: "6B7280"))
                            .lineLimit(1)
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 6) {
                        Image(systemName: "note.text")
                            .font(.caption)
                            .foregroundColor(Color(hex: "6B7280"))
                        Text(entry.notes)
                            .font(.caption)
                            .foregroundColor(Color(hex: "6B7280"))
                            .lineLimit(1)
                    }
                }
            }
            .padding(16)
            .background(
                Color.white.opacity(0.9)
            )
        }
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 4)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color(hex: "E5E7EB"), lineWidth: 1)
        )
    }
}

// MARK: - Cultural Note Views
struct CulturalNoteListView: View {
    @EnvironmentObject var appData: CulturalNoteManager
    @State private var showingAddEdit = false
    @State private var selected: CulturalNoteEntry? = nil
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Overview Section
                    CulturalNoteOverviewSection(manager: appData)
                    
                    // Cultural Notes List Section
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text("All Cultural Notes")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.primary)
                            Spacer()
                            Text("\(appData.entries.count) notes")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .padding(.horizontal, 20)
                        
                        LazyVStack(spacing: 12) {
                            ForEach(appData.entries) { entry in
                                NavigationLink(destination: AddEditCulturalNoteView(entryToEdit: entry)
                                    .environmentObject(appData)) {
                                    CulturalNoteCard(entry: entry)
                                        .contextMenu {
                                            Button(role: .destructive) {
                                                withAnimation(.spring()) {
                                                    if let index = appData.entries.firstIndex(where: { $0.id == entry.id }) {
                                                        appData.entries.remove(at: index)
                                                    }
                                                }
                                            } label: {
                                                Label("Delete", systemImage: "trash")
                                            }
                                        }
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                }
            }
            .background(
                LinearGradient(
                    colors: [Color(hex: "F8FAFC"), Color(hex: "E2E8F0")],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
            )
            .navigationTitle("Cultural Notes")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAddEdit = true }) {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [Color(hex: "4C1D95"), Color(hex: "7C3AED")],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 36, height: 36)
                            
                            Image(systemName: "plus")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.white)
                        }
                    }
                }
            }
            .sheet(isPresented: $showingAddEdit) {
                AddEditCulturalNoteView(entryToEdit: selected)
                    .environmentObject(appData)
            }
        }
    }
}

struct CulturalNoteOverviewSection: View {
    @ObservedObject var manager: CulturalNoteManager
    
    private var totalNotes: Int {
        manager.entries.count
    }
    
    private var oralTraditions: Int {
        manager.entries.filter { !$0.oralTraditionType.isEmpty }.count
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Overview")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                Spacer()
            }
            .padding(.horizontal, 20)
            
            HStack(spacing: 16) {
                OverviewCard(
                    title: "Total Notes",
                    value: "\(totalNotes)",
                    subtitle: "+8% from last month",
                    icon: "book.fill",
                    gradientColors: [Color(hex: "4C1D95"), Color(hex: "7C3AED")]
                )
                
                OverviewCard(
                    title: "Oral Traditions",
                    value: "\(oralTraditions)",
                    subtitle: "Stories & Songs",
                    icon: "music.note",
                    gradientColors: [Color(hex: "6D28D9"), Color(hex: "A78BFA")]
                )
            }
            .padding(.horizontal, 20)
        }
    }
}

struct CulturalNoteCard: View {
    let entry: CulturalNoteEntry
    
    private var traditionColor: Color {
        switch entry.oralTraditionType.lowercased() {
        case "proverb": return Color(hex: "10B981")
        case "song": return Color(hex: "F59E0B")
        case "tale": return Color(hex: "7C3AED")
        default: return Color(hex: "6B7280")
        }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text(entry.community)
                        .font(.headline)
                        .fontWeight(.heavy)
                        .foregroundColor(.white)
                    
                    Text(entry.ritualUse)
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.9))
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 6) {
                    Text(entry.symbolicMeaning)
                        .font(.headline)
                        .fontWeight(.heavy)
                        .foregroundColor(.white)
                    
                    Text(entry.dateRecorded)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))
                }
            }
            .padding(20)
            .background(
                LinearGradient(
                    colors: [Color(hex: "1B5E20"), Color(hex: "4CAF50")],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            
            // Content
            VStack(spacing: 16) {
                HStack(spacing: 12) {
                    CustomChip(
                        text: entry.languageUsed,
                        icon: "character.book.closed.fill",
                        backgroundColor: Color(hex: "F3E8FF"),
                        foregroundColor: Color(hex: "6D28D9")
                    )
                    
                    CustomChip(
                        text: entry.oralTraditionType,
                        icon: "music.note",
                        backgroundColor: Color(hex: "F3E8FF"),
                        foregroundColor: Color(hex: "6D28D9")
                    )
                    
                    CustomChip(
                        text: entry.seasonalFestival,
                        icon: "calendar",
                        backgroundColor: Color(hex: "F3E8FF"),
                        foregroundColor: Color(hex: "6D28D9")
                    )
                    
                    Spacer()
                }
                
                HStack {
                    HStack(spacing: 6) {
                        Circle()
                            .fill(traditionColor)
                            .frame(width: 8, height: 8)
                        Text(entry.oralTraditionType)
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(traditionColor)
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 6) {
                        Image(systemName: "person.fill")
                            .font(.caption)
                            .foregroundColor(Color(hex: "10B981"))
                        Text(entry.practitionerName)
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(Color(hex: "10B981"))
                            .lineLimit(1)
                    }
                }
                
                Divider()
                    .background(Color(hex: "E5E7EB"))
                
                HStack {
                    HStack(spacing: 6) {
                        Image(systemName: "book.fill")
                            .font(.caption)
                            .foregroundColor(Color(hex: "6B7280"))
                        Text(entry.generationalStory)
                            .font(.caption)
                            .foregroundColor(Color(hex: "6B7280"))
                            .lineLimit(1)
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 6) {
                        Image(systemName: "note.text")
                            .font(.caption)
                            .foregroundColor(Color(hex: "6B7280"))
                        Text(entry.notes)
                            .font(.caption)
                            .foregroundColor(Color(hex: "6B7280"))
                            .lineLimit(1)
                    }
                }
            }
            .padding(16)
            .background(
                Color.white.opacity(0.9)
            )
        }
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 4)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color(hex: "E5E7EB"), lineWidth: 1)
        )
    }
}

// MARK: - Safety Views
struct SafetyListView: View {
    @EnvironmentObject var appData: SafetyManager
    @State private var showingAddEdit = false
    @State private var selected: SafetyEntry? = nil
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Overview Section
                    SafetyOverviewSection(manager: appData)
                    
                    // Safety Notes List Section
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text("All Safety Notes")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.primary)
                            Spacer()
                            Text("\(appData.entries.count) notes")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .padding(.horizontal, 20)
                        
                        LazyVStack(spacing: 12) {
                            ForEach(appData.entries) { entry in
                                NavigationLink(destination: AddEditSafetyView(entryToEdit: entry)
                                    .environmentObject(appData)) {
                                    SafetyCard(entry: entry)
                                        .contextMenu {
                                            Button(role: .destructive) {
                                                withAnimation(.spring()) {
                                                    if let index = appData.entries.firstIndex(where: { $0.id == entry.id }) {
                                                        appData.entries.remove(at: index)
                                                    }
                                                }
                                            } label: {
                                                Label("Delete", systemImage: "trash")
                                            }
                                        }
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                }
            }
            .background(
                LinearGradient(
                    colors: [Color(hex: "F8FAFC"), Color(hex: "E2E8F0")],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
            )
            .navigationTitle("Safety Notes")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAddEdit = true }) {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [Color(hex: "7F1D1D"), Color(hex: "EF4444")],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 36, height: 36)
                            
                            Image(systemName: "plus")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.white)
                        }
                    }
                }
            }
            .sheet(isPresented: $showingAddEdit) {
                AddEditSafetyView(entryToEdit: selected)
                    .environmentObject(appData)
            }
        }
    }
}

struct SafetyOverviewSection: View {
    @ObservedObject var manager: SafetyManager
    
    private var totalNotes: Int {
        manager.entries.count
    }
    
    private var highToxicity: Int {
        manager.entries.filter { $0.toxicityLevel.lowercased() == "high" }.count
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Overview")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                Spacer()
            }
            .padding(.horizontal, 20)
            
            HStack(spacing: 16) {
                OverviewCard(
                    title: "Total Safety Notes",
                    value: "\(totalNotes)",
                    subtitle: "+7% from last month",
                    icon: "exclamationmark.triangle.fill",
                    gradientColors: [Color(hex: "7F1D1D"), Color(hex: "EF4444")]
                )
                
                OverviewCard(
                    title: "High Toxicity",
                    value: "\(highToxicity)",
                    subtitle: "Requires Caution",
                    icon: "skull",
                    gradientColors: [Color(hex: "991B1B"), Color(hex: "F87171")]
                )
            }
            .padding(.horizontal, 20)
        }
    }
}

struct SafetyCard: View {
    let entry: SafetyEntry
    
    private var toxicityColor: Color {
        switch entry.toxicityLevel.lowercased() {
        case "low": return Color(hex: "10B981")
        case "medium": return Color(hex: "F59E0B")
        case "high": return Color(hex: "EF4444")
        default: return Color(hex: "6B7280")
        }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Safety Profile")
                        .font(.headline)
                        .fontWeight(.heavy)
                        .foregroundColor(.white)
                    
                    Text(entry.contraindications)
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.9))
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 6) {
                    Text(entry.toxicityLevel)
                        .font(.headline)
                        .fontWeight(.heavy)
                        .foregroundColor(.white)
                    
                    Text(entry.regulatoryStatus)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))
                }
            }
            .padding(20)
            .background(
                LinearGradient(
                    colors: [Color(hex: "1B5E20"), Color(hex: "4CAF50")],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            
            // Content
            VStack(spacing: 16) {
                HStack(spacing: 12) {
                    CustomChip(
                        text: entry.safeDosageRange,
                        icon: "pills.fill",
                        backgroundColor: Color(hex: "FEF2F2"),
                        foregroundColor: Color(hex: "991B1B")
                    )
                    
                    CustomChip(
                        text: entry.pregnancySafety,
                        icon: "person.fill",
                        backgroundColor: Color(hex: "FEF2F2"),
                        foregroundColor: Color(hex: "991B1B")
                    )
                    
                    CustomChip(
                        text: entry.labTestingAvailable,
                        icon: "flask.fill",
                        backgroundColor: Color(hex: "FEF2F2"),
                        foregroundColor: Color(hex: "991B1B")
                    )
                    
                    Spacer()
                }
                
                HStack {
                    HStack(spacing: 6) {
                        Circle()
                            .fill(toxicityColor)
                            .frame(width: 8, height: 8)
                        Text(entry.toxicityLevel)
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(toxicityColor)
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 6) {
                        Image(systemName: "bandage.fill")
                            .font(.caption)
                            .foregroundColor(Color(hex: "10B981"))
                        Text(entry.sideEffects)
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(Color(hex: "10B981"))
                            .lineLimit(1)
                    }
                }
                
                Divider()
                    .background(Color(hex: "E5E7EB"))
                
                HStack {
                    HStack(spacing: 6) {
                        Image(systemName: "pills.fill")
                            .font(.caption)
                            .foregroundColor(Color(hex: "6B7280"))
                        Text(entry.drugInteractions)
                            .font(.caption)
                            .foregroundColor(Color(hex: "6B7280"))
                            .lineLimit(1)
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 6) {
                        Image(systemName: "note.text")
                            .font(.caption)
                            .foregroundColor(Color(hex: "6B7280"))
                        Text(entry.notes)
                            .font(.caption)
                            .foregroundColor(Color(hex: "6B7280"))
                            .lineLimit(1)
                    }
                }
            }
            .padding(16)
            .background(
                Color.white.opacity(0.9)
            )
        }
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 4)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color(hex: "E5E7EB"), lineWidth: 1)
        )
    }
}

// MARK: - Color Extension
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
