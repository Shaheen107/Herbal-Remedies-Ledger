//
//  PlantManager.swift
//  Herbal Remedies Ledger
//
//  Created by AppleDev on 24/09/2025.
//


import Foundation
import SwiftUI

// ======================================================
// MARK: - 1️⃣ Plant Manager
// ======================================================
class PlantManager: ObservableObject {
    @Published var entries: [PlantEntry] = [] {
        didSet { saveData() }
    }
    private let storageKey = "PlantEntries"
    
    init() {
        loadData()
        if entries.isEmpty {
            entries = [
                PlantEntry(
                    commonName: "Tulsi",
                    scientificName: "Ocimum sanctum",
                    plantFamily: "Lamiaceae",
                    partUsed: "Leaves",
                    regionFound: "India",
                    seasonality: "Year-round",
                    growthNotes: "Grows well in pots and gardens",
                    cultivationMethod: "Cultivated",
                    conservationStatus: "Common",
                    phytochemicals: "Eugenol, Ursolic acid",
                    traditionalSystems: "Ayurveda, Folk",
                    photoRef: "tulsi_leaf.jpg",
                    notes: "Sacred plant, widely used in remedies."
                ),
                PlantEntry(
                    commonName: "Neem",
                    scientificName: "Azadirachta indica",
                    plantFamily: "Meliaceae",
                    partUsed: "Leaves, bark, seeds",
                    regionFound: "South Asia",
                    seasonality: "Evergreen",
                    growthNotes: "Hardy tree, drought-resistant",
                    cultivationMethod: "Wild & Cultivated",
                    conservationStatus: "Common",
                    phytochemicals: "Azadirachtin, Nimbin",
                    traditionalSystems: "Ayurveda, Unani",
                    photoRef: "neem_tree.jpg",
                    notes: "Known as 'village pharmacy'."
                )
            ]
            saveData()
        }
    }
    
    func addItem(_ item: PlantEntry) { entries.append(item) }
    func updateItem(_ item: PlantEntry) {
        if let i = entries.firstIndex(where: { $0.id == item.id }) { entries[i] = item }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }
    
    private func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? JSONDecoder().decode([PlantEntry].self, from: data) else { return }
        entries = decoded
    }
    private func saveData() {
        guard let encoded = try? JSONEncoder().encode(entries) else { return }
        UserDefaults.standard.set(encoded, forKey: storageKey)
    }
}

// ======================================================
// MARK: - 2️⃣ Remedy Manager
// ======================================================
class RemedyManager: ObservableObject {
    @Published var entries: [RemedyEntry] = [] {
        didSet { saveData() }
    }
    private let storageKey = "RemedyEntries"
    
    init() {
        loadData()
        if entries.isEmpty {
            entries = [
                RemedyEntry(
                    remedyName: "Tulsi Cough Syrup",
                    illnessTreated: "Cough & Cold",
                    plantIDs: [],
                    preparationMethod: "Boil Tulsi leaves in water with honey",
                    dosage: "1 tsp twice daily",
                    duration: "5–7 days",
                    administrationRoute: "Oral",
                    storageInstructions: "Keep refrigerated",
                    shelfLife: "3 days",
                    culturalContext: "Ayurvedic household remedy",
                    recipeDetails: "Boil leaves, strain, add honey.",
                    sourceReference: "Family recipe",
                    clinicalEvidence: "Some studies show antiviral effects",
                    notes: "Used widely in India."
                ),
                RemedyEntry(
                    remedyName: "Neem Paste",
                    illnessTreated: "Skin infections",
                    plantIDs: [],
                    preparationMethod: "Grind fresh neem leaves into paste",
                    dosage: "Apply topically 2–3 times daily",
                    duration: "As needed",
                    administrationRoute: "Topical",
                    storageInstructions: "Use fresh; avoid storing >24h",
                    shelfLife: "1 day",
                    culturalContext: "Unani & folk medicine",
                    recipeDetails: "Crush neem leaves with water to form paste.",
                    sourceReference: "Traditional healer",
                    clinicalEvidence: "Antibacterial properties documented",
                    notes: "Strong bitter odor."
                )
            ]
            saveData()
        }
    }
    
    func addItem(_ item: RemedyEntry) { entries.append(item) }
    func updateItem(_ item: RemedyEntry) {
        if let i = entries.firstIndex(where: { $0.id == item.id }) { entries[i] = item }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }
    
    private func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? JSONDecoder().decode([RemedyEntry].self, from: data) else { return }
        entries = decoded
    }
    private func saveData() {
        guard let encoded = try? JSONEncoder().encode(entries) else { return }
        UserDefaults.standard.set(encoded, forKey: storageKey)
    }
}

