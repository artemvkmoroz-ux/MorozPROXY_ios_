import Foundation
import VLESSKit
import VLESSKitTunnel

enum DelayTester {
    static let testURL = "https://www.gstatic.com/generate_204"

    static func measure(proxyLink: String) async -> Int64 {
        guard let link = ProxyLink(proxyLink) else { return -1 }
        return await Task.detached {
            do {
                let ms = try XrayCore.measureDelay(link)
                return ms > 0 ? ms : -1
            } catch {
                return -1
            }
        }.value
    }
}
