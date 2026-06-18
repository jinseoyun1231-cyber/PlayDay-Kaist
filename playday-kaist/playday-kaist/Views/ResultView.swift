// 세 번째 화면 — 뽑힌 활동과 챙길 것/피할 것 안내를 보여줍니다.

import SwiftUI

struct ResultView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var viewModel: PlayDayViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                if let picked = viewModel.pickedActivity {
                    Text("오늘은")
                        .font(.title3)
                        .foregroundColor(.secondary)
                        .padding(.top, 24)

                    Text(picked.emoji).font(.system(size: 80))
                    Text(picked.name).font(.largeTitle.bold())

                    VStack(alignment: .leading, spacing: 12) {
                        Label("챙기면 좋을 것", systemImage: "checkmark.circle.fill")
                            .font(.headline)
                            .foregroundColor(.green)
                        ForEach(picked.bringItems, id: \.self) { item in
                            Text("• \(item)")
                        }

                        Label("피하면 좋을 것", systemImage: "xmark.circle.fill")
                            .font(.headline)
                            .foregroundColor(.red)
                            .padding(.top, 8)
                        ForEach(picked.avoidWear, id: \.self) { item in
                            Text("• \(item)")
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    .padding(.horizontal)

                    Button {
                        viewModel.pickRandom()
                        dismiss()
                    } label: {
                        Text("다시 골라보기")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.purple)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal)
                    .padding(.top, 8)
                    Button{
                        if path.count >= 2 {
                            path.removeLast(2)
                        }
                    }
                    label: {
                        Text("만족스러워요.")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.purple)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal)
                    .padding(.top, 8)
                    } else {
                    Text("아직 골라진 활동이 없어요")
                        .padding(.top, 40)
                }
            }
        }
    }
}
