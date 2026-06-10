import SwiftUI

struct LevelSelectView: View {
    @Binding var selectedLevel: VocabLevel?

    var body: some View {
        ZStack {
            Color("BoardGreen")
                .ignoresSafeArea()

            VStack(spacing: 32) {

                // Header
                VStack(spacing: 8) {
                    Text("言葉マッチ")
                        .font(.system(size: 42, weight: .bold))
                        .foregroundColor(.white)
                    Text("Kotoba Match")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.white.opacity(0.7))
                    Text("Japanese Vocabulary")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.5))
                }
                .padding(.top, 40)

                // Level grid
                LazyVGrid(
                    columns: Array(repeating: GridItem(.fixed(260), spacing: 20), count: 2),
                    spacing: 20
                ) {
                    ForEach(allLevels) { level in
                        LevelCard(level: level) {
                            selectedLevel = level
                        }
                    }
                }
                .padding(.horizontal, 40)

                Spacer()
            }
        }
    }
}

// MARK: - Individual level card

struct LevelCard: View {
    let level: VocabLevel
    let onSelect: () -> Void

    var body: some View {
        Button(action: onSelect) {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Text("Level \(level.id)")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundColor(Color("AccentGreen"))
                    Spacer()
                    Image(systemName: "chevron.right.circle.fill")
                        .foregroundColor(Color("AccentGreen").opacity(0.6))
                }

                Text(level.name)
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.primary)

                Text(level.description)
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)

                Divider()

                // Topic previews
                VStack(alignment: .leading, spacing: 4) {
                    ForEach(level.topics.prefix(3)) { topic in
                        HStack(spacing: 6) {
                            Text(topic.emoji)
                                .font(.system(size: 14))
                            Text(topic.name)
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(.secondary)
                            Text("· \(topic.words.count) words")
                                .font(.system(size: 11))
                                .foregroundColor(.secondary.opacity(0.7))
                        }
                    }
                    if level.topics.count > 3 {
                        Text("+ \(level.topics.count - 3) more topics")
                            .font(.system(size: 11))
                            .foregroundColor(.secondary.opacity(0.5))
                    }
                }
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color("CardBack"))
                    .shadow(color: .black.opacity(0.12), radius: 10, x: 0, y: 4)
            )
        }
        .buttonStyle(ScaleButtonStyle())
    }
}
