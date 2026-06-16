// 두 번째 화면 — 돌림판을 돌려서 활동을 하나 뽑습니다.
// 회전 애니메이션 1.5초 후 ResultView 로 자동 이동.

import SwiftUI

struct RouletteView: View {
    @EnvironmentObject var viewModel: PlayDayViewModel
    @State private var rotation: Double = 0
    @State private var isSpinning = false
    @State private var showResult = false

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Text("🎰")
                .font(.system(size: 100))
                .rotationEffect(.degrees(rotation))
                .animation(.easeOut(duration: 1.5), value: rotation)

            Spacer()

            Button {
                spin()
            } label: {
                Text(isSpinning ? "돌리는 중..." : "돌리기!")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(isSpinning ? Color.gray : Color.purple)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            .disabled(isSpinning)
            .padding(.horizontal)
        }
        .padding(.bottom, 40)
        .navigationDestination(isPresented: $showResult) {
            ResultView().environmentObject(viewModel)
        }
    }

    private func spin() {
        isSpinning = true
        rotation += 720 + Double.random(in: 0...360)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            viewModel.pickRandom()
            isSpinning = false
            showResult = true
        }
    }
}
