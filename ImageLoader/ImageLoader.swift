import Foundation
import UIKit
import AppIntents
import Observation

@Observable
@MainActor
public final class Loader : Sendable {

  public var image = UIImage()

  public init() {}

  public func load() async throws {
    let seed = UUID()
    let url = URL(string: "https://picsum.photos/seed/\(seed.uuidString)/200/300")!
    let (data, _) = try await URLSession.shared.data(from: url)
    guard let image = UIImage(data: data) else {
      struct NoImageFromData: Error {}
      throw NoImageFromData()
    }
    self.image = image
  }
}
