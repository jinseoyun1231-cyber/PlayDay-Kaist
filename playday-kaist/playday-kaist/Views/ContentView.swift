
import SwiftUI

@main
struct PlayDayApp: App { // 👈 앱의 진짜 시작점!
    var body: some Scene {
        WindowGroup {
            HomeView() // 앱이 켜지면 첫 화면인 HomeView를 보여줘요.
        }
    }
}

struct ContentView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var viewModel: PlayDayViewModel
    
    var body: some View {
        // 1. 전체 틀을 VStack으로 묶어서 내비게이션 바 아래 영역을 확실히 고정!
        VStack(spacing: 0) {
            
            // 2. 내비게이션 바 바로 밑에서부터 시작하는 스크롤 구역
            ScrollView(.vertical, showsIndicators: true) {
                VStack(spacing: 16) {
                    Text("좋아하는 활동을 골라줘")
                        .font(.title3.bold())
                        .padding(.top, 16)

                    LazyVGrid(
                        columns: [GridItem(.adaptive(minimum: 140))],
                        spacing: 12
                    ) {
                        ForEach(viewModel.activities) { activity in
                            Button {
                                viewModel.toggleSelection(activity.id)
                            } label: {
                                ActivityChip(
                                    activity: activity,
                                    isSelected: viewModel.selectedIds.contains(activity.id)
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.bottom, 24)
            }
            
            // 3. 하단에 완벽하게 안착하는 원본 디자인 버튼 영역
            VStack(spacing: 0) {
                NavigationLink(value: "ToRouletteView") {
                    Text("돌려돌려 돌림판!")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(viewModel.selectedIds.isEmpty ? Color.gray : Color.purple)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                .disabled(viewModel.selectedIds.isEmpty)
                .padding()
            }
            .background(Color(.systemBackground))
            .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: -5)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        // ⭐️ [범인 검거 및 해결] 여기에 타이틀과 보기 설정을 딱 붙여줘야 상단 바가 살아납니다!
        .navigationTitle("오늘은 뭐하고 놀지?")
        .navigationBarTitleDisplayMode(.inline) // 중앙에 깔끔하게 안착
    }
}

// ⭐️ [프리뷰 오류 완벽 해결] 에러 없이 내비 바까지 미리보기 띄우는 코드!
#Preview {
    NavigationStack {
        ContentView(path: .constant(NavigationPath()))
            .environmentObject(PlayDayViewModel()) // 가짜 데이터 주입으로 크래시 방지!
    }
}
