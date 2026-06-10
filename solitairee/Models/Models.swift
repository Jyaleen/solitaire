import Foundation

// MARK: - Data Models

struct VocabLevel: Identifiable {
    let id: Int
    let name: String
    let description: String
    let topics: [VocabTopic]
}

struct VocabTopic: Identifiable {
    let id = UUID()
    let name: String
    let emoji: String
    let words: [VocabWord]
}

struct VocabWord: Identifiable {
    let id = UUID()
    let japanese: String   // Kanji / primary script
    let hiragana: String   // Hiragana or Katakana reading
    let romaji: String     // Romanized pronunciation
    let english: String    // English translation
}

// MARK: - Game State Models

struct GameCard: Identifiable {
    let id = UUID()
    let word: VocabWord
    var isMatched: Bool = false
    var columnIndex: Int   // which topic this card belongs to
}

struct TopicColumn: Identifiable {
    let id = UUID()
    let topic: VocabTopic
    var cards: [GameCard]
    var matchedCount: Int { cards.filter(\.isMatched).count }
    var totalCount: Int { cards.count }
    var isComplete: Bool { !cards.isEmpty && cards.allSatisfy(\.isMatched) }
}
