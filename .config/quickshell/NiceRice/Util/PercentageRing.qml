import QtQuick
import QtQuick.Shapes
import "../Theme"

Item {
    id: root

    property real percentage: 0
    property string iconSource: ""

    property int diameter: Theme.dotSize
    property int ringThickness: 2
    property color ringBg: Theme.tertiary
    property color ringFg: Theme.selected

    implicitWidth: Theme.dotSize
    implicitHeight: Theme.dotSize

    readonly property real _r: (diameter - ringThickness) / 2

    // One Shape (one scene-graph node) for both rings. CurveRenderer draws the
    // arcs on the GPU, so animating sweepAngle doesn't re-tessellate on the CPU
    // every frame like the default GeometryRenderer does.
    Shape {
        anchors.fill: parent
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
            strokeWidth: root.ringThickness
            strokeColor: root.ringBg
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap

            PathAngleArc {
                centerX: root.diameter / 2
                centerY: root.diameter / 2
                radiusX: root._r
                radiusY: root._r
                startAngle: 0
                sweepAngle: 360
            }
        }

        ShapePath {
            strokeWidth: root.ringThickness
            strokeColor: root.ringFg
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap

            PathAngleArc {
                centerX: root.diameter / 2
                centerY: root.diameter / 2
                radiusX: root._r
                radiusY: root._r
                startAngle: -90
                sweepAngle: 360 * Math.max(0, Math.min(1, root.percentage))

                Behavior on sweepAngle {
                    NumberAnimation {
                        duration: 300
                        easing.type: Easing.OutCubic
                    }
                }
            }
        }
    }

    // The bundled SVGs are already Theme.font coloured, so no MultiEffect layer.
    Image {
        anchors.centerIn: parent
        source: root.iconSource
        sourceSize.width: 20
        sourceSize.height: 20
        width: 20
        height: 20
        fillMode: Image.PreserveAspectFit
    }
}
