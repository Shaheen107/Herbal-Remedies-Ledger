//
//  AddEditPlantView.swift
//  Herbal Remedies Ledger
//
//  Created by AppleDev on 24/09/2025.
//


import SwiftUI

// ======================================================
// MARK: - 1️⃣ Add/Edit Plant
// ======================================================
struct AddEditPlantView: View {
    @EnvironmentObject var appData: PlantManager
    @Environment(\.presentationMode) var presentationMode
    
    let entryToEdit: PlantEntry?
    
    @State private var commonName = ""
    @State private var scientificName = ""
    @State private var plantFamily = ""
    @State private var partUsed = ""
    @State private var regionFound = ""
    @State private var seasonality = ""
    @State private var growthNotes = ""
    @State private var cultivationMethod = ""
    @State private var conservationStatus = ""
    @State private var phytochemicals = ""
    @State private var traditionalSystems = ""
    @State private var photoRef = ""
    @State private var notes = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Basic Info")) {
                    TextField("Common Name", text: $commonName)
                    TextField("Scientific Name", text: $scientificName)
                    TextField("Family", text: $plantFamily)
                    TextField("Part Used", text: $partUsed)
                }
                
                Section(header: Text("Context")) {
                    TextField("Region Found", text: $regionFound)
                    TextField("Seasonality", text: $seasonality)
                    TextField("Cultivation Method", text: $cultivationMethod)
                    TextField("Conservation Status", text: $conservationStatus)
                }
                
                Section(header: Text("Scientific & Cultural")) {
                    TextField("Phytochemicals", text: $phytochemicals)
                    TextField("Traditional Systems", text: $traditionalSystems)
                }
                
                Section(header: Text("Other")) {
                    TextField("Photo Reference", text: $photoRef)
                    TextField("Notes", text: $notes)
                }
            }
            .navigationBarTitle(entryToEdit == nil ? "Add Plant" : "Edit Plant", displayMode: .inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { presentationMode.wrappedValue.dismiss() }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") { saveEntry() }
                }
            }
            .onAppear { populate() }
        }
    }
    
    private func populate() {
        guard let e = entryToEdit else { return }
        commonName = e.commonName
        scientificName = e.scientificName
        plantFamily = e.plantFamily
        partUsed = e.partUsed
        regionFound = e.regionFound
        seasonality = e.seasonality
        growthNotes = e.growthNotes
        cultivationMethod = e.cultivationMethod
        conservationStatus = e.conservationStatus
        phytochemicals = e.phytochemicals
        traditionalSystems = e.traditionalSystems
        photoRef = e.photoRef
        notes = e.notes
    }
    
    private func saveEntry() {
        let newEntry = PlantEntry(
            commonName: commonName,
            scientificName: scientificName,
            plantFamily: plantFamily,
            partUsed: partUsed,
            regionFound: regionFound,
            seasonality: seasonality,
            growthNotes: growthNotes,
            cultivationMethod: cultivationMethod,
            conservationStatus: conservationStatus,
            phytochemicals: phytochemicals,
            traditionalSystems: traditionalSystems,
            photoRef: photoRef,
            notes: notes
        )
        
        if let existing = entryToEdit {
            var updated = newEntry; updated.id = existing.id
            appData.updateItem(updated)
        } else {
            appData.addItem(newEntry)
        }
        presentationMode.wrappedValue.dismiss()
    }
}

// ======================================================
// MARK: - 2️⃣ Add/Edit Remedy
// ======================================================
struct AddEditRemedyView: View {
    @EnvironmentObject var appData: RemedyManager
    @Environment(\.presentationMode) var presentationMode
    
    let entryToEdit: RemedyEntry?
    
