import Foundation
import SwiftUICore
import Swift
struct TabModel: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let view: AnyView
}
