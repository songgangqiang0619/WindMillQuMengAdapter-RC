// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillQuMengAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "QuMengAdapter", targets: ["QuMengAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC.git", exact: "5.12.4"),
        .package(url: "https://github.com/qumeng-tc/QuMengAdSDK-iOS.git", exact: "1.9.4")
    ],
    targets: [
        .binaryTarget(name: "WindMillQuMengAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/59be80bba54b47c76747ee82baed41e5c9c8d87514d569cb85f6b12c54f41f18/WindMillQuMengAdapter.xcframework.zip", checksum: "59be80bba54b47c76747ee82baed41e5c9c8d87514d569cb85f6b12c54f41f18"),
        .target(name: "QuMengAdapterSupport", dependencies: [
            .target(name: "WindMillQuMengAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc"),
            .product(name: "QuMengAdSDK", package: "qumengadsdk-ios")
        ])
    ]
)
