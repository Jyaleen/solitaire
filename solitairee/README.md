# KotobaMatch 言葉マッチ
### Japanese Vocabulary Card Game for iPad

A solitaire-style vocabulary sorting game. All words are shuffled into one deck —
flip cards one at a time and sort them into the correct topic column.

---

## Project Structure

```
KotobaMatch/
├── KotobaMatchApp.swift              # App entry point
├── ContentView.swift                 # Root navigation (menu ↔ game)
│
├── Models/
│   ├── Models.swift                  # Data structs (VocabLevel, VocabWord, GameCard…)
│   └── VocabularyData.swift          # ✏️  EDIT THIS FILE to add levels & words
│
├── ViewModels/
│   └── GameViewModel.swift           # All game logic
│
├── Views/
│   ├── LevelSelectView.swift         # Level picker screen
│   ├── GameBoardView.swift           # Main game board
│   ├── FoundationColumnView.swift    # Topic target columns (player sorts into these)
│   ├── CurrentCardView.swift         # The flipped card currently in play
│   ├── DeckPileView.swift            # Face-down draw pile
│   └── LevelCompleteView.swift       # Completion overlay with stats
│
└── Resources/
    └── Colors_README.md              # Color asset instructions
```

---

## Xcode Setup

1. Create a new Xcode project (SwiftUI · Swift · iPad / Universal · iOS 16+)
2. Drag all `.swift` files in, keeping the folder structure
3. Open `Assets.xcassets` → add the 6 named Color Sets from `Colors_README.md`
4. Build & run on an iPad simulator

---

## How to Play

1. **Pick a level** from the menu
2. **Tap the blue deck** to flip a card face-up — you'll see the Japanese, hiragana, romaji, and English
3. **Tap the correct topic column** to sort the card there
4. **Wrong column?** The column flashes red and the card goes back into the deck — try again!
5. Sort every card correctly to complete the level

---

## Adding Vocabulary  *(only edit `VocabularyData.swift`)*

### Add a word
```swift
VocabWord(
    japanese:  "紫",
    hiragana:  "むらさき",
    romaji:    "murasaki",
    english:   "purple"
)
```

### Add a topic
```swift
VocabTopic(name: "Weather", emoji: "☁️", words: [ ... ])
```

### Add a level
```swift
let level4 = VocabLevel(
    id: 4,
    name: "Upper Intermediate",
    description: "...",
    topics: [ ... ]
)
// Then add level4 to the allLevels array at the bottom of the file
```
