pragma ComponentBehavior: Bound

import Quickshell
import Quickshell.Io
import QtQuick

Scope {
    id: root
    property string ipcTarget
    default property Component content

    signal activation(active: bool)

    function open(): void {
        loader.active = true;
    }

    function toggle(): void {
        loader.active = !loader.active;
    }

    function close(): void {
        loader.active = false;
    }

    Component.onCompleted: Globals.register(ipcTarget, root)
    Component.onDestruction: Globals.unregister(ipcTarget, root)

    IpcHandler {
        target: root.ipcTarget

        function open(): void {
            root.open();
        }

        function toggle(): void {
            root.toggle();
        }

        function close(): void {
            root.close();
        }
    }

    LazyLoader {
        id: loader
        active: false
        component: root.content

        onActiveChanged: {
            root.activation(active);

            if (active && loader.item) {
                loader.item.closed.connect(function () {
                    loader.active = false;
                });
            }
        }
    }
}
