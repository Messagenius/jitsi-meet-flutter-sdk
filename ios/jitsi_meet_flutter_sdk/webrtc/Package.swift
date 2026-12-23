// swift-tools-version: 5.9
import PackageDescription

// Takes the place of github.com/jitsi/webrtc: SPM prefers a local package with the same identity ("webrtc", the
// directory name). Hands JitsiMeetSDK the WebRTC build of flutter_webrtc, since an app can hold only one.
let package = Package(
    name: "webrtc",
    platforms: [
        .iOS("15.1")
    ],
    products: [
        .library(name: "WebRTC", targets: ["JitsiWebRTC"])
    ],
    dependencies: [
        .package(name: "flutter_webrtc", path: "../../flutter_webrtc")
    ],
    targets: [
        .target(
            name: "JitsiWebRTC",
            dependencies: [
                .product(name: "WebRTC", package: "flutter_webrtc")
            ]
        )
    ]
)
