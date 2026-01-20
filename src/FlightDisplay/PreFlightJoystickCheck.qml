/****************************************************************************
 *
 * (c) 2009-2024 QGROUNDCONTROL PROJECT <http://www.qgroundcontrol.org>
 *
 * QGroundControl is licensed according to the terms in the file
 * COPYING.md in the root of the source code directory.
 *
 ****************************************************************************/

import QtQuick

import QGroundControl
import QGroundControl.Controls
import QGroundControl.Vehicle

PreFlightCheckButton {
    name:                   qsTr("Joystick")
    manualText:             qsTr("Joystick connected & enabled.")
    telemetryTextFailure:   qsTr("Joystick not connected or not enabled.")
    telemetryFailure:       !_joystickEnabled

    property bool _joystickEnabled: globals.activeVehicle ? globals.activeVehicle.joystickEnabled : false
}
