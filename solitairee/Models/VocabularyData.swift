import Foundation

// ============================================================
//  VOCABULARY DATA — Edit this file to add levels & words
// ============================================================
//
//  HOW TO ADD A NEW LEVEL:
//  1. Create a new static let below (copy an existing one)
//  2. Add it to the `allLevels` array at the bottom
//
//  HOW TO ADD A WORD:
//  VocabWord(
//      japanese:   "犬",           // Kanji / word in Japanese script
//      hiragana:   "いぬ",          // Hiragana or Katakana reading
//      romaji:     "inu",          // Romanized pronunciation
//      english:    "dog"           // English translation
//  )
//
//  HOW TO ADD A TOPIC:
//  VocabTopic(
//      name:   "Animals",         // Displayed on the topic card (in English)
//      emoji:  "🐾",              // Shown as the topic icon
//      words:  [ ... ]            // Array of VocabWords
//  )
// ============================================================


// MARK: - Level 1 · Absolute Beginner

let level1 = VocabLevel(
    id: 1,
    name: "Beginner",
    description: "Essential everyday words",
    topics: [

        VocabTopic(name: "Colors", emoji: "🎨", words: [
            VocabWord(japanese: "赤",     hiragana: "あか",       romaji: "aka",      english: "red"),
            VocabWord(japanese: "青",     hiragana: "あお",       romaji: "ao",       english: "blue"),
            VocabWord(japanese: "黄色",   hiragana: "きいろ",     romaji: "kiiro",    english: "yellow"),
            VocabWord(japanese: "緑",     hiragana: "みどり",     romaji: "midori",   english: "green"),
            VocabWord(japanese: "白",     hiragana: "しろ",       romaji: "shiro",    english: "white"),
            VocabWord(japanese: "黒",     hiragana: "くろ",       romaji: "kuro",     english: "black"),
        ]),

        VocabTopic(name: "Animals", emoji: "🐾", words: [
            VocabWord(japanese: "犬",     hiragana: "いぬ",       romaji: "inu",      english: "dog"),
            VocabWord(japanese: "猫",     hiragana: "ねこ",       romaji: "neko",     english: "cat"),
            VocabWord(japanese: "鳥",     hiragana: "とり",       romaji: "tori",     english: "bird"),
            VocabWord(japanese: "魚",     hiragana: "さかな",     romaji: "sakana",   english: "fish"),
            VocabWord(japanese: "うさぎ", hiragana: "うさぎ",     romaji: "usagi",    english: "rabbit"),
            VocabWord(japanese: "馬",     hiragana: "うま",       romaji: "uma",      english: "horse"),
        ]),

        VocabTopic(name: "Numbers", emoji: "🔢", words: [
            VocabWord(japanese: "一",     hiragana: "いち",       romaji: "ichi",     english: "one"),
            VocabWord(japanese: "二",     hiragana: "に",         romaji: "ni",       english: "two"),
            VocabWord(japanese: "三",     hiragana: "さん",       romaji: "san",      english: "three"),
            VocabWord(japanese: "四",     hiragana: "し・よん",   romaji: "shi/yon",  english: "four"),
            VocabWord(japanese: "五",     hiragana: "ご",         romaji: "go",       english: "five"),
            VocabWord(japanese: "六",     hiragana: "ろく",       romaji: "roku",     english: "six"),
            VocabWord(japanese: "七",     hiragana: "しち・なな", romaji: "shichi",   english: "seven"),
            VocabWord(japanese: "八",     hiragana: "はち",       romaji: "hachi",    english: "eight"),
            VocabWord(japanese: "九",     hiragana: "く・きゅう", romaji: "ku/kyuu",  english: "nine"),
            VocabWord(japanese: "十",     hiragana: "じゅう",     romaji: "juu",      english: "ten"),
        ]),

        VocabTopic(name: "Food", emoji: "🍱", words: [
            VocabWord(japanese: "ご飯",   hiragana: "ごはん",     romaji: "gohan",    english: "rice / meal"),
            VocabWord(japanese: "水",     hiragana: "みず",       romaji: "mizu",     english: "water"),
            VocabWord(japanese: "パン",   hiragana: "パン",       romaji: "pan",      english: "bread"),
            VocabWord(japanese: "肉",     hiragana: "にく",       romaji: "niku",     english: "meat"),
            VocabWord(japanese: "卵",     hiragana: "たまご",     romaji: "tamago",   english: "egg"),
            VocabWord(japanese: "魚",     hiragana: "さかな",     romaji: "sakana",   english: "fish"),
        ]),

    ]
)


