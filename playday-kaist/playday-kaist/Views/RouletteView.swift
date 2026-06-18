// 두 번째 화면 — 돌림판을 돌려서 활동을 하나 뽑습니다.
// 회전 애니메이션 1.5초 후 ResultView로 자동 이동.

import SwiftUI

struct RouletteView: View {
    @EnvironmentObject var viewModel: PlayDayViewModel
    @Binding var path: NavigationPath // ⭐️ 부모에게 받아온 진짜 레일!
    @State private var rotation: Double = 0
    @State private var isSpinning = false
    // ❌ 이제 Bool 값으로 화면을 띄우지 않으므로 showResult 변수는 필요 없어요!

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
        // ❌ 꼬임의 원인이던 .navigationDestination 블록을 여기서 완전히 지웠어!
    }

    private func spin() {
        isSpinning = true
        
        // ⭐️ 1. 버튼을 누르자마자 뷰모델에서 미리 결과를 뽑아둡니다! (데이터 선점)
        viewModel.pickRandom()
        
        rotation += 720 + Double.random(in: 0...360)
        
        // 1.5초 동안은 신나게 룰렛 도는 애니메이션만 보여주기 🎰
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            isSpinning = false
            
            // ⭐️ 2. 이미 데이터가 준비된 상태이므로 안심하고 화면을 넘깁니다!
            path.append("ToResultView")
        }
    }
}

// 프리뷰 에러 방지용
#Preview {
    NavigationStack {
        RouletteView(path: .constant(NavigationPath()))
            .environmentObject(PlayDayViewModel())
    }
}
