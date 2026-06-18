import SwiftUI

struct HomeView: View {
    // 1. 진짜 네비게이션 경로 바구니
    @State private var path = NavigationPath()
    
    // ⭐️ 2. 대장 뷰모델을 여기서 생성해서 아래 자식들에게 다 공유해 줄 거야!
    @StateObject private var viewModel = PlayDayViewModel()
    
    var body: some View {
        NavigationStack(path: $path) {
            VStack {
                Text("🕺")
                    .font(.system(size: 60))
                
                NavigationLink(value: "ToContentView") {
                    Text("PlayDay")
                        .font(.largeTitle.bold())
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.purple)
                        .cornerRadius(20)
                }
            }
            // ⭐️ 3. 여기서 모든 화면 전환 신호(String)를 한방에 처리해!
            .navigationDestination(for: String.self) { value in
                if value == "ToContentView" {
                    ContentView(path: $path)
                        .environmentObject(viewModel) // 뷰모델 배달!
                } else if value == "ToRouletteView" {
                    RouletteView(path: $path)
                        .environmentObject(viewModel) // 뷰모델 배달!
                } else if value == "ToResultView" {
                    ResultView(path: $path)
                        .environmentObject(viewModel) // 뷰모델 배달!
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
