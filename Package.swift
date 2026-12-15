// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "PassyBLEBadgePackage",
    platforms: [.iOS("15.6"), .macCatalyst("15.6")],
    products: [
        .library(name: "PassyBLEBadge",
                 targets: ["PassyBLEBadgeDependencies"])
    ],
    dependencies: [
        .package(url: "https://github.com/PassySRL/PassyCorePackage.git", exact: "1.0.57")
    ],
    targets: [
        .target(name: "PassyBLEBadgeDependencies",
                dependencies: ["PassyBLEBadge",
                               .product(name: "PassyCore",
                                        package: "PassyCorePackage")]),
        .binaryTarget(name: "PassyBLEBadge",
                      url: "https://github.com/PassySRL/PassyBLEBadgePackage/releases/download/1.0.3/PassyBLEBadge-1.0.3.xcframework.zip", checksum: "dfc3fa750173ce7ed9243c84ce32fcb4a904974616136c5947e43c662ec622a1")
    ]
)
