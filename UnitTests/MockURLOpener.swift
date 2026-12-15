import Foundation
@testable import PopupBridge

class MockURLOpener: URLOpener {

    var venmoInstalled = false
    var cannedUniversalLinkResult = false
    var openedUniversalLinkURL: URL?

    func isVenmoAppInstalled() -> Bool {
        venmoInstalled
    }
    
    func openUniversalLink(_ url: URL, completion: @escaping (Bool) -> Void) {
        openedUniversalLinkURL = url
        completion(cannedUniversalLinkResult)
    }
}
