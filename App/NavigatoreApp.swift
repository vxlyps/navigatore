import SwiftUI

@main
struct NavigatoreApp: App {
    var body: some Scene { WindowGroup { Schermata() } }
}

/// App vuota: serve solo a provare installazione e rinnovo sull'iPhone.
struct Schermata: View {
    private let versione = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "?"
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack(spacing: 24) {
                Image(systemName: "arrow.turn.up.right").font(.system(size: 120, weight: .black)).foregroundStyle(.white)
                Text("Navigatore").font(.largeTitle.bold()).foregroundStyle(.white)
                Text("Installata. Versione \(versione)").foregroundStyle(.cyan)
            }
        }
    }
}
