import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = GameViewModel(level: allLevels[0])
    @State private var selectedLevel: VocabLevel? = nil

    var body: some View {
        ZStack {
            if let level = selectedLevel {
                GameBoardView(viewModel: viewModel) {
                    withAnimation(.easeInOut(duration: 0.35)) {
                        selectedLevel = nil
                    }
                }
                .transition(.asymmetric(
                    insertion: .move(edge: .trailing),
                    removal: .move(edge: .trailing)
                ))
                .onAppear {
                    viewModel.startGame(level: level)
                }
            } else {
                LevelSelectView(selectedLevel: $selectedLevel)
                    .transition(.asymmetric(
                        insertion: .move(edge: .leading),
                        removal: .move(edge: .leading)
                    ))
            }
        }
        .animation(.easeInOut(duration: 0.35), value: selectedLevel?.id)
    }
}
