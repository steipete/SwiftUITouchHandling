import SwiftUI

struct SwiftUIView: View {
    private struct ButtonRectPreferenceKey: PreferenceKey {
        static var defaultValue: CGRect? { nil }

        static func reduce(value: inout CGRect?, nextValue: () -> CGRect?) {
            value = nextValue() ?? value
        }
    }

    let onButtonRectChange: (CGRect?) -> Void

    var body: some View {
        GeometryReader { proxy in
            Button("SwiftUI Button") {
                print("SwiftUI tapped")
            }
            .anchorPreference(key: ButtonRectPreferenceKey.self, value: .bounds) { proxy[$0] }
            .border(Color.black)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.red)
        }
        .onPreferenceChange(ButtonRectPreferenceKey.self, perform: onButtonRectChange)
    }
}

struct SwiftUIView_Previews: PreviewProvider {
    static var previews: some View {
        SwiftUIView { _ in }
    }
}
