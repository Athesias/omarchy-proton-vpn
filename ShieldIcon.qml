import QtQuick
import QtQuick.Shapes
import qs.Commons

// Bar icon for the fork: a solid shield. Panel.qml colours it green and draws
// the glow behind the bar button while the tunnel is really up. The glow must
// not live in here: the bar measures every child of the icon to size it, and
// an effect's padded area shrinks the shield to a dot.
// Shape: Material Design Icons "shield" (24x24 viewBox, Apache 2.0).
Item {
  id: root

  property real iconSize: Style.font.icon
  property color color: Color.foreground

  readonly property real viewBox: 24

  width: iconSize
  height: iconSize
  implicitWidth: iconSize
  implicitHeight: iconSize

  Item {
    id: art
    anchors.fill: parent

    Item {
      anchors.centerIn: parent
      width: root.viewBox
      height: root.viewBox
      scale: Math.min(root.width, root.height) / root.viewBox

      Shape {
        anchors.fill: parent
        antialiasing: true
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
          fillColor: root.color
          strokeWidth: 0
          strokeColor: "transparent"
          PathSvg { path: "M12 1 3 5v6c0 5.55 3.84 10.74 9 12 5.16-1.26 9-6.45 9-12V5l-9-4z" }
        }
      }
    }
  }
}
