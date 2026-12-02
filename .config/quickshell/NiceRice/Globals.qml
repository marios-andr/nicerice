pragma Singleton

import QtQuick
import Quickshell

// In-process registry for the IPC targets this shell defines itself.
// Calling a target through here is a direct function call, instead of spawning a
// whole `qs ipc call ...` process (Qt startup + socket round-trip) just to talk to
// ourselves. External scripts/keybinds keep using `qs ipc call` as before.
Singleton {
    id: root

    // ipc target name -> object exposing the same functions as its IpcHandler
    property var _targets: ({})

    function register(name, target) {
        if (name)
            _targets[name] = target;
    }

    function unregister(name, target) {
        if (_targets[name] === target)
            delete _targets[name];
    }

    function call(name, fn, args) {
        const a = args || [];
        const t = _targets[name];
        if (t && typeof t[fn] === "function") {
            t[fn](...a);
            return;
        }
        // unknown target: fall back to real IPC so behaviour never regresses
        Quickshell.execDetached(["qs", "ipc", "call", name, fn, ...a]);
    }
}
