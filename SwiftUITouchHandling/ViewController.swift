import SwiftUI
import UIKit

final class PassthroughView: UIView {
    var activeRect: CGRect?

    override func point(inside point: CGPoint, with event: UIEvent?) -> Bool {
        activeRect?.contains(point) ?? false
    }
}

final class ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()

        let button = UIButton(type: .roundedRect, primaryAction: UIAction { _ in
            print("UIKit tapped")
        })
        button.frame = CGRect(x: 100, y: 100, width: 500, height: 500)
        button.setTitle("UIKit Button", for: .normal)
        button.setTitleColor(.blue, for: .normal)
        button.layer.borderWidth = 2
        button.layer.borderColor = UIColor.blue.cgColor
        view.addSubview(button)

        let overlay = PassthroughView(frame: CGRect(x: 150, y: 150, width: 150, height: 150))
        let host = UIHostingController(rootView: SwiftUIView { [weak overlay] rect in
            overlay?.activeRect = rect
        })
        addChild(host)
        host.view.frame = overlay.bounds
        host.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        overlay.addSubview(host.view)
        view.addSubview(overlay)
        host.didMove(toParent: self)
    }
}