    @State private var remedyName = ""
    @State private var illnessTreated = ""
    @State private var preparationMethod = ""
    @State private var dosage = ""
    @State private var duration = ""
    @State private var administrationRoute = ""
    @State private var storageInstructions = ""
    @State private var shelfLife = ""
    @State private var culturalContext = ""
    @State private var recipeDetails = ""
    @State private var sourceReference = ""
    @State private var clinicalEvidence = ""
    @State private var notes = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Basic Info")) {
                    TextField("Remedy Name", text: $remedyName)
                    TextField("Illness Treated", text: $illnessTreated)
                }
                
                Section(header: Text("Preparation")) {
                    TextField("Method", text: $preparationMethod)
                    TextField("Dosage", text: $dosage)
                    TextField("Duration", text: $duration)
                    TextField("Administration Route", text: $administrationRoute)
                }
                
                Section(header: Text("Storage & Context")) {
                    TextField("Storage Instructions", text: $storageInstructions)
                    TextField("Shelf Life", text: $shelfLife)
                    TextField("Cultural Context", text: $culturalContext)
                }
                
                Section(header: Text("Details")) {
                    TextField("Recipe Details", text: $recipeDetails)
                    TextField("Source Reference", text: $sourceReference)
                    TextField("Clinical Evidence", text: $clinicalEvidence)
                    TextField("Notes", text: $notes)
                }
            }
            .navigationBarTitle(entryToEdit == nil ? "Add Remedy" : "Edit Remedy", displayMode: .inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { presentationMode.wrappedValue.dismiss() }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") { saveEntry() }
                }
            }
            .onAppear { populate() }
        }
    }
    
    private func populate() {
        guard let e = entryToEdit else { return }
        remedyName = e.remedyName
        illnessTreated = e.illnessTreated
        preparationMethod = e.preparationMethod
        dosage = e.dosage
        duration = e.duration
        administrationRoute = e.administrationRoute
        storageInstructions = e.storageInstructions
        shelfLife = e.shelfLife
        culturalContext = e.culturalContext
        recipeDetails = e.recipeDetails
        sourceReference = e.sourceReference
        clinicalEvidence = e.clinicalEvidence
        notes = e.notes
    }
    
    private func saveEntry() {
        let newEntry = RemedyEntry(
            remedyName: remedyName,
            illnessTreated: illnessTreated,
            plantIDs: [], // left empty here; could link to PlantEntry later
            preparationMethod: preparationMethod,
            dosage: dosage,
            duration: duration,
            administrationRoute: administrationRoute,
            storageInstructions: storageInstructions,
            shelfLife: shelfLife,
            culturalContext: culturalContext,
            recipeDetails: recipeDetails,
            sourceReference: sourceReference,
            clinicalEvidence: clinicalEvidence,
            notes: notes
        )
        
        if let existing = entryToEdit {
            var updated = newEntry; updated.id = existing.id
            appData.updateItem(updated)
        } else {
            appData.addItem(newEntry)
        }
        presentationMode.wrappedValue.dismiss()
    }
}

// ======================================================
// MARK: - 3️⃣ Add/Edit Cultural Note
// ======================================================
struct AddEditCulturalNoteView: View {
    @EnvironmentObject var appData: CulturalNoteManager
    @Environment(\.presentationMode) var presentationMode
    
    let entryToEdit: CulturalNoteEntry?
    
    @State private var community = ""
    @State private var ritualUse = ""
    @State private var symbolicMeaning = ""
    @State private var generationalStory = ""
    @State private var practitionerName = ""
    @State private var genderOfPractitioner = ""
    @State private var languageUsed = ""
    @State private var dateRecorded = Date()
    @State private var seasonalFestival = ""
    @State private var oralTraditionType = ""
    @State private var preservationEfforts = ""
    @State private var notes = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Community & Ritual")) {
                    TextField("Community", text: $community)
                    TextField("Ritual Use", text: $ritualUse)
                    TextField("Symbolic Meaning", text: $symbolicMeaning)
                }
                
                Section(header: Text("Story & Context")) {
                    TextField("Generational Story", text: $generationalStory)
                    TextField("Practitioner Name", text: $practitionerName)
                    TextField("Gender of Practitioner", text: $genderOfPractitioner)
                    TextField("Language Used", text: $languageUsed)
                }
                
                Section(header: Text("Traditions")) {
                    DatePicker("Date Recorded", selection: $dateRecorded, displayedComponents: .date)
                    TextField("Seasonal Festival", text: $seasonalFestival)
                    TextField("Oral Tradition Type", text: $oralTraditionType)
                    TextField("Preservation Efforts", text: $preservationEfforts)
                }
                
                Section(header: Text("Other")) {
                    TextField("Notes", text: $notes)
                }
            }
            .navigationBarTitle(entryToEdit == nil ? "Add Cultural Note" : "Edit Cultural Note", displayMode: .inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { presentationMode.wrappedValue.dismiss() }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") { saveEntry() }
                }
            }
            .onAppear { populate() }
        }
    }
    
    private func populate() {
        guard let e = entryToEdit else { return }
        community = e.community
        ritualUse = e.ritualUse
        symbolicMeaning = e.symbolicMeaning
        generationalStory = e.generationalStory
        practitionerName = e.practitionerName
        genderOfPractitioner = e.genderOfPractitioner
        languageUsed = e.languageUsed
        dateRecorded = dateFrom(e.dateRecorded)
        seasonalFestival = e.seasonalFestival
        oralTraditionType = e.oralTraditionType
        preservationEfforts = e.preservationEfforts
        notes = e.notes
    }
    
    private func saveEntry() {
        let newEntry = CulturalNoteEntry(
            plantID: UUID(),
            community: community,
            ritualUse: ritualUse,
            symbolicMeaning: symbolicMeaning,
            generationalStory: generationalStory,
            practitionerName: practitionerName,
            genderOfPractitioner: genderOfPractitioner,
            languageUsed: languageUsed,
            dateRecorded: fmt(dateRecorded),
            seasonalFestival: seasonalFestival,
            oralTraditionType: oralTraditionType,
            preservationEfforts: preservationEfforts,
            notes: notes
        )
        
        if let existing = entryToEdit {
            var updated = newEntry; updated.id = existing.id
            appData.updateItem(updated)
        } else {
            appData.addItem(newEntry)
        }
        presentationMode.wrappedValue.dismiss()
    }
    
    private func fmt(_ d: Date) -> String {
        let f = DateFormatter(); f.dateFormat = "yyyy-MM-dd"; return f.string(from: d)
    }
    private func dateFrom(_ s: String) -> Date {
        let f = DateFormatter(); f.dateFormat = "yyyy-MM-dd"; return f.date(from: s) ?? Date()
    }
}

