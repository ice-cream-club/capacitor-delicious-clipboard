// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorDeliciousClipboard",
    platforms: [.iOS(.v15)],
    products: [.library(name: "CapacitorDeliciousClipboard", targets: ["CapacitorDeliciousClipboard"])],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor-swift-pm.git", from: "8.0.0")
    ],
    targets: [
        .target(
            name: "CapacitorDeliciousClipboard",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor-swift-pm")
            ],
            path: "ios/Plugin",
            exclude: ["Plugin.h", "Info.plist"]
        )
    ]
)
