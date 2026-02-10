import SwiftUI

struct NoteCardView: View {
    let note: Note
    
    // Theme Colors
    let primaryColor = Color(red: 1.0, green: 0.42, blue: 0.0) // #FF6B00
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header: Word + Time
            HStack(alignment: .firstTextBaseline) {
                Text(note.word)
                    .font(.system(size: 24, weight: .bold, design: .rounded)) // Approximating Fredoka
                    .foregroundColor(.primary)
                
                Spacer()
                
                Text("Just now")
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.gray)
            }
            
            // Definition
            Text(note.details?.definitionDisplay ?? "Loading definition...")
                .font(.body)
                .foregroundColor(.secondary)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
            
            // Translation + IPA
            HStack(spacing: 8) {
                if let translation = note.details?.translationDisplay, !translation.isEmpty {
                    Text(translation)
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundColor(primaryColor)
                }
                
                if let ipa = note.details?.ipaDisplay, !ipa.isEmpty {
                    Text("/\(ipa)/")
                        .font(.subheadline)
                        .italic()
                        .foregroundColor(.gray)
                }
            }
        }
        .padding(20)
        .background(Color(UIColor.systemBackground))
        .cornerRadius(24)
        // 3D Shadow Effect (Superdesign style)
        .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 4)
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(Color.gray.opacity(0.1), lineWidth: 1)
        )
        // Subtle 3D lift on bottom border
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(Color.gray.opacity(0.1), lineWidth: 4)
                .mask(
                    VStack {
                        Spacer()
                        Rectangle().frame(height: 4)
                    }
                )
        )
    }
}

// Preview
struct NoteCardView_Previews: PreviewProvider {
    static var previews: some View {
        ZStack {
            Color(UIColor.systemGroupedBackground)
            NoteCardView(note: Note(id: 1, fields: [
                "Ephemeral",
                "{\"simple_definition\": \"Lasting for a very short time.\", \"in_chinese\": \"朝生暮死\"}"
            ]))
            .padding()
        }
    }
}
