// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillQuMengAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "QuMengAdapter", targets: ["QuMengAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC-spm.git", exact: "5.12.3"),
        .package(url: "https://github.com/qumeng-tc/QuMengAdSDK-iOS.git", exact: "1.9.4")
    ],
    targets: [
        .binaryTarget(name: "WindMillQuMengAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/28fce584c8a5222f61ae5787b01f2a7c6b7dde5b0ea18708a24733c8ecea1597/WindMillQuMengAdapter.xcframework.zip", checksum: "28fce584c8a5222f61ae5787b01f2a7c6b7dde5b0ea18708a24733c8ecea1597"),
        .target(name: "QuMengAdapterSupport", dependencies: [
            .target(name: "WindMillQuMengAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "QuMengAdSDK", package: "qumengadsdk-ios")
        ])
    ]
)
