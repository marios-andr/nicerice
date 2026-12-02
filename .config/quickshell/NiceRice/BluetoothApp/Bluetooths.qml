pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Bluetooth

Singleton {

    readonly property var adapter: Bluetooth.defaultAdapter
    readonly property bool adapterEnabled: adapter !== null && adapter.enabled
    // Scans the raw device list directly. The sorted/filtered model now lives in
    // BluetoothApp, so it isn't re-sorted in the background while the popup is closed.
    readonly property bool adapterConnected: Bluetooth.devices.values.some(d => d.connected)
}
