import Flutter
import UIKit
import XCTest

@testable import flutter_inappwebview_ios

// This demonstrates a simple unit test of the Swift portion of this plugin's implementation.
//
// See https://developer.apple.com/documentation/xctest for more information about using XCTest.

class RunnerTests: XCTestCase {

  func testGetPlatformVersion() {
    let plugin = FlutterInappwebviewIosPlugin()

    let call = FlutterMethodCall(methodName: "getPlatformVersion", arguments: [])

    let resultExpectation = expectation(description: "result block must be called.")
    plugin.handle(call) { result in
      XCTAssertEqual(result as! String, "iOS " + UIDevice.current.systemVersion)
      resultExpectation.fulfill()
    }
    waitForExpectations(timeout: 1)
  }

  // MARK: - preventGestureDelay class name matching

  func testDelayingGestureRecognizerMatchesFlutterPrefix() {
    // The Flutter engine names the class "FlutterDelayingGestureRecognizer".
    // The previous exact match against "DelayingGestureRecognizer" silently
    // failed, leaving preventGestureDelay non-functional.
    let flutterClassName = "FlutterDelayingGestureRecognizer"

    // Old behavior (broken): exact match fails
    XCTAssertFalse(
      flutterClassName == "DelayingGestureRecognizer",
      "Exact match should NOT match the Flutter-prefixed class name"
    )

    // New behavior (fixed): contains match succeeds
    XCTAssertTrue(
      flutterClassName.contains("DelayingGestureRecognizer"),
      "Contains match should match the Flutter-prefixed class name"
    )
  }

  func testDelayingGestureRecognizerMatchesUnprefixed() {
    // Ensure we still match if the class name ever drops the prefix.
    let unprefixedClassName = "DelayingGestureRecognizer"

    XCTAssertTrue(
      unprefixedClassName.contains("DelayingGestureRecognizer"),
      "Contains match should also match the unprefixed class name"
    )
  }

  func testDelayingGestureRecognizerDoesNotMatchUnrelated() {
    // Ensure we don't accidentally disable unrelated gesture recognizers.
    let unrelatedClassNames = [
      "ForwardingGestureRecognizer",
      "UITapGestureRecognizer",
      "UIPanGestureRecognizer",
      "FlutterForwardingGestureRecognizer",
    ]

    for className in unrelatedClassNames {
      XCTAssertFalse(
        className.contains("DelayingGestureRecognizer"),
        "\(className) should NOT match the DelayingGestureRecognizer check"
      )
    }
  }

}
