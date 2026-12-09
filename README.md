# Framewright for iOS

Framewright adds diagnostics to host-owned AVPlayer instances. It provides typed playback events, bounded session history, JSON export, and a compact SwiftUI diagnostics panel.

## Installation

Add [Framewright-iOS](https://github.com/Xheghun/Framewright-iOS) in Xcode's package dependencies and select **Exact Version: 0.1.0-beta.1**, or use:

```swift
.package(url: "https://github.com/Xheghun/Framewright-iOS.git", exact: "0.1.0-beta.1")
```

Requires iOS 16 or later and Swift 6.0 or later. macOS 13 is supported for package development and host tests; the sample application targets iOS.

## Products

| Product | Purpose |
| --- | --- |
| [`FramewrightAnalytics`](docs/modules/analytics.md) | Typed events, bounded history, summaries, and JSON serialization |
| [`FramewrightAVPlayerAdapter`](docs/modules/avplayer-adapter.md) | AVPlayer attachment, playback observations, and host timing hooks |
| [`FramewrightDiagnosticsOverlay`](docs/modules/diagnostics-overlay.md) | SwiftUI session metrics, event details, and JSON export |

Your application owns player configuration, controls, and lifecycle. Framewright observes the player; detaching diagnostics leaves it usable.

## Beta scope

This prerelease is intended for integration testing. APIs and export contracts may change before a stable release. Bandwidth monitoring, codec inspection, DRM inspection, and persistent storage are not included in this version.

- First-frame readiness is distinguished from confirmed rendering. The host must provide the appropriate signal.
- Dropped-frame counters depend on AVPlayer access logs and may be unavailable for local files or progressive streams.
- Exports use schema 3 and accept schema 2 input. Android schema 2 export compatibility is not included.
- Retention truncation and known delivery loss are separate export fields. Absence of delivery-loss metadata does not prove complete delivery.
- Physical-device performance, controlled network-stall behavior, and VoiceOver validation remain outstanding.

See the [changelog](CHANGELOG.md) for release details and [third-party notices](THIRD_PARTY_NOTICES.md) for attribution.

## Sample app

Open `Examples/FramewrightDemo/FramewrightDemo.xcodeproj` and run the `FramewrightDemo` scheme. The sample imports the local package and demonstrates native playback controls, diagnostics, and JSON export. See the [sample guide](Examples/README.md).

## Development

Open `Package.swift` in Xcode to work on the library. Run `swift test` for host tests; CI additionally builds device/simulator Debug and Release configurations and runs simulator package and sample tests.

- [CI and release process](docs/continuous-integration.md)
- [Test strategy](Tests/README.md)
- [Implementation plan](docs/implementation-plan.md)

## License

Licensed under [Apache 2.0](LICENSE). Third-party components retain their respective licenses; see [third-party notices](THIRD_PARTY_NOTICES.md).
