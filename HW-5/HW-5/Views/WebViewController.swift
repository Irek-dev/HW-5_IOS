import UIKit
import WebKit

final class WebViewController: UIViewController {

    var url: URL?

    private let webView = WKWebView()

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white
        view.addSubview(webView)

        webView.pinTop(to: view.safeAreaLayoutGuide.topAnchor)
        webView.pinBottom(to: view.safeAreaLayoutGuide.bottomAnchor)
        webView.pinHorizontal(to: view)

        if let url = url {
            webView.load(URLRequest(url: url))
        }
    }

}
