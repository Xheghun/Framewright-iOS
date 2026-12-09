// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Framewright",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [
        .library(name: "FramewrightAnalytics", targets: ["FramewrightAnalytics"]),
        .library(name: "FramewrightAVPlayerAdapter", targets: ["FramewrightAVPlayerAdapter"]),
        .library(name: "FramewrightDiagnosticsOverlay", targets: ["FramewrightDiagnosticsOverlay"]),
    ],
    targets: [
        .target(name: "FramewrightAnalytics"),
        .testTarget(
            name: "FramewrightAnalyticsTests", dependencies: ["FramewrightAnalytics"], resources: [.process("Fixtures")]
        ),
        .target(name: "FramewrightAVPlayerAdapter", dependencies: ["FramewrightAnalytics"]),
        .testTarget(name: "FramewrightAVPlayerAdapterTests", dependencies: ["FramewrightAVPlayerAdapter"]),
        .target(name: "FramewrightDiagnosticsOverlay", dependencies: ["FramewrightAnalytics"]),
        .testTarget(name: "FramewrightDiagnosticsOverlayTests", dependencies: ["FramewrightDiagnosticsOverlay"]),
    ]
)
