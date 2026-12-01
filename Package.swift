// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorAssetCache",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorAssetCache",
            targets: ["AssetCachePlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "AssetCachePlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/AssetCachePlugin"),
        .testTarget(
            name: "AssetCachePluginTests",
            dependencies: ["AssetCachePlugin"],
            path: "ios/Tests/AssetCachePluginTests")
    ]
)
