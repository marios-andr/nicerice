import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts
import "Theme"
import "Modules"

Scope {
    id: scope
    property bool shown: pin.pinned || hovered
    property bool hovered: false

    // debounce so moving between hot zone and bar doesn't flicker
    Timer {
        id: hideTimer
        interval: 150
        onTriggered: scope.hovered = false
    }

    function setHover(h) {
        if (h) {
            hideTimer.stop();
            hovered = true;
        } else
            hideTimer.restart();
    }

    // 1) hot zone: invisible strip at the top edge
    PanelWindow {
        screen: root.screen
        color: "transparent"
        anchors {
            top: true
            left: true
            right: true
        }
        implicitHeight: 2
        exclusionMode: ExclusionMode.Ignore

        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onEntered: scope.setHover(true)
            onExited: scope.setHover(false)
        }
    }

    // 2) the bar
    PanelWindow {
        id: root
        color: "transparent"

        anchors {
            top: true
            left: true
            right: true
        }

        margins {
            top: animMargin
        }

        property int animMargin: scope.shown ? 0 : -implicitHeight

        Behavior on animMargin {
            NumberAnimation {
                duration: 230
                easing.type: Easing.OutQuint
            }
        }

        implicitHeight: 40

        HoverHandler {
            onHoveredChanged: scope.setHover(hovered)
        }

        // --- WAYLAND CONFIGURATION ---
        WlrLayershell.layer: WlrLayer.Top
        // (Removed an always-inactive HyprlandFocusGrab and the commented-out
        // keyboard-navigation FocusScope; see CHANGES.md if you want them back.)

        Item {
            id: pill
            anchors.fill: parent

            Rectangle {
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                anchors.horizontalCenter: leftArea.horizontalCenter

                implicitWidth: leftArea.implicitWidth + 10
                color: Theme.background

                bottomLeftRadius: 20
                bottomRightRadius: 20
            }

            RowLayout {
                id: leftArea
                anchors.left: parent.left
                anchors.leftMargin: 16
                anchors.top: parent.top
                anchors.bottom: parent.bottom

                spacing: 10

                //TODO: Media player

                NiceModule {}

                WorkspacesModule {}

                UsagesModule {}

                ColorPickerModule {}
            }

            Rectangle {
                anchors.fill: centerArea
                color: Theme.background

                topLeftRadius: 0
                topRightRadius: 0
                bottomLeftRadius: 20
                bottomRightRadius: 20
            }

            // -------- MIDDLE -----------
            RowLayout {
                id: centerArea
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.bottom: parent.bottom

                spacing: 10

                Item {
                    Layout.preferredWidth: 0
                    Layout.fillHeight: true
                }

                ClockModule {}

                PinBarModule {
                    id: pin
                }

                Item {
                    Layout.preferredWidth: 0
                    Layout.fillHeight: true
                }
            }

            Rectangle {
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                anchors.horizontalCenter: rightArea.horizontalCenter

                implicitWidth: rightArea.implicitWidth + 10
                color: Theme.background

                bottomLeftRadius: 20
                bottomRightRadius: 20
            }

            RowLayout {
                id: rightArea
                anchors.right: parent.right
                anchors.rightMargin: 16
                anchors.top: parent.top
                anchors.bottom: parent.bottom

                spacing: 10

                TrayModule {}

                ServicesModule {
                    NetworkingModule {}
                    BluetoothModule {}
                    NotificationsModule {}
                }

                AudioModule {}

                BatteryModule {}

                PowerModule {}
            }
        }
    }
}
