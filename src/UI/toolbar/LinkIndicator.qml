import QtQuick
import QtQuick.Layouts

import QGroundControl
import QGroundControl.Controls
import QGroundControl.ScreenTools
import QGroundControl.Palette

Item {
    id:             control
    anchors.top:    parent.top
    anchors.bottom: parent.bottom
    width:          rowLayout.width

    property bool showIndicator: true

    property var  _activeVehicle:   QGroundControl.multiVehicleManager.activeVehicle

    RowLayout {
        id:             rowLayout
        anchors.top:    parent.top
        anchors.bottom: parent.bottom
        spacing:        ScreenTools.defaultFontPixelWidth / 2

        QGCColoredImage {
            Layout.alignment:       Qt.AlignVCenter
            Layout.preferredHeight: parent.height * 0.5
            Layout.preferredWidth:  Layout.preferredHeight
            source:                 "/qmlimages/Signal100.svg"
            fillMode:               Image.PreserveAspectFit
            color:                  qgcPal.buttonText
        }

        QGCLabel {
            Layout.alignment:   Qt.AlignVCenter
            text:               (_activeVehicle ? _activeVehicle.latency : 0) + " ms"
        }
    }
}
