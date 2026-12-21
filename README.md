# SwiftUITouchHandling

A SwiftUI button sits in a red square over a larger UIKit button. Run the `SwiftUITouchHandling` scheme in `SwiftUITouchHandling.xcodeproj` on an iOS simulator and watch the Xcode console. Tap **SwiftUI Button** to print `SwiftUI tapped`. Tap the red background around it to print `UIKit tapped`.

## How touches pass through

Disabling interaction on the entire hosting view would also disable the SwiftUI button. The sample lets UIKit decide which touches reach SwiftUI before it searches the hosting view.

[SwiftUIView](SwiftUITouchHandling/SwiftUIView.swift) measures the button’s bounds in the overlay’s coordinate space. It attaches the anchor to the button before expanding the frame to fill the red square. When the bounds change, SwiftUI reports the new rectangle to [PassthroughView](SwiftUITouchHandling/ViewController.swift).

`PassthroughView.point(inside:with:)` returns `true` only inside that rectangle. Everywhere else, including before the first layout, UIKit continues hit testing the button underneath.

## Building and testing

The sample targets iOS 15 and uses only Apple frameworks. With Xcode and an iOS simulator runtime installed, run the same checks as GitHub Actions.

```sh
./scripts/test-simulator.sh
./scripts/ci.sh
```

The first script checks runtime selection without creating a simulator. The second runs Debug tests, builds Release for devices and the simulator, then checks that the installed simulator app stays running for three seconds. It removes its simulator and build products on exit.

`simctl` selects the newest installed iOS runtime compatible with iPhone 17. To select a specific compatible runtime, set `SIMULATOR_RUNTIME` to its identifier from `xcrun simctl list runtimes`.

CI runs on `xcode-27` for pull requests and pushes to `main`. No signing credentials are required.
