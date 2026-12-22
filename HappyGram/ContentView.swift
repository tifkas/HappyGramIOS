import SwiftUI

struct ContentView: View {
    @StateObject private var model = WebModel()

    var body: some View {
        ZStack {
            Color(.systemBackground).ignoresSafeArea()
            HGWebView(model: model)
                .ignoresSafeArea()
            if model.failed {
                VStack(spacing: 14) {
                    Text("Нет соединения с сервером")
                        .font(.headline)
                    Text("No connection to the server")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    Button("Повторить / Retry") { model.reload() }
                        .buttonStyle(.borderedProminent)
                }
                .padding(28)
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20))
            } else if model.loading && !model.hasLoadedOnce {
                ProgressView()
            }
        }
    }
}
