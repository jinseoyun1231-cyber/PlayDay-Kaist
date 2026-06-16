// 활동(놀거리) 한 개의 데이터 모양.
// Codable: JSON ↔ struct 변환을 자동으로 해줍니다.
// Identifiable: SwiftUI 의 ForEach 에서 id 로 쓰입니다.

import Foundation

struct Activity: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let emoji: String
    let category: String      // "실내" or "실외"
    let bringItems: [String]
    let avoidWear: [String]
}
