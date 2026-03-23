import SwiftUI

// MARK: — Stat Box
struct StatBox: View {
    let label: String
    let value: String

    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundColor(.white)
            Text(label)
                .font(.caption)
                .foregroundColor(.white.opacity(0.7))
        }
    }
}

// MARK: — Circular Timer Ring
struct TimerRing: View {
    let timeRemaining: Double
    let totalTime: Double

    private var progress: Double { timeRemaining / totalTime }

    private var ringColor: Color {
        if progress > 0.5 { return .green }
        if progress > 0.25 { return .yellow }
        return .red
    }

    var body: some View {
        ZStack {
            Circle()
                .stroke(.white.opacity(0.2), lineWidth: 8)
                .frame(width: 70, height: 70)

            Circle()
                .trim(from: 0, to: progress)
                .stroke(ringColor, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                .frame(width: 70, height: 70)
                .rotationEffect(.degrees(-90))
                .animation(.linear(duration: 0.1), value: timeRemaining)

            Text(String(format: "%.1f", timeRemaining))
                .font(.system(size: 16, weight: .semibold, design: .rounded))
                .foregroundColor(.white)
        }
    }
}

// MARK: — Answer Button
struct AnswerButton: View {
    let label: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
                .background(color.opacity(0.85))
                .cornerRadius(16)
                .shadow(color: color.opacity(0.4), radius: 8, x: 0, y: 4)
        }
    }
}
