# Integrate PassyBLEBadge

1. Add `NSBluetoothAlwaysUsageDescription` to the host app's Info.plist and describe why the app communicates with badge readers.
2. Supply an implementation of `IUPNProvider` that returns the badge identity bytes from your app's provisioning flow via `getUPNBytes()`.
3. Supply the master key provisioned for the reader integration and use a device with Bluetooth available and authorized.

## Start the badge server

Keep the server and listener token for the lifetime of the badge session. This example registers a handler for reader discovery before starting the server.

```swift
import Foundation
import PassyBLEBadge
import PassySecurity

func startBadgeSession(upnProvider: IUPNProvider,
                       masterKey: Data,
                       onReaderDiscovered: @escaping (DeviceDiscoveredEventArgs) -> Void) -> (server: MobileBadgeServer, discoveryToken: UUID) {
    let server = MobileBadgeServer(upnProvider: upnProvider,
                                   cryptographicManager: CryptographicManager())
    let discoveryToken = server.addDeviceDiscoveredListener(onReaderDiscovered)
    server.start(masterKey: masterKey)
    return (server, discoveryToken)
}
```

Start the server once per session. When the user selects a discovered reader, pass its `deviceAddress` to `server.authenticate(address:)`. On Apple platforms, this value is the Core Bluetooth peripheral identifier. You can also register a device-lost listener to remove readers from the UI.

At the end of the session, call `server.removeDeviceDiscoveredListener(token: discoveryToken)`, remove any other listeners you registered, and call `server.stop()`. Test discovery and authentication with the actual reader and provisioning data.
