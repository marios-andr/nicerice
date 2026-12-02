import QtQuick
import Quickshell
import "../Theme"

Item {
    id: root
    implicitWidth: img.implicitWidth + 4
    implicitHeight: img.implicitHeight + 4

    property bool pinned: true;
    property string iconSource: {
        if ((!pinned && !mouse.containsMouse) || (pinned && mouse.containsMouse))
            return Quickshell.iconPath("window-unpin")
        else
            return Quickshell.iconPath("window-pin")
    }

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
        onClicked: root.pinned = !root.pinned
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