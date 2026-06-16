// 메인 화면.
// NavigationStack 으로 PreferenceView → RouletteView → ResultView 로 이어집니다.
// ViewModel 은 한 번만 만들어서 자식 화면에 EnvironmentObject 로 전달.

import SwiftUI

@main // 👈 여기에 @main이 붙어야 해요!
struct MySwiftUIApp: App { // View가 아니라 'App' 프로토콜을 사용합니다.
    var body: some Scene {
        WindowGroup {
            ContentView() // 👈 앱이 켜지면 ContentView를 보여줘!
        }
    }
}
struct ContentView: View {
    @StateObject private var viewModel = PlayDayViewModel()

    var body: some View {
        NavigationStack {
            PreferenceView()
                .environmentObject(viewModel)
                .navigationTitle("오늘은 뭐하고 놀지?")
        }
    }
}

#Preview {
    ContentView()
}
