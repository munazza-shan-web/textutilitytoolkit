import UIKit
import XCTest

final class RunnerTests: XCTestCase {
  func testRunnerIdentityAndLaunchAssets() {
    let app = Bundle.main
    XCTAssertEqual(app.bundleIdentifier, "com.textutilitytoolkit.app")
    XCTAssertEqual(app.object(forInfoDictionaryKey: "CFBundleDisplayName") as? String, "Text Utility Toolkit")
    XCTAssertNotNil(app.url(forResource: "LaunchScreen", withExtension: "storyboardc"))
    XCTAssertNotNil(UIImage(named: "LaunchImage", in: app, compatibleWith: nil))
  }
}
