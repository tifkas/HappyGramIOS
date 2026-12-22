import Foundation

/// Адрес веб-клиента HappyGram. Чтобы сменить сервер — поменяйте startURL и internalHosts.
enum AppConfig {
    static let startURL = URL(string: "https://app.happygram.online/")!
    static let internalHosts: Set<String> = [
        "happygram.online", "www.happygram.online", "app.happygram.online"
    ]

    static func isInternalHost(_ host: String) -> Bool {
        internalHosts.contains(host.lowercased())
    }

    static func isInternal(_ url: URL) -> Bool {
        isInternalHost(url.host ?? "")
    }
}