// ======================================================
// MARK: - 4️⃣ Add/Edit Safety
// ======================================================
struct AddEditSafetyView: View {
    @EnvironmentObject var appData: SafetyManager
    @Environment(\.presentationMode) var presentationMode
    
    let entryToEdit: SafetyEntry?
    
    @State private var contraindications = ""
    @State private var sideEffects = ""
    @State private var drugInteractions = ""
    @State private var safeDosageRange = ""
    @State private var preparationSafety = ""
    @State private var ageRestrictions = ""
    @State private var pregnancySafety = ""
    @State private var regulatoryStatus = ""
    @State private var toxicityLevel = ""
    @State private var labTestingAvailable = ""
    @State private var modernPharmaUse = ""
    @State private var notes = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("General Safety")) {
                    TextField("Contraindications", text: $contraindications)
                    TextField("Side Effects", text: $sideEffects)
                    TextField("Drug Interactions", text: $drugInteractions)
                }
                
                Section(header: Text("Dosage & Preparation")) {
                    TextField("Safe Dosage Range", text: $safeDosageRange)
                    TextField("Preparation Safety", text: $preparationSafety)
                    TextField("Age Restrictions", text: $ageRestrictions)
                    TextField("Pregnancy Safety", text: $pregnancySafety)
                }
                
                Section(header: Text("Regulatory & Evidence")) {
                    TextField("Regulatory Status", text: $regulatoryStatus)
                    TextField("Toxicity Level", text: $toxicityLevel)
                    TextField("Lab Testing Available", text: $labTestingAvailable)
                    TextField("Modern Pharma Use", text: $modernPharmaUse)
                }
                
                Section(header: Text("Other")) {
                    TextField("Notes", text: $notes)
                }
            }
            .navigationBarTitle(entryToEdit == nil ? "Add Safety Note" : "Edit Safety Note", displayMode: .inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { presentationMode.wrappedValue.dismiss() }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") { saveEntry() }
                }
            }
            .onAppear { populate() }
        }
    }
    
    private func populate() {
        guard let e = entryToEdit else { return }
        contraindications = e.contraindications
        sideEffects = e.sideEffects
        drugInteractions = e.drugInteractions
        safeDosageRange = e.safeDosageRange
        preparationSafety = e.preparationSafety
        ageRestrictions = e.ageRestrictions
        pregnancySafety = e.pregnancySafety
        regulatoryStatus = e.regulatoryStatus
        toxicityLevel = e.toxicityLevel
        labTestingAvailable = e.labTestingAvailable
        modernPharmaUse = e.modernPharmaUse
        notes = e.notes
    }
    
    private func saveEntry() {
        let newEntry = SafetyEntry(
            plantID: UUID(),
            contraindications: contraindications,
            sideEffects: sideEffects,
            drugInteractions: drugInteractions,
            safeDosageRange: safeDosageRange,
            preparationSafety: preparationSafety,
            ageRestrictions: ageRestrictions,
            pregnancySafety: pregnancySafety,
            regulatoryStatus: regulatoryStatus,
            toxicityLevel: toxicityLevel,
            labTestingAvailable: labTestingAvailable,
            modernPharmaUse: modernPharmaUse,
            notes: notes
        )
        
        if let existing = entryToEdit {
            var updated = newEntry; updated.id = existing.id
            appData.updateItem(updated)
        } else {
            appData.addItem(newEntry)
        }
        presentationMode.wrappedValue.dismiss()
    }
}
