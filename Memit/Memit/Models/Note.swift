import Foundation

struct Note: Identifiable, Codable {
    let id: Int
    let fields: [String]
    
    // Virtual properties parsed from the JSON in fields[1]
    var word: String {
        fields.first ?? "Unknown"
    }
    
    var details: NoteDetails? {
        guard fields.count > 1 else { return nil }
        let jsonString = fields[1]
        // Simple heuristic: if it looks like JSON, try to parse it
        if jsonString.trimmingCharacters(in: .whitespaces).hasPrefix("{"),
           let data = jsonString.data(using: .utf8) {
            return try? JSONDecoder().decode(NoteDetails.self, from: data)
        }
        return nil
    }
}

struct NoteDetails: Codable {
    let simple_definition: String?
    let in_chinese: String?
    let ipa_pronunciation: String?
    let part_of_speech: String?
    let detailed_explanation: String?
    let examples: [String]?
    let etymology: String?
    let synonyms: [String]?
    let antonyms: [String]?
    
    // Legacy field support (optional, depends on if we cleaned DB)
    let definition: String?
    let translation: String?
    let ipa: String?
    
    var definitionDisplay: String { simple_definition ?? definition ?? "No definition" }
    var translationDisplay: String { in_chinese ?? translation ?? "" }
    var ipaDisplay: String { ipa_pronunciation ?? ipa ?? "" }
}
