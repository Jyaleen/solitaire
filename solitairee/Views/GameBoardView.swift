import SwiftUI

struct GameBoardView: View {
    @ObservedObject var viewModel: GameViewModel
    let onBackToMenu: () -> Void

    var body: some View {
        ZStack {
            Color("BoardGreen").ignoresSafeArea()

            VStack(spacing: 0) {

                // ── Top Bar ──────────────────────────────────
                HStack(alignment: .center) {
                    // Moves + mistakes
                    HStack(spacing: 16) {
                        StatBadge(label: "Moves", value: "\(viewModel.movesUsed)", color: Color("AccentGreen"))
                        StatBadge(label: "Mistakes", value: "\(viewModel.mistakes)", color: .red.opacity(0.85))
                    }

                    Spacer()

                    VStack(spacing: 2) {
                        Text("Level \(viewModel.selectedLevel.id) · \(viewModel.selectedLevel.name)")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.white)
                        Text(viewModel.progressText + " sorted")
                            .font(.system(size: 12))
                            .foregroundColor(.white.opacity(0.65))
                    }

                    Spacer()

                    HStack(spacing: 10) {
                        Button(action: { viewModel.restartGame() }) {
                            Image(systemName: "arrow.clockwise")
                                .topBarButton()
                        }
                        Button(action: onBackToMenu) {
                            Image(systemName: "list.bullet")
                                .topBarButton()
                        }
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)
                .padding(.bottom, 20)

                // ── Foundation Columns (topic targets) ───────
                HStack(alignment: .top, spacing: 16) {
                    ForEach(Array(viewModel.topicColumns.enumerated()), id: \.element.id) { index, column in
                        FoundationColumnView(
                            column: column,
                            isFlashing: viewModel.wrongColumnFlash == column.id,
                            canReceive: viewModel.hasCurrentCard
                        ) {
                            viewModel.placeCard(in: index)
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 28)

                // ── Deck + Current Card row ───────────────────
                HStack(alignment: .top, spacing: 40) {

                    // Face-down deck pile
                    VStack(spacing: 8) {
                        DeckPileView(
                            cardCount: viewModel.deck.count,
                            onFlip: { viewModel.flipNextCard() },
                            disabled: viewModel.hasCurrentCard
                        )
                        Text("\(viewModel.deck.count) left")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.white.opacity(0.6))
                    }

                    // Current flipped card (the one in play)
                    VStack(spacing: 8) {
                        CurrentCardView(card: viewModel.currentCard)
                        Text(viewModel.currentCard == nil ? "flip a card" : "tap a column ↑")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.white.opacity(0.6))
                            .animation(.easeInOut, value: viewModel.currentCard?.id)
                    }
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 20)

                // Instruction strip
                if !viewModel.hasCurrentCard && !viewModel.deckIsEmpty {
                    Text("Flip the next card, then tap the correct topic column to sort it")
                        .font(.system(size: 13))
                        .foregroundColor(.white.opacity(0.5))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)
                }

                Spacer(minLength: 0)
            }

            // ── Level Complete Overlay ────────────────────────
            if viewModel.isLevelComplete {
                LevelCompleteView(
                    moves: viewModel.movesUsed,
                    mistakes: viewModel.mistakes,
                    levelName: viewModel.selectedLevel.name,
                    onReplay: { viewModel.restartGame() },
                    onMenu: { onBackToMenu() }
                )
                .transition(.opacity.combined(with: .scale))
                .animation(.easeInOut(duration: 0.4), value: viewModel.isLevelComplete)
            }
        }
    }
}

// MARK: - Small helpers

struct StatBadge: View {
    let label: String
    let value: String
    let color: Color

    var body: some View {
        VStack(spacing: 2) {
            Text(label)
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(.white.opacity(0.75))
            Text(value)
                .font(.system(size: 26, weight: .bold))
                .foregroundColor(.white)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 8)
        .background(color)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

extension Image {
    func topBarButton() -> some View {
        self
            .font(.system(size: 17, weight: .medium))
            .foregroundColor(.white)
            .padding(11)
            .background(Color.white.opacity(0.15))
            .clipShape(RoundedRectangle(cornerRadius: 11))
    }
}
