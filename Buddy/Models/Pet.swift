import Foundation

/// Boy or girl pup. The girl pup has eyelashes and a pink bow on her right ear
/// (drawn on top of the same art parts, see `Character/PetLookArt.swift`).
enum PetLook: String, Codable, CaseIterable {
    case boy, girl
}

/// The kid's pup: the name they gave it and which look they picked during onboarding.
struct Pet: Codable, Equatable {
    var name: String
    var look: PetLook

    /// Before the kid picks (and for saves from before this existed): Buddy, a boy.
    static let standard = Pet(name: "Buddy", look: .boy)

    /// The name filled in for each look until the kid types their own.
    static func suggestedName(for look: PetLook) -> String {
        look == .boy ? "Buddy" : "Daisy"
    }

    /// The pup in the current game, for words on any screen. Kept up to date by `GameStore`.
    static var current = Pet.standard

    // Pronouns for sentences about the pup
    var he: String { look == .girl ? "she" : "he" }
    var He: String { look == .girl ? "She" : "He" }
    var his: String { look == .girl ? "her" : "his" }
    var him: String { look == .girl ? "her" : "him" }
}