// MARK: - Level 2 · Elementary
// ── Add your Level 2 topics & words here ──────────────────

let level2 = VocabLevel(
    id: 2,
    name: "Elementary",
    description: "Common nouns & simple verbs",
    topics: [

        VocabTopic(name: "Family", emoji: "👨‍👩‍👧‍👦", words: [
            VocabWord(japanese: "お母さん", hiragana: "おかあさん", romaji: "okaasan",  english: "mother"),
            VocabWord(japanese: "お父さん", hiragana: "おとうさん", romaji: "otousan",  english: "father"),
            VocabWord(japanese: "兄",       hiragana: "あに",       romaji: "ani",      english: "older brother"),
            VocabWord(japanese: "姉",       hiragana: "あね",       romaji: "ane",      english: "older sister"),
            VocabWord(japanese: "弟",       hiragana: "おとうと",   romaji: "otouto",   english: "younger brother"),
            VocabWord(japanese: "妹",       hiragana: "いもうと",   romaji: "imouto",   english: "younger sister"),
        ]),

        VocabTopic(name: "Body", emoji: "🧍", words: [
            VocabWord(japanese: "頭",     hiragana: "あたま",     romaji: "atama",    english: "head"),
            VocabWord(japanese: "目",     hiragana: "め",         romaji: "me",       english: "eye"),
            VocabWord(japanese: "耳",     hiragana: "みみ",       romaji: "mimi",     english: "ear"),
            VocabWord(japanese: "口",     hiragana: "くち",       romaji: "kuchi",    english: "mouth"),
            VocabWord(japanese: "手",     hiragana: "て",         romaji: "te",       english: "hand"),
            VocabWord(japanese: "足",     hiragana: "あし",       romaji: "ashi",     english: "foot / leg"),
        ]),

        // ── Paste more topics here ──
        // VocabTopic(name: "...", emoji: "...", words: [ ... ]),

    ]
)


// MARK: - Level 3 · Intermediate
// ── Add your Level 3 topics & words here ──────────────────

let level3 = VocabLevel(
    id: 3,
    name: "Intermediate",
    description: "Verbs, adjectives & daily phrases",
    topics: [

        // ── Paste topics here ──
        // VocabTopic(name: "...", emoji: "...", words: [ ... ]),

        VocabTopic(name: "Verbs", emoji: "⚡️", words: [
            VocabWord(japanese: "食べる", hiragana: "たべる",   romaji: "taberu",   english: "to eat"),
            VocabWord(japanese: "飲む",   hiragana: "のむ",     romaji: "nomu",     english: "to drink"),
            VocabWord(japanese: "行く",   hiragana: "いく",     romaji: "iku",      english: "to go"),
            VocabWord(japanese: "来る",   hiragana: "くる",     romaji: "kuru",     english: "to come"),
            VocabWord(japanese: "見る",   hiragana: "みる",     romaji: "miru",     english: "to see / watch"),
            VocabWord(japanese: "聞く",   hiragana: "きく",     romaji: "kiku",     english: "to listen / ask"),
        ]),

    ]
)


// MARK: - Level 4+ · Add your own ─────────────────────────
//
// let level4 = VocabLevel(
//     id: 4,
//     name: "Advanced",
//     description: "...",
//     topics: [ ... ]
// )


// ============================================================
//  MASTER LIST — add new levels here to make them appear in app
// ============================================================

let allLevels: [VocabLevel] = [
    level1,
    level2,
    level3,
    // level4,
]
