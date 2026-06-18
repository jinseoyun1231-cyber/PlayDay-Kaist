// 화면(View) 과 데이터(Model) 사이를 이어주는 ViewModel.
// 활동 목록 로드, 사용자가 고른 취향 저장, 돌림판 결과 뽑기 등 "로직" 을 담당합니다.

import SwiftUI
import Combine

@MainActor
final class PlayDayViewModel: ObservableObject {
    @Published var activities: [Activity] = []
    @Published var selectedIds: Set<String> = []
    @Published var pickedActivity: Activity?

    init() {
        loadActivities()
    }

    func loadActivities() {
        guard let url = Bundle.main.url(forResource: "activities", withExtension: "json"),
                let data = try? Data(contentsOf: url),
                let list = try? JSONDecoder().decode([Activity].self, from: data) else {
            print("⚠️ activities.json 을 불러오지 못했습니다.")
            return
        }
        activities = list
    }

    func toggleSelection(_ id: String) {
        if selectedIds.contains(id) {
            selectedIds.remove(id)
        } else {
            selectedIds.insert(id)
        }
    }

    func pickRandom() {
        let pool = activities.filter { selectedIds.contains($0.id) }
        guard !pool.isEmpty else { return }
        pickedActivity = pool.randomElement()
    }

    func reset() {
        pickedActivity = nil
        selectedIds.removeAll()
    }
}
