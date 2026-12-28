// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "twilio_programmable_video",
    platforms: [.iOS("13.0")],
    products: [
        .library(name: "twilio-programmable-video", targets: ["twilio_programmable_video"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/twilio/twilio-video-ios", exact: "4.6.3")
    ],
    targets: [
        .target(
            name: "twilio_programmable_video",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "TwilioVideo", package: "twilio-video-ios")
            ]
        )
    ]
)
