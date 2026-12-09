# Changelog

## 0.1.0-beta.1 — 2026-12-09

First public beta for integration testing.

### Included

- Analytics events, bounded histories, session summaries, and schema 3 JSON export.
- AVPlayer attachment, session lifecycle, playback-state and timeline observations, host first-frame hooks, and access-log dropped-frame counters.
- SwiftUI diagnostics panel with event inspection, metrics, session export, and readable device names.
- Independent retention-truncation and delivery-incompleteness metadata in exports.
- Sample application with bundled videos, remote trailers, and an HLS test stream.

### Limitations

- Bandwidth, codec, DRM, and persistent-storage products are excluded.
- First-frame readiness is not an exact presentation timestamp. Access-log counters and rebuffer measurements depend on available player signals.
- Android schema 2 output compatibility is not included; schema 2 input remains readable.
- Physical-device performance, controlled stall/recovery, and VoiceOver validation remain outstanding. No claim of full Android feature parity is made.
- Public APIs and schema contracts may change during beta.
