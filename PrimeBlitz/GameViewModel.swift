import Foundation
import Combine

class GameViewModel: ObservableObject {
    @Published var currentNumber: Int = 0
    @Published var score: Int = 0
    @Published var bestScore: Int = 0
    @Published var timeRemaining: Double = 5.0
    @Published var isPlaying: Bool = false
    @Published var showTimeAlert: Bool = false
    @Published var showWrongAlert: Bool = false
    @Published var lastNumber: Int = 0
    @Published var lastNumberIsPrime: Bool = false

    private var timer: AnyCancellable?
    private let totalTime: Double = 5.0

    // MARK: — Game Control

    func startGame() {
        score = 0
        isPlaying = true
        showTimeAlert = false
        showWrongAlert = false
        nextNumber()
    }

    func answer(isPrime userSaidPrime: Bool) {
        let correct = isPrime(currentNumber) == userSaidPrime
        if correct {
            score += 1
            if score > bestScore { bestScore = score }
            nextNumber()
        } else {
            lastNumber = currentNumber
            lastNumberIsPrime = isPrime(currentNumber)
            showWrongAlert = true
            endGame()
        }
    }

    // MARK: — Internals

    private func nextNumber() {
        currentNumber = Int.random(in: 2...99)
        resetTimer()
    }

    private func resetTimer() {
        timer?.cancel()
        timeRemaining = totalTime

        timer = Timer.publish(every: 0.1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self else { return }
                self.timeRemaining -= 0.1
                if self.timeRemaining <= 0 {
                    self.timeRemaining = 0
                    self.endGame(timeUp: true)
                }
            }
    }

    private func endGame(timeUp: Bool = false) {
        timer?.cancel()
        isPlaying = false
        if timeUp { showTimeAlert = true }
    }

    // MARK: — Prime Check

    func isPrime(_ n: Int) -> Bool {
        guard n >= 2 else { return false }
        if n == 2 { return true }
        if n % 2 == 0 { return false }
        for i in stride(from: 3, through: Int(Double(n).squareRoot()), by: 2) {
            if n % i == 0 { return false }
        }
        return true
    }
}
