import UIKit

protocol URLOpener {
    
    func isVenmoAppInstalled() -> Bool
    func openUniversalLink(_ url: URL, completion: @escaping (Bool) -> Void)
}

extension UIApplication: URLOpener {
    
    /// Indicates whether the Venmo App is installed.
    func isVenmoAppInstalled() -> Bool {
        guard let venmoURL = URL(string: "com.venmo.touch.v2://") else {
            return false
        }
        return canOpenURL(venmoURL)
    }
    
    func openUniversalLink(_ url: URL, completion: @escaping (Bool) -> Void) {
        open(url, options: [.universalLinksOnly: true], completionHandler: completion)
    }
}
