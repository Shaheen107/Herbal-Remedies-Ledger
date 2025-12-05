
import Foundation

// MARK: - 1️⃣ Plant Entry
struct PlantEntry: Identifiable, Codable {
    var id = UUID()
    var commonName: String
    var scientificName: String
    var plantFamily: String
    var partUsed: String                 // Leaf, root, bark, flower
    var regionFound: String
    var seasonality: String
    var growthNotes: String
    var cultivationMethod: String        // Wild, Cultivated, Garden
    var conservationStatus: String       // Common, Rare, Endangered
    var phytochemicals: String           // Key active compounds
    var traditionalSystems: String       // Ayurveda, TCM, Unani, Folk
    var photoRef: String
    var notes: String
}

// MARK: - 2️⃣ Remedy Entry
struct RemedyEntry: Identifiable, Codable {
    var id = UUID()
    var remedyName: String
    var illnessTreated: String
    var plantIDs: [UUID]
    var preparationMethod: String
    var dosage: String
    var duration: String
    var administrationRoute: String      // Oral, Topical, Inhalation
    var storageInstructions: String      // Refrigerate, airtight, sun-dried
    var shelfLife: String                // Days, months
    var culturalContext: String
    var recipeDetails: String
    var sourceReference: String
    var clinicalEvidence: String         // Studies, trials, folk claims
    var notes: String
}

// MARK: - 3️⃣ Cultural Note Entry
struct CulturalNoteEntry: Identifiable, Codable {
    var id = UUID()
    var plantID: UUID
    var community: String
    var ritualUse: String
    var symbolicMeaning: String
    var generationalStory: String
    var practitionerName: String
    var genderOfPractitioner: String     // Male, Female, Other
    var languageUsed: String             // For interviews or stories
    var dateRecorded: String
    var seasonalFestival: String         // Linked to harvest or rituals
    var oralTraditionType: String        // Proverb, song, tale
    var preservationEfforts: String      // NGOs, family, community action
    var notes: String
}

// MARK: - 4️⃣ Safety & Warning Entry
struct SafetyEntry: Identifiable, Codable {
    var id = UUID()
    var plantID: UUID
    var contraindications: String
    var sideEffects: String
    var drugInteractions: String
    var safeDosageRange: String
    var preparationSafety: String
    var ageRestrictions: String
    var pregnancySafety: String          // Safe, Unsafe, Unknown
    var regulatoryStatus: String
    var toxicityLevel: String            // Low, Medium, High
    var labTestingAvailable: String      // Verified, Not tested
    var modernPharmaUse: String          // Used in meds? Yes/No
    var notes: String
}
