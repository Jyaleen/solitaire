import SwiftUI
import Combine

class GameViewModel: ObservableObject {

    // MARK: - Published State
    @Published var topicColumns: [TopicColumn] = []   // the 4 foundation columns
    @Published var deck: [GameCard] = []              // remaining face-down cards
    @Published var currentCard: GameCard? = nil       // the one flipped-up card in play
    @Published var movesUsed: Int = 0
    @Published var mistakes: Int = 0
    @Published var isLevelComplete: Bool = false
    @Published var wrongColumnFlash: UUID? = nil      // column ID to flash red on wrong guess
    @Published var selectedLevel: VocabLevel

    // MARK: - Init
    init(level: VocabLevel = allLevels[0]) {
        self.selectedLevel = level
        startGame(level: level)
    }

    // MARK: - Game Setup

    func startGame(level: VocabLevel) {
        selectedLevel = level
        movesUsed = 0
        mistakes = 0
        isLevelComplete = false
        currentCard = nil
        wrongColumnFlash = nil

        // Use up to 4 topics as foundation columns
        let activeTopics = Array(level.topics.prefix(4))

        // Build empty foundation columns
        topicColumns = activeTopics.map { topic in
            TopicColumn(topic: topic, cards: [])
        }

        // Shuffle ALL words from all active topics into one deck
        var allCards: [GameCard] = []
        activeTopics.enumerated().forEach { index, topic in
            topic.words.forEach { word in
                allCards.append(GameCard(word: word, columnIndex: index))
            }
        }
        deck = allCards.shuffled()
    }

    func restartGame() {
        startGame(level: selectedLevel)
    }

    // MARK: - Core Gameplay

    /// Flip the top card from the deck into the "in play" position
    func flipNextCard() {
        guard currentCard == nil, !deck.isEmpty else { return }
        withAnimation(.spring(response: 0.4, dampingFraction: 0.75)) {
            currentCard = deck.removeFirst()
        }
        movesUsed += 1
    }

    /// Player taps a topic column to place the current card there
    func placeCard(in columnIndex: Int) {
        guard var card = currentCard else { return }
        movesUsed += 1

        if card.columnIndex == columnIndex {
            // ✅ Correct!
            card.isMatched = true
            withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                topicColumns[columnIndex].cards.append(card)
                currentCard = nil
            }
            checkLevelComplete()
        } else {
            // ❌ Wrong — flash the column, put card back into deck at random position
            mistakes += 1
            withAnimation {
                wrongColumnFlash = topicColumns[columnIndex].id
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                withAnimation { self.wrongColumnFlash = nil }
            }
            // Reinsert card back into a random spot in the remaining deck
            withAnimation(.easeInOut(duration: 0.3)) {
                let insertAt = Int.random(in: 0...max(0, deck.count))
                var returnCard = card
                returnCard = GameCard(word: card.word, columnIndex: card.columnIndex)
                deck.insert(returnCard, at: insertAt)
                currentCard = nil
            }
        }
    }

    // MARK: - Computed Helpers

    var deckIsEmpty: Bool { deck.isEmpty }
    var hasCurrentCard: Bool { currentCard != nil }

    var totalCards: Int { topicColumns.reduce(0) { $0 + $1.totalCount } + deck.count + (currentCard == nil ? 0 : 1) }
    var sortedCards: Int { topicColumns.reduce(0) { $0 + $1.matchedCount } }
    var progressText: String { "\(sortedCards)/\(totalCards)" }

    private func checkLevelComplete() {
        isLevelComplete = deck.isEmpty && currentCard == nil && topicColumns.allSatisfy { $0.isComplete }
    }
}
