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
        .package(url: "https://github.com/PassySRL/PassyCorePackage.git", exact: "1.0.56")
    ],
    targets: [
        .target(name: "PassyBLEBadgeDependencies",
                dependencies: ["PassyBLEBadge",
                               .product(name: "PassyCore",
                                        package: "PassyCorePackage")]),
        .binaryTarget(name: "PassyBLEBadge",
                      url: "https://github.com/PassySRL/PassyBLEBadgePackage/releases/download/1.0.2/PassyBLEBadge-1.0.2.xcframework.zip", checksum: "8ff7cbc67bdbaf2a3b24eeb4cbb880615526bda330b0b80bf0e5a236de8e6a56")
    ]
)
