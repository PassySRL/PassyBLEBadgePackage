# PassyBLEBadge

PassyBLEBadge implements the mobile badge flow for compatible Elatec Bluetooth Low Energy readers, including reader discovery and authentication.

## Requirements

- iOS 15.6 or Mac Catalyst 15.6 and later.
- Bluetooth permission and a compatible BLE reader for device testing.
- Swift Package Manager resolves the exact PassyCore version declared for this release.

## Install in Xcode

1. Choose **File → Add Package Dependencies** and paste the package URL from the release details.
2. Select the version for your integration and add the `PassyBLEBadge` product to your app target.
3. Use `import PassyBLEBadge` in Swift files that manage the mobile badge.

If the app also declares Core directly, use a version requirement that includes the Core version shown in the release details.

See the [integration guide](Documentation/Integration.md) for Bluetooth setup and the badge server lifecycle.

## Release details

- Package URL `https://github.com/PassySRL/PassyBLEBadgePackage.git`
- SwiftPM version [1.0.3](https://github.com/PassySRL/PassyBLEBadgePackage/releases/tag/1.0.3)
- Requires [PassyCorePackage 1.0.57](https://github.com/PassySRL/PassyCorePackage/releases/tag/1.0.57) exactly
