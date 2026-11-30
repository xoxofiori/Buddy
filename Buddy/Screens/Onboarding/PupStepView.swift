import SwiftUI

/// Step 2: "Meet your pup!" Pick a boy or girl pup, then give it a name.
/// The girl pup has eyelashes and a pink bow on her right ear.
struct PupStepView: View {
    let onBack: () -> Void
    let onNext: () -> Void

    @Environment(GameStore.self) private var store
    @State private var look: PetLook = .boy
    @State private var name = Pet.suggestedName(for: .boy)
    @State private var picks = 0
    @FocusState private var focused: Bool

    private var trimmed: String { name.trimmingCharacters(in: .whitespacesAndNewlines) }

    var body: some View {
        VStack(spacing: 0) {
            OnboardingTopBar(current: 1, onBack: onBack)

            Text("Meet your pup!")
                .font(.system(size: 40, weight: .black, design: .rounded))
                .foregroundStyle(Color.deepTeal)
                .minimumScaleFactor(0.6)
                .lineLimit(1)
                .padding(.horizontal, 20)
                .padding(.top, 8)

            HStack(spacing: 12) {
                ForEach(PetLook.allCases, id: \.self) { option in
                    PupChoice(look: option, selected: look == option) { pick(option) }
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
            .frame(maxHeight: .infinity)

            OnboardingCard {
                Text("Name your pup")
                    .font(.buddyHeader)
                    .foregroundStyle(Color.deepTeal)
                BigTextField(placeholder: "Pup's name", text: $name)
                    .focused($focused)
                    .submitLabel(.next)
                    .onSubmit(next)
                BigButton(title: "Next", color: .coral, textColor: .paper, action: next)
                    .disabled(trimmed.isEmpty)
            }
        }
        .sensoryFeedback(.selection, trigger: picks)
        .onAppear {
            if let pet = store.state.pet {
                look = pet.look
                name = pet.name
            }
        }
    }

    private func pick(_ option: PetLook) {
        picks += 1
        // Swap the suggested name along with the look, unless the kid typed their own.
        let typedOwn = !PetLook.allCases.map(Pet.suggestedName(for:)).contains(trimmed) && !trimmed.isEmpty
        withAnimation(Theme.bouncy) {
            look = option
            if !typedOwn { name = Pet.suggestedName(for: option) }
        }
    }

    private func next() {
        guard !trimmed.isEmpty else { return }
        store.state.pet = Pet(name: trimmed, look: look)
        focused = false
        onNext()
    }
}

/// One big card with the pup waving (or standing) and "Boy" / "Girl" under it.
private struct PupChoice: View {
    let look: PetLook
    let selected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                BuddyView(pose: selected ? .waving : .idle)
                    .environment(\.buddyLook, look)
                    .frame(maxWidth: .infinity, maxHeight: 230)
                    .allowsHitTesting(false)
                Text(look == .boy ? "Boy" : "Girl")
                    .font(.buddy(20, .heavy))
                    .foregroundStyle(Color.deepTeal)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: Theme.corner)
                    .fill(selected ? Color.paper : Color.cream)
                    .shadow(color: .deepTeal.opacity(selected ? 0.15 : 0.06), radius: 8, y: 3)
            )
            .overlay(
                RoundedRectangle(cornerRadius: Theme.corner)
                    .strokeBorder(Color.deepTeal, lineWidth: selected ? 3 : 0)
            )
            .scaleEffect(selected ? 1 : 0.96)
            .animation(Theme.bouncy, value: selected)
        }
        .buttonStyle(SquishStyle())
        .accessibilityLabel(look == .boy ? "Boy pup" : "Girl pup")
        .accessibilityAddTraits(selected ? .isSelected : [])
    }
}
