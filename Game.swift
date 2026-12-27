import UIKit
import WebKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        let window = UIWindow(frame: UIScreen.main.bounds)
        window.rootViewController = RaceController()
        window.makeKeyAndVisible()
        self.window = window
        return true
    }
}

final class RaceController: UIViewController, WKScriptMessageHandler {
    private var game: WKWebView!
    override var prefersStatusBarHidden: Bool { true }
    override var prefersHomeIndicatorAutoHidden: Bool { true }
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        let config = WKWebViewConfiguration()
        config.userContentController.add(self, name: "race")
        game = WKWebView(frame: .zero, configuration: config)
        game.scrollView.isScrollEnabled = false
        game.scrollView.contentInsetAdjustmentBehavior = .never
        game.isOpaque = false
        game.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(game)
        let guide = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            game.leadingAnchor.constraint(equalTo: guide.leadingAnchor),
            game.trailingAnchor.constraint(equalTo: guide.trailingAnchor),
            game.topAnchor.constraint(equalTo: view.topAnchor),
            game.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        NotificationCenter.default.addObserver(self, selector: #selector(backgrounded), name: UIApplication.willResignActiveNotification, object: nil)
        loadRace()
    }
    private func loadRace() {
        guard let url = Bundle.main.url(forResource: "index", withExtension: "html") else { return }
        game.loadFileURL(url, allowingReadAccessTo: url)
    }
    @objc private func backgrounded() {
        game.evaluateJavaScript("if(mode==='run') pause()")
    }
    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        guard message.frameInfo.isMainFrame, let event = message.body as? String else { return }
        switch event {
        case "impact": UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        case "win": UINotificationFeedbackGenerator().notificationOccurred(.success)
        default: break
        }
    }
}
