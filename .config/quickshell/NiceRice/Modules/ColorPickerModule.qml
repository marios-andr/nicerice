import QtQuick
import Quickshell
import "../Theme"

Item {
    id: root
    implicitWidth: img.implicitWidth + 4
    implicitHeight: img.implicitHeight + 4

    property string iconSource: Quickshell.iconPath("color-picker")

    Rectangle {
        anchors.fill: parent
        anchors.margins: -2
        color: Theme.secondary
        radius: 14
        opacity: mouse.containsMouse ? 1 : 0

        Behavior on opacity {
            NumberAnimation {
                duration: 100
            }
        }
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        anchors.margins: -2
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: Quickshell.execDetached(["hyprpicker", "-a", "-f", "hex"])
    }

    Image {
        id: img
        anchors.centerIn: parent
        source: root.iconSource
        sourceSize.width: 20
        sourceSize.height: 20
        width: 20
        height: 20
        fillMode: Image.PreserveAspectFit
    }
}