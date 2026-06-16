// 첫 번째 화면 — 좋아하는 활동들을 골라서 후보를 만듭니다.

import SwiftUI

struct PreferenceView: View {
    @EnvironmentObject var viewModel: PlayDayViewModel

    var body: some View {
        VStack(spacing: 16) {
            Text("좋아하는 활동을 골라줘")
                .font(.title3.bold())
                .padding(.top)

            ScrollView {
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

            NavigationLink {
                RouletteView().environmentObject(viewModel)
            } label: {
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
