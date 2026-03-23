import XCTest
@testable import PrimeBlitz

final class GameViewModelTests: XCTestCase {

    var game: GameViewModel!

    override func setUp() {
        super.setUp()
        game = GameViewModel()
    }

    // MARK: — Prime Detection Tests

    func test_knownPrimes() {
        let primes = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97]
        for p in primes {
            XCTAssertTrue(game.isPrime(p), "\(p) should be prime")
        }
    }

    func test_knownNonPrimes() {
        let nonPrimes = [1, 4, 6, 8, 9, 10, 12, 14, 15, 16, 18, 20, 21, 22, 24, 25]
        for n in nonPrimes {
            XCTAssertFalse(game.isPrime(n), "\(n) should NOT be prime")
        }
    }

    func test_edgeCases() {
        XCTAssertFalse(game.isPrime(0))
        XCTAssertFalse(game.isPrime(1))
        XCTAssertTrue(game.isPrime(2))
    }

    // MARK: — Game State Tests

    func test_startGame_resetsScore() {
        game.startGame()
        XCTAssertEqual(game.score, 0)
        XCTAssertTrue(game.isPlaying)
    }

    func test_correctAnswer_incrementsScore() {
        game.startGame()
        // Force a known prime
        game.currentNumber = 7
        game.answer(isPrime: true)
        XCTAssertEqual(game.score, 1)
    }

    func test_wrongAnswer_endsGame() {
        game.startGame()
        game.currentNumber = 7
        game.answer(isPrime: false) // wrong — 7 is prime
        XCTAssertFalse(game.isPlaying)
    }

    func test_bestScore_updatesOnNewHigh() {
        game.startGame()
        game.currentNumber = 2
        game.answer(isPrime: true)
        game.currentNumber = 3
        game.answer(isPrime: true)
        XCTAssertEqual(game.bestScore, 2)
    }
}
