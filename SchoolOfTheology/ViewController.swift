import UIKit
import WebKit

/// School of Theology — a dedicated client for the school's own website
/// at apostolicschooloftheology.org. Navigation to the school's own hosts
/// stays in the app; everything else opens in Safari, the way the site's
/// own links behave in a browser.
final class ViewController: UIViewController, WKNavigationDelegate, WKUIDelegate {

    private var webView: WKWebView!
    private let homeURL = URL(string: "https://apostolicschooloftheology.org/")!
    private let inAppHosts: Set<String> = [
        "apostolicschooloftheology.org",
        "www.apostolicschooloftheology.org"
    ]

    override func loadView() {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []
        config.websiteDataStore = .default()

        webView = WKWebView(frame: .zero, configuration: config)
        webView.navigationDelegate = self
        webView.uiDelegate = self
        webView.allowsBackForwardNavigationGestures = true
        view = webView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        webView.load(URLRequest(url: homeURL))
    }

    // MARK: - Navigation policy

    func webView(_ webView: WKWebView,
                 decidePolicyFor navigationAction: WKNavigationAction,
                 decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        guard let url = navigationAction.request.url else {
            decisionHandler(.allow)
            return
        }
        // tel: / mailto: / sms: go to the system apps.
        if let scheme = url.scheme?.lowercased(), scheme != "http", scheme != "https" {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
            decisionHandler(.cancel)
            return
        }
        // The school's own hosts stay in the app.
        if let host = url.host?.lowercased(), inAppHosts.contains(host) {
            decisionHandler(.allow)
            return
        }
        // Targeted new-window links to our hosts also load in place.
        if navigationAction.targetFrame == nil, let host = url.host?.lowercased(), inAppHosts.contains(host) {
            webView.load(navigationAction.request)
            decisionHandler(.cancel)
            return
        }
        // Everything else (external sites) opens in Safari — but only for
        // user-tapped links, never for the initial page load.
        if navigationAction.navigationType == .linkActivated {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
            decisionHandler(.cancel)
            return
        }
        decisionHandler(.allow)
    }

    // Support target=_blank to our own hosts.
    func webView(_ webView: WKWebView,
                 createWebViewWith configuration: WKWebViewConfiguration,
                 for navigationAction: WKNavigationAction,
                 windowFeatures: WKWindowFeatures) -> WKWebView? {
        if let url = navigationAction.request.url,
           let host = url.host?.lowercased(), inAppHosts.contains(host) {
            webView.load(navigationAction.request)
        } else if let url = navigationAction.request.url {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        }
        return nil
    }

    // If the first load fails (no connection), offer a simple retry.
    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        showRetry()
    }

    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
        showRetry()
    }

    private var retryShown = false
    private func showRetry() {
        guard !retryShown, webView.url == nil else { return }
        retryShown = true
        let alert = UIAlertController(title: "No Connection",
                                      message: "The school website could not be reached. Check your connection and try again.",
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Try Again", style: .default) { [weak self] _ in
            self?.retryShown = false
            self?.webView.load(URLRequest(url: self!.homeURL))
        })
        present(alert, animated: true, completion: nil)
    }
}
