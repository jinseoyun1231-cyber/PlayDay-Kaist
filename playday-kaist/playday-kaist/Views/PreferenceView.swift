// 첫 번째 화면 — 좋아하는 활동들을 골라서 후보를 만듭니다.
import SwiftUI

struct PreferenceView: View {
    @EnvironmentObject var viewModel: PlayDayViewModel
    @Binding var path: NavigationPath

    var body: some View {
        // ⭐️ VStack을 빼고 ScrollView를 가장 바깥에 바로 둡니다!
        ScrollView {
            VStack(spacing: 16) {
                Text("좋아하는 활동을 골라줘")
                    .font(.title3.bold())
                    .padding(.top)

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
        }
        // ⭐️ 핵심 치트키: 하단 버튼 영역이 스크롤 뷰를 가리지 않도록 고정하는 안전구역 설정!
        // 네가 만든 예쁜 버튼을 이 아래에 그대로 넣어주면, 버튼 높이만큼 스크롤 영역이 자동으로 딱 차단돼.
        .safeAreaInset(edge: .bottom, spacing: 0) {
            VStack(spacing: 0) {
                NavigationLink(value: "ToRouletteView") {
                    Text("돌려돌려 돌림판!")
                        .font(.headline) // 원래 원했던 예쁜 글씨체!
                        .frame(maxWidth: .infinity)
                        .padding() // 원래의 도톰한 패딩!
                        .background(viewModel.selectedIds.isEmpty ? Color.gray : Color.purple)
                        .foregroundColor(.white)
                        .cornerRadius(12) // 원래의 깔끔한 라운드!
                }
                .disabled(viewModel.selectedIds.isEmpty)
                .padding() // 원래 들어가던 바깥 여백!
            }
            // 카드가 아래로 내려갈 때 버튼 뒤로 깔끔하게 숨도록 흰색 배경과 은은한 그림자만 얹어주기!
            .background(Color(.systemBackground))
            .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: -5)
        }
    }
}

struct ActivityChip: View {
    let activity: Activity
    let isSelected: Bool

    var body: some View {
        VStack(spacing: 4) {
            Text(activity.emoji).font(.system(size: 36))
            Text(activity.name).font(.subheadline)
        }
        .frame(maxWidth: .infinity, minHeight: 90)
        .background(isSelected ? Color.purple.opacity(0.2) : Color(.systemGray6))
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(isSelected ? Color.purple : Color.clear, lineWidth: 2)
        )
    }
}

// 프리뷰 에러 방지용
#Preview {
    PreferenceView(path: .constant(NavigationPath()))
        .environmentObject(PlayDayViewModel())
}