// ======================================================
// MARK: - 3️⃣ Cultural Note Manager
// ======================================================
class CulturalNoteManager: ObservableObject {
    @Published var entries: [CulturalNoteEntry] = [] {
        didSet { saveData() }
    }
    private let storageKey = "CulturalNoteEntries"
    
    init() {
        loadData()
        if entries.isEmpty {
            entries = [
                CulturalNoteEntry(
                    plantID: UUID(),
                    community: "Hindu households",
                    ritualUse: "Tulsi worship in courtyards",
                    symbolicMeaning: "Purity, protection",
                    generationalStory: "Passed down in oral chants",
                    practitionerName: "Family elders",
                    genderOfPractitioner: "Female",
                    languageUsed: "Sanskrit / Hindi",
                    dateRecorded: "2025-09-01",
                    seasonalFestival: "Kartika month rituals",
                    oralTraditionType: "Song",
                    preservationEfforts: "Community planting programs",
                    notes: "Tulsi given special status in Hindu tradition."
                ),
                CulturalNoteEntry(
                    plantID: UUID(),
                    community: "Village healers in Pakistan",
                    ritualUse: "Neem leaves hung at doors",
                    symbolicMeaning: "Ward off evil",
                    generationalStory: "Shared in local tales",
                    practitionerName: "Village hakim",
                    genderOfPractitioner: "Male",
                    languageUsed: "Urdu",
                    dateRecorded: "2025-08-20",
                    seasonalFestival: "Spring village fairs",
                    oralTraditionType: "Proverb",
                    preservationEfforts: "Awareness by NGOs",
                    notes: "Neem considered protective."
                )
            ]
            saveData()
        }
    }
    
    func addItem(_ item: CulturalNoteEntry) { entries.append(item) }
    func updateItem(_ item: CulturalNoteEntry) {
        if let i = entries.firstIndex(where: { $0.id == item.id }) { entries[i] = item }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }
    
    private func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? JSONDecoder().decode([CulturalNoteEntry].self, from: data) else { return }
        entries = decoded
    }
    private func saveData() {
        guard let encoded = try? JSONEncoder().encode(entries) else { return }
        UserDefaults.standard.set(encoded, forKey: storageKey)
    }
}

// ======================================================
// MARK: - 4️⃣ Safety Manager
// ======================================================
class SafetyManager: ObservableObject {
    @Published var entries: [SafetyEntry] = [] {
        didSet { saveData() }
    }
    private let storageKey = "SafetyEntries"
    
    init() {
        loadData()
        if entries.isEmpty {
            entries = [
                SafetyEntry(
                    plantID: UUID(),
                    contraindications: "Avoid in pregnancy",
                    sideEffects: "May cause nausea if overdosed",
                    drugInteractions: "Avoid with anticoagulants",
                    safeDosageRange: "Max 500mg/day",
                    preparationSafety: "Boil before use, avoid raw seeds",
                    ageRestrictions: "Not for children under 5",
                    pregnancySafety: "Unsafe",
                    regulatoryStatus: "Traditional use only",
                    toxicityLevel: "Low",
                    labTestingAvailable: "Some animal studies",
                    modernPharmaUse: "Used in some supplements",
                    notes: "Safety not fully studied."
                ),
                SafetyEntry(
                    plantID: UUID(),
                    contraindications: "People with kidney issues",
                    sideEffects: "Mild skin irritation",
                    drugInteractions: "May interact with antibiotics",
                    safeDosageRange: "Apply paste topically, not oral",
                    preparationSafety: "Use fresh leaves only",
                    ageRestrictions: "Safe for adults",
                    pregnancySafety: "Unknown",
                    regulatoryStatus: "Widely accepted in folk medicine",
                    toxicityLevel: "Very Low",
                    labTestingAvailable: "Traditional use, limited modern testing",
                    modernPharmaUse: "Neem extracts used in cosmetics",
                    notes: "Topical application is safe; ingestion not recommended."
                )
            ]
            saveData()
        }
    }
    
    func addItem(_ item: SafetyEntry) { entries.append(item) }
    func updateItem(_ item: SafetyEntry) {
        if let i = entries.firstIndex(where: { $0.id == item.id }) { entries[i] = item }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }
    
    private func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? JSONDecoder().decode([SafetyEntry].self, from: data) else { return }
        entries = decoded
    }
    private func saveData() {
        guard let encoded = try? JSONEncoder().encode(entries) else { return }
        UserDefaults.standard.set(encoded, forKey: storageKey)
    }
}
