import SwiftUI

/// The face-up card currently in play — player must sort this into a column
struct CurrentCardView: View {
    let card: GameCard?

    var body: some View {
        ZStack {
            // Empty slot
            RoundedRectangle(cornerRadius: 18)
                .fill(Color.white.opacity(0.06))
                .overlay(
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(Color.white.opacity(0.2), style: StrokeStyle(lineWidth: 1.5, dash: [6]))
                )
                .frame(width: 155, height: 210)

            if let card = card {
                // Face-up vocab card
                VStack(spacing: 10) {
                    // Japanese (big)
                    Text(card.word.japanese)
                        .font(.system(size: 44, weight: .bold))
                        .foregroundColor(.primary)

                    Divider().padding(.horizontal, 16)

                    // Hiragana
                    Text(card.word.hiragana)
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(.primary)

                    // Romaji
                    Text(card.word.romaji)
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)

                    // English translation
                    Text(card.word.english.capitalized)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(Color("AccentGreen"))
                }
                .padding(16)
                .frame(width: 155, height: 210)
                .background(
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color("CardBack"))
                        .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 5)
                )
                .transition(.asymmetric(
                    insertion: .move(edge: .bottom).combined(with: .opacity),
                    removal: .move(edge: .top).combined(with: .opacity)
                ))
                .id(card.id) // force transition on card change
            }
        }
        .animation(.spring(response: 0.4, dampingFraction: 0.75), value: card?.id)
    }
}
