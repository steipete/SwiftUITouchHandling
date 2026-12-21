import UIKit
import XCTest
@testable import SwiftUITouchHandling

@MainActor
final class PassthroughViewTests: XCTestCase {
    func testSampleRoutesTheCenterToSwiftUIAndTheBackgroundToUIKit() throws {
        let controller = try XCTUnwrap(UIApplication.shared.connectedScenes.compactMap {
            ($0.delegate as? SceneDelegate)?.window?.rootViewController as? ViewController
        }.first)
        let root = try XCTUnwrap(controller.view)
        root.layoutIfNeeded()
        let button = try XCTUnwrap(root.subviews.compactMap { $0 as? UIButton }.first)
        let overlay = try XCTUnwrap(root.subviews.compactMap { $0 as? PassthroughView }.first)
        let hostedView = try XCTUnwrap(overlay.subviews.first)
        let corner = overlay.convert(CGPoint(x: 5, y: 5), to: root)

        let hit = try XCTUnwrap(root.hitTest(overlay.center, with: nil))
        XCTAssertTrue(hit.isDescendant(of: hostedView))
        XCTAssertTrue(root.hitTest(corner, with: nil) === button)
    }

    func testHitTestingFollowsTheActiveRectFromFirstLayoutThroughRemoval() {
        let root = UIView(frame: CGRect(x: 0, y: 0, width: 400, height: 400))
        let underlyingButton = UIButton(frame: root.bounds)
        root.addSubview(underlyingButton)

        let overlay = PassthroughView(frame: CGRect(x: 100, y: 100, width: 150, height: 150))
        let overlayButton = UIButton(frame: CGRect(x: 30, y: 40, width: 80, height: 30))
        overlay.addSubview(overlayButton)
        root.addSubview(overlay)

        let center = overlay.convert(overlayButton.center, to: root)
        XCTAssertTrue(root.hitTest(center, with: nil) === underlyingButton)

        overlay.activeRect = overlayButton.frame
        let background = overlay.convert(CGPoint(x: 10, y: 10), to: root)
        XCTAssertTrue(root.hitTest(center, with: nil) === overlayButton)
        XCTAssertTrue(root.hitTest(background, with: nil) === underlyingButton)
        XCTAssertTrue(root.hitTest(CGPoint(x: 20, y: 20), with: nil) === underlyingButton)

        overlayButton.frame.origin.y += 60
        overlay.activeRect = overlayButton.frame
        let movedCenter = overlay.convert(overlayButton.center, to: root)
        XCTAssertTrue(root.hitTest(center, with: nil) === underlyingButton)
        XCTAssertTrue(root.hitTest(movedCenter, with: nil) === overlayButton)

        overlay.activeRect = nil
        XCTAssertTrue(root.hitTest(movedCenter, with: nil) === underlyingButton)
    }
}
