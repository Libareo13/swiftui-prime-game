import SwiftUI

struct ContentView: View {
    @StateObject private var game = GameViewModel()

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.indigo.opacity(0.85), Color.purple.opacity(0.9)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 32) {
                // Header
                VStack(spacing: 4) {
                    Text("Prime Blitz")
                        .font(.system(size: 40, weight: .black, design: .rounded))
                        .foregroundColor(.white)
                    Text("Is it prime?")
                        .font(.title3)
                        .foregroundColor(.white.opacity(0.7))
                }

                // Score + Timer row
                HStack(spacing: 40) {
                    StatBox(label: "Score", value: "\(game.score)")
                    TimerRing(timeRemaining: game.timeRemaining, totalTime: 5)
                    StatBox(label: "Best", value: "\(game.bestScore)")
                }

                // Number display
                ZStack {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(.white.opacity(0.15))
                        .frame(width: 180, height: 180)
                    Text("\(game.currentNumber)")
                        .font(.system(size: 72, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                }

                // Answer buttons
                HStack(spacing: 20) {
                    AnswerButton(label: "✓ Prime", color: .green) {
                        game.answer(isPrime: true)
                    }
                    AnswerButton(label: "✗ Not Prime", color: .red) {
                        game.answer(isPrime: false)
                    }
                }
                .disabled(!game.isPlaying)

                // Start / Restart
                if !game.isPlaying {
                    Button(action: game.startGame) {
                        Text(game.score == 0 ? "Start Game" : "Play Again")
                            .font(.headline)
                            .foregroundColor(.indigo)
                            .padding(.horizontal, 40)
                            .padding(.vertical, 14)
                            .background(.white)
                            .cornerRadius(30)
                    }
                }
            }
            .padding()
        }
        // Time's up alert
        .alert("Time's Up! ⏱️", isPresented: $game.showTimeAlert) {
            Button("Play Again") { game.startGame() }
            Button("Quit", role: .cancel) { }
        } message: {
            Text("Your score: \(game.score)\nBest score: \(game.bestScore)")
        }
        // Wrong answer alert
        .alert("Wrong! ❌", isPresented: $game.showWrongAlert) {
            Button("Continue") { }
        } message: {
            Text("\(game.lastNumber) is \(game.lastNumberIsPrime ? "prime" : "not prime").")
        }
    }
}
