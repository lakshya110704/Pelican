import SwiftUI
import WebKit

@main struct PelicanApp: App {
    var body: some Scene {
        WindowGroup {
            Game()
                .ignoresSafeArea()
                .background(Color(red: 0.063, green: 0.188, blue: 0.231))
                .statusBarHidden()
                .persistentSystemOverlays(.hidden)
                .defersSystemGestures(on: .bottom) // the buttons sit next to the home bar
        }
    }
}

/// The whole game is index.html, bundled with the app.
struct Game: UIViewRepresentable {
    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.userContentController.addUserScript(WKUserScript(
            source: "document.documentElement.dataset.app='ios'", injectionTime: .atDocumentStart, forMainFrameOnly: true))
        let web = WKWebView(frame: .zero, configuration: config)
        web.isOpaque = false
        web.backgroundColor = .clear
        web.scrollView.isScrollEnabled = false
        web.scrollView.contentInsetAdjustmentBehavior = .never
        web.navigationDelegate = context.coordinator
        #if DEBUG
        web.isInspectable = true
        #endif
        loadGame(web)
        return web
    }

    func updateUIView(_ web: WKWebView, context: Context) {}

    final class Coordinator: NSObject, WKNavigationDelegate {
        // iOS can end the page's process in the background; without this the app would come back blank
        func webViewWebContentProcessDidTerminate(_ web: WKWebView) { loadGame(web) }
    }
}

private func loadGame(_ web: WKWebView) {
    let page = Bundle.main.url(forResource: "index", withExtension: "html")!
    web.loadFileURL(page, allowingReadAccessTo: page)
}
