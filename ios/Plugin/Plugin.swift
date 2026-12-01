import Foundation
import Capacitor

@objc(DeliciousClipboard)
public class DeliciousClipboard: CAPPlugin, CAPBridgedPlugin {
    public let identifier = "DeliciousClipboardPlugin"
    public let jsName = "DeliciousClipboard"
    public let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "inspect", returnType: CAPPluginReturnPromise)
    ]

    private let implementation = Clipboard()

    @objc func inspect(_ call: CAPPluginCall) {
        implementation.inspectPasteboard{ result in
            call.resolve([
                "value": result
            ])
        }
    }
}
