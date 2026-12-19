import SwiftUI
import VLESSKitTunnel

struct ContentView: View {
    @State private var result = "—"
    @State private var testing = false

    let demoLink = "vless://uuid@example.com:443?type=ws&security=tls&path=%2Fws#Demo"

    var body: some View {
        VStack(spacing: 24) {
            Image("AppIcon")
                .resizable()
                .frame(width: 80, height: 80)
                .clipShape(RoundedRectangle(cornerRadius: 18))

            Text("MorozPROXY")
                .font(.largeTitle)
                .fontWeight(.bold)

            Button("Проверить задержку (generate_204)") {
                testing = true
                Task {
                    let ms = await DelayTester.measure(proxyLink: demoLink)
                    result = ms > 0 ? "\(ms) мс" : "Ошибка"
                    testing = false
                }
            }
            .disabled(testing)

            Text(result)
                .font(.title2)
        }
        .padding()
    }
}
