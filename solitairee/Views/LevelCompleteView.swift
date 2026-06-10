import SwiftUI

struct LevelCompleteView: View {
    let moves: Int
    let mistakes: Int
    let levelName: String
    let onReplay: () -> Void
    let onMenu: () -> Void

    var accuracy: Int {
        let total = moves
        guard total > 0 else { return 100 }
        return max(0, Int(Double(total - mistakes) / Double(total) * 100))
    }

    var body: some View {
        ZStack {
            Color.black.opacity(0.55).ignoresSafeArea()

            VStack(spacing: 24) {
                Text("🎉")
                    .font(.system(size: 64))

                Text("Level Complete!")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.white)

                Text(levelName)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white.opacity(0.7))

                HStack(spacing: 24) {
                    ResultStat(icon: "hand.tap.fill", value: "\(moves)", label: "moves", color: Color("AccentGreen"))
                    ResultStat(icon: "xmark.circle.fill", value: "\(mistakes)", label: "mistakes", color: .red.opacity(0.8))
                    ResultStat(icon: "checkmark.seal.fill", value: "\(accuracy)%", label: "accuracy", color: .yellow)
                }

                HStack(spacing: 16) {
                    Button(action: onMenu) {
                        Label("Levels", systemImage: "list.bullet")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 24)
                            .padding(.vertical, 12)
                            .background(Color.white.opacity(0.2))
                            .clipShape(Capsule())
                    }
                    Button(action: onReplay) {
                        Label("Play Again", systemImage: "arrow.clockwise")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 24)
                            .padding(.vertical, 12)
                            .background(Color("AccentGreen"))
                            .clipShape(Capsule())
                    }
                }
            }
            .padding(40)
            .background(
                RoundedRectangle(cornerRadius: 28)
                    .fill(Color.black.opacity(0.75))
                    .shadow(color: .black.opacity(0.3), radius: 20)
            )
            .padding(48)
        }
    }
}

struct ResultStat: View {
    let icon: String
    let value: String
    let label: String
    let color: Color

    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .foregroundColor(color)
                .font(.system(size: 20))
            Text(value)
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(.white)
            Text(label)
                .font(.system(size: 11))
                .foregroundColor(.white.opacity(0.6))
        }
    }
}
