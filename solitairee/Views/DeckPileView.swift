import SwiftUI

struct DeckPileView: View {
    let cardCount: Int
    let onFlip: () -> Void
    let disabled: Bool

    var body: some View {
        Button(action: onFlip) {
            ZStack {
                // Shadow stack layers
                ForEach(0..<min(cardCount, 4), id: \.self) { i in
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color("CardBlue"))
                        .frame(width: 110, height: 150)
                        .offset(x: CGFloat(i) * -2, y: CGFloat(i) * -2)
                        .opacity(0.6 + Double(i) * 0.1)
                }

                // Top card
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color("CardBlue"))
                    .frame(width: 110, height: 150)
                    .overlay(DiamondPattern().opacity(0.2).clipShape(RoundedRectangle(cornerRadius: 16)))
                    .overlay(
                        VStack(spacing: 6) {
                            Image(systemName: cardCount > 0 ? "hand.tap.fill" : "checkmark.circle.fill")
                                .font(.system(size: 24))
                                .foregroundColor(.white.opacity(0.9))
                            Text(cardCount > 0 ? "Flip" : "Done!")
                                .font(.system(size: 15, weight: .bold))
                                .foregroundColor(.white)
                        }
                    )
                    .shadow(color: .black.opacity(0.2), radius: 6, x: 0, y: 3)
            }
        }
        .buttonStyle(ScaleButtonStyle())
        .disabled(disabled || cardCount == 0)
        .opacity(disabled ? 0.5 : 1.0)
        .animation(.easeInOut(duration: 0.2), value: disabled)
    }
}

// MARK: - Decorative diamond pattern

struct DiamondPattern: View {
    var body: some View {
        Canvas { context, size in
            let spacing: CGFloat = 14
            let cols = Int(size.width / spacing) + 2
            let rows = Int(size.height / spacing) + 2
            for row in 0..<rows {
                for col in 0..<cols {
                    let x = CGFloat(col) * spacing + (row % 2 == 0 ? 0 : spacing / 2)
                    let y = CGFloat(row) * spacing
                    var path = Path()
                    let s: CGFloat = 5
                    path.move(to: CGPoint(x: x, y: y - s))
                    path.addLine(to: CGPoint(x: x + s, y: y))
                    path.addLine(to: CGPoint(x: x, y: y + s))
                    path.addLine(to: CGPoint(x: x - s, y: y))
                    path.closeSubpath()
                    context.fill(path, with: .color(.white))
                }
            }
        }
    }
}

// MARK: - Scale press button style

struct ScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.94 : 1.0)
            .animation(.easeInOut(duration: 0.12), value: configuration.isPressed)
    }
}
