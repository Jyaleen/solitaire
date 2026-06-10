import SwiftUI

/// The topic column that acts as a "foundation" — player sorts cards into these
struct FoundationColumnView: View {
    let column: TopicColumn
    let isFlashing: Bool
    let canReceive: Bool
    let onTap: () -> Void

    private var stackHeight: CGFloat {
        let base: CGFloat = 200
        let extra = CGFloat(min(column.cards.count, 6)) * 18
        return base + extra
    }

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 0) {

                // Topic header badge
                VStack(spacing: 2) {
                    Text(column.topic.emoji)
                        .font(.title2)
                    Text(column.topic.name)
                        .font(.system(size: 13, weight: .bold))
                        .foregroundColor(.white)
                    Text("\(column.cards.count) sorted")
                        .font(.system(size: 11))
                        .foregroundColor(.white.opacity(0.7))
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 8)
                .frame(maxWidth: .infinity)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(column.isComplete ? Color.green.opacity(0.7) : Color("TopicBadge"))
                )
                .padding(.bottom, 10)

                // Card stack area
                ZStack(alignment: .top) {
                    // Empty slot outline
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(
                            isFlashing ? Color.red :
                            canReceive ? Color.white.opacity(0.5) : Color.white.opacity(0.15),
                            style: StrokeStyle(lineWidth: 2, dash: canReceive && column.cards.isEmpty ? [6] : [])
                        )
                        .frame(height: 170)
                        .background(
                            RoundedRectangle(cornerRadius: 14)
                                .fill(
                                    isFlashing ? Color.red.opacity(0.15) :
                                    canReceive ? Color.white.opacity(0.06) : Color.clear
                                )
                        )

                    // Stacked sorted cards (fanned down)
                    if !column.cards.isEmpty {
                        ForEach(Array(column.cards.enumerated()), id: \.element.id) { i, card in
                            MiniSortedCard(word: card.word)
                                .offset(y: CGFloat(i) * 20)
                                .zIndex(Double(i))
                        }
                    } else if canReceive {
                        VStack(spacing: 4) {
                            Image(systemName: "arrow.down.circle")
                                .font(.system(size: 22))
                                .foregroundColor(.white.opacity(0.35))
                            Text("Drop here")
                                .font(.system(size: 11))
                                .foregroundColor(.white.opacity(0.35))
                        }
                        .frame(height: 170)
                    }
                }
                .frame(height: stackHeight, alignment: .top)
            }
        }
        .buttonStyle(ScaleButtonStyle())
        .disabled(!canReceive)
        .animation(.easeInOut(duration: 0.2), value: isFlashing)
        .frame(maxWidth: .infinity)
    }
}

/// A small card shown in the sorted stack
struct MiniSortedCard: View {
    let word: VocabWord

    var body: some View {
        VStack(spacing: 2) {
            Text(word.japanese)
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.primary)
            Text(word.english)
                .font(.system(size: 10))
                .foregroundColor(.secondary)
        }
        .frame(width: 130, height: 60)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(Color("CardBack"))
                .shadow(color: .black.opacity(0.12), radius: 3, x: 0, y: 2)
        )
    }
}
