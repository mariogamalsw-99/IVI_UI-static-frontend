import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic
import QtQuick.Window
import QtLocation
import QtPositioning
import QtQuick.Shapes

ApplicationWindow {
    id: window
    width: 640
    height: 480
    minimumWidth: 200
    minimumHeight: 250
    visible: true
    title: qsTr("IVI UI Mario-_-")

    ColumnLayout {
        anchors.centerIn: parent
        spacing: 10
        height: window.height
        width: window.width
        visible: true
        anchors.horizontalCenter: parent.horizontalCenter
        Rectangle {
            radius: height
            Layout.margins: 5
            Layout.preferredHeight: window.height * 0.05
            Layout.preferredWidth: window.width * 0.98
            visible: true
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop {
                    position: 0.0
                    color: "#4B7CBD"
                }
                GradientStop {
                    position: .7
                    color: "#073169"
                }
            }
            Row {
                height: parent.height
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                Image {
                    id: bluetoothIcon
                    height: parent.height
                    width: 100
                    source: "qrc:/new/icons/bluetooth-svgrepo-com.svg"
                    anchors.verticalCenter: parent.verticalCenter
                    fillMode:Image.PreserveAspectFit
                    // anchors.left: parent.left
                }
                Image {
                    id: wifiIcon
                    height: parent.height
                    width: 100
                    source: "qrc:/new/icons/wifi-svgrepo-com.svg"
                    // anchors.left: parent.left
                    fillMode:Image.PreserveAspectFit
                    anchors.verticalCenter: parent.verticalCenter
                }
                Image {
                    id: soundIcon
                    height: parent.height * 0.7
                    width: 100
                    source: "qrc:/new/icons/sound-svgrepo-com.svg"
                     fillMode:Image.PreserveAspectFit
                    // anchors.left: parent.left
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            Text {
                id: time
                color: "#A2BDE8"
                font.bold: true
                anchors.verticalCenter: parent.verticalCenter
                anchors.horizontalCenter: parent.horizontalCenter
                text: new Date().toLocaleTimeString(Qt.locale(), Locale.ShortFormat)
            }

            Image {
                id: profileIcon
                height: parent.height * 0.7
                width: 100
                source: "qrc:/new/icons/profile-image-round-1326-svgrepo-com.svg"
                anchors.right: parent.right
                anchors.rightMargin: 10
                 fillMode:Image.PreserveAspectFit
                anchors.verticalCenter: parent.verticalCenter
            }
        }
        RowLayout {
            Layout.preferredHeight: window.height * 0.7
            Layout.preferredWidth: window.width * 0.98
            spacing: 1
            Rectangle {

                Layout.preferredHeight: parent.height
                Layout.preferredWidth: parent.width * 0.9 / 3
                // Layout.margins: 9
                radius: 15
                border.color: "#57A6CF"
                color: "#32415E"
                // Plugin {
                //     id: mapPlugin
                //     name: "osm" // OpenStreetMap open-source plugin
                // }
                // MapView {
                //     id: view
                //     Layout.preferredHeight: parent.height * 0.7
                //     Layout.preferredWidth: parent.width
                //     map.plugin: mapPlugin
                //     map.center: QtPositioning.coordinate(30.0444, 31.2357) // Latitude, Longitude
                //     map.zoomLevel: 12
                // }
                ColumnLayout {
                    height: parent.height * 0.8
                    width: parent.width * 0.8
                    anchors.horizontalCenter: parent.horizontalCenter
                    spacing: 2
                    Rectangle {
                        Layout.preferredHeight: parent.height * 0.2
                        Layout.preferredWidth: parent.width * 0.7
                        Layout.margins: 3
                        // color: "navy"
                        gradient: Gradient {
                                orientation:Gradient.Horizontal
                            GradientStop { position: -0.5; color: "black" }
                                 GradientStop { position: .5; color: "navy" }
                                 GradientStop { position:4.5; color: "white" }
                             }

                        radius: 30
                        Text {
                            text: "Maap"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                    Plugin {
                        id: mapPlugin
                        name: "osm" // OpenStreetMap open-source plugin
                    }
                    Rectangle {
                        Layout.preferredHeight: parent.height * 0.9
                        Layout.preferredWidth: parent.width * 0.9
                        color: "navy"
                        radius: width / 4
                        MapView {
                            id: view
                            anchors.fill: parent
                            map.plugin: mapPlugin
                            map.center: QtPositioning.coordinate(30.0444, 31.2357) // Latitude, Longitude
                            map.zoomLevel: 12
                        }
                    }
                }
            }
            Rectangle {
                Layout.preferredHeight: parent.height
                Layout.preferredWidth: parent.width * 0.9 / 3
                // Layout.margins: 9
                radius: 15
                border.color: "#57A6CF"
                color: "#32415E"
                ColumnLayout {
                    height: parent.height * 0.8
                    width: parent.width * 0.8
                    anchors.horizontalCenter: parent.horizontalCenter
                    spacing: 2
                    Rectangle {
                        Layout.preferredHeight: parent.height * 0.2
                        Layout.preferredWidth: parent.width * 0.7
                        Layout.alignment: Qt.AlignHCenter
                        Layout.margins: 3
                        // color: "navy"
                        radius: 30
                        gradient: Gradient {
                            GradientStop { position: -0.5; color: "black" }
                                 GradientStop { position: .5; color: "navy" }
                                 GradientStop { position:4.5; color: "white" }
                             }

                        Text {
                            text: "Radio"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                    Text {
                        Layout.preferredHeight: parent.height * 0.3
                        Layout.preferredWidth: parent.width * 0.7
                        Layout.alignment: Qt.AlignHCenter
                        Layout.topMargin:parent.height * 0.12
                        text: "132.4 Fm"
                        color: "white"
                        // font.weight: 6900
                        font.pixelSize: width*0.3
                        font.bold: true
                    }
                    Item {
                        Layout.fillHeight: true
                    }

                    RowLayout {
                        id: medisaPlayer
                        Layout.preferredHeight: parent.height * 0.3
                        Layout.preferredWidth: parent.width
                        Layout.alignment: Qt.AlignHCenter


                        Shape {
                            id:prevShape
                            property real pwratio: parent.width*0.25
                            property real phratio: parent.height*0.25
                            Layout.preferredHeight: parent.height * 0.3
                            Layout.preferredWidth: parent.width * 0.3
                          Layout.alignment:Qt.AlignBaseline
                            ShapePath {

                                strokeWidth: 1
                                strokeColor: "white"
                                fillGradient: RadialGradient {
                                    centerX: 50
                                    centerY: 50
                                    centerRadius: 100
                                    focalX: centerX
                                    focalY: centerY
                                    GradientStop {
                                        position: 0
                                        color: "blue"
                                    }
                                    GradientStop {
                                        position: 0.3
                                        color: "navy"
                                    }
                                }
                                startX: 0
                                startY: prevShape.phratio
                                PathLine {
                                    x: prevShape.pwratio
                                    y: 0
                                }
                                PathLine {
                                    x: prevShape.pwratio
                                    y: prevShape.phratio *2
                                }
                                PathLine {
                                    x: 0
                                    y: prevShape.phratio
                                }
                                PathLine {
                                    x: 0
                                    y: 0
                                }
                                PathLine {
                                    x: 0
                                    y: prevShape.phratio * 2
                                }
                            }
                        }
                        property bool play: true
                        Item {
                            id:playIcon
                            property real pwratio: parent.width * 0.25
                            property real phratio: parent.height * 0.25
                            Layout.preferredHeight: parent.height * 0.3
                            Layout.preferredWidth: parent.width *0.3
                            Layout.alignment:Qt.AlignBaseline
                            MouseArea{
                                anchors.fill:parent
                                onClicked: medisaPlayer.play=!medisaPlayer.play
                            }

                            Shape {
                                anchors.left:parent.left
                                anchors.leftMargin:1
                                visible: !medisaPlayer.play
                                ShapePath {
                                    strokeWidth: 1
                                    strokeColor: "white"
                                    fillGradient: RadialGradient {
                                        centerX: playIcon.pwratio
                                        centerY: playIcon.phratio
                                        centerRadius: playIcon.pwratio*1.3
                                        focalX: centerX
                                        focalY: centerY
                                        GradientStop {
                                            position: 0.13
                                            color: "lightgreen"
                                        }
                                        GradientStop {
                                            position: 0.34
                                            color: "green"
                                        }
                                        GradientStop {
                                            position: .9
                                            color: "black"
                                        }
                                    }
                                    startX: 0
                                    startY: playIcon.phratio
                                    PathLine {
                                        x: playIcon.pwratio
                                        y: 0
                                    }
                                    PathLine {
                                        x: playIcon.pwratio
                                        y: 2*playIcon.phratio
                                    }
                                    PathLine {
                                        x: 0
                                        y: playIcon.phratio
                                    }
                                }
                            }
                            Shape {
                                id:stopIcon
                                visible: medisaPlayer.play
                                // anchors.centerIn:parent
                                // anchors.leftMargin:1
                                ShapePath {
                                    strokeWidth: 1
                                    strokeColor: "black"
                                    fillGradient: RadialGradient {
                                        centerX: playIcon.pwratio/2
                                        centerY: playIcon.phratio
                                        centerRadius: playIcon.phratio *2
                                        focalX: centerX
                                        focalY: centerY
                                        GradientStop {
                                            position: 0.13
                                            color:  "lightcoral"
                                        }
                                        GradientStop {
                                            position: 0.34
                                            color:  "red"
                                        }
                                        GradientStop {
                                            position: .9
                                            color: "black"
                                        }
                                    }
                                    startX: playIcon.pwratio
                                    startY: 0
                                    PathLine {
                                        x: 0
                                        y: 0
                                    }
                                    PathLine {
                                        x: 0
                                        y: playIcon.phratio *2
                                    }
                                    PathLine {
                                        x: playIcon.pwratio
                                        y: playIcon.phratio *2
                                    }
                                    PathLine {
                                        x: playIcon.pwratio
                                        y: 0
                                    }
                                }
                            }


                        }
                        Shape {
                            id:nextShape
                            rotation:0
                            Layout.alignment:Qt.AlignBaseline
                            property real pwratio: parent.width*0.25
                            property real phratio: parent.height*0.25
                            Layout.preferredHeight: parent.height * 0.3
                            Layout.preferredWidth: parent.width * 0.3
                            // Layout.alignment: Qt.AlignVCenter
                            ShapePath {

                                strokeWidth: 1
                                strokeColor: "white"
                                fillGradient: RadialGradient {
                                    centerX: 0
                                    centerY: 50
                                    centerRadius: 100
                                    focalX: centerX
                                    focalY: centerY
                                    GradientStop {
                                        position: 0
                                        color: "blue"
                                    }
                                    GradientStop {
                                        position: 0.3
                                        color: "navy"
                                    }
                                }
                                startX: nextShape.pwratio
                                startY: nextShape.phratio
                                PathLine {
                                    x: 0
                                    y: 0
                                }
                                PathLine {
                                    x: 0
                                    y: nextShape.phratio *2
                                }
                                PathLine {
                                    x: nextShape.pwratio
                                    y: nextShape.phratio
                                }
                                PathLine {
                                    x: nextShape.pwratio
                                    y: 0
                                }
                                PathLine {
                                    x: nextShape.pwratio
                                    y: nextShape.phratio * 2
                                }
                            }
                        }
                        }
                }
            }
            Rectangle {
                Layout.preferredHeight: parent.height
                Layout.preferredWidth: parent.width * 0.9 / 3
                // Layout.margins: 9
                radius: 15
                border.color: "#57A6CF"
                color: "#32415E"
                id:tempCntrl
                property real temp : 23
                ColumnLayout {
                    height: parent.height * 0.8
                    width: parent.width * 0.8
                    anchors.horizontalCenter: parent.horizontalCenter
                    spacing: 2
                    Rectangle {
                        Layout.preferredHeight: parent.height * 0.2
                        Layout.preferredWidth: parent.width * 0.7
                        Layout.alignment: Qt.AlignHCenter
                        Layout.margins: 3
                        // color: "navy"
                        gradient: Gradient {
                            GradientStop { position: -0.5; color: "black" }
                                 GradientStop { position: .5; color: "navy" }
                                 GradientStop { position:4.5; color: "white" }
                             }

                        radius: 30
                        Text {
                            text: "HVAC"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }

                    Text{
                        text: tempCntrl.temp.toFixed(1) + "℃"
                        Layout.alignment:Qt.AlignCenter
                        font.bold:true
                        font.pixelSize:parent.width * 0.2

                    }
                        Slider{
                        Layout.preferredWidth:parent.width*0.7
                        Layout.alignment:Qt.AlignCenter
                        from:20
                        to:35
                        stepSize:0.1
                        value:tempCntrl.temp
                        onMoved: {
                                tempCntrl.temp = value
                            }

                    }
                }
            }
        }
        Rectangle {
            Layout.preferredHeight: window.height * 0.1
            Layout.preferredWidth: window.width * 0.98
            Layout.margins: 5
            radius: 15
            border.color: "#57A6CF"
            color: "#32415E"
            RowLayout {
                height: parent.height
                width: parent.width
                anchors.verticalCenter: parent.verticalCenter
                Image {
                    id: homeIcon
                    Layout.preferredHeight: parent.height * 0.8
                    Layout.preferredWidth: parent.width / 6
                    source: "qrc:/new/icons/home-agreement.png"
                    Layout.margins: 5
                    fillMode:Image.PreserveAspectFit
                    // anchors.left: parent.left

                }
                Rectangle {
                    Layout.preferredHeight: parent.height * 0.8
                    Layout.preferredWidth: 3
                }
                Image {
                    id: navIcon
                    Layout.preferredHeight: parent.height * 0.8
                    Layout.preferredWidth: parent.width / 6
                    source: "qrc:/new/icons/gps-navigation.png"
                    Layout.margins: 5
                    fillMode:Image.PreserveAspectFit
                    // anchors.left: parent.left

                }
                Rectangle {
                    Layout.preferredHeight: parent.height * 0.8
                    Layout.preferredWidth: 3
                }
                Image {
                    id: settIcon
                    Layout.preferredHeight: parent.height * 0.8
                    Layout.preferredWidth: parent.width / 6
                    source: "qrc:/new/icons/settings.png"
                    Layout.margins: 5
                    fillMode:Image.PreserveAspectFit
                    // anchors.left: parent.left

                }
                Rectangle {
                    Layout.preferredHeight: parent.height * 0.8
                    Layout.preferredWidth: 3
                }
                Image {
                    id: callIcon
                    Layout.preferredHeight: parent.height * 0.8
                    Layout.preferredWidth: parent.width / 6

                    fillMode:Image.PreserveAspectFit
                    Layout.margins: 5
                    source: "qrc:/new/icons/phone-call.png"

                    // anchors.left: parent.left

                }
                Rectangle {
                    Layout.preferredHeight: parent.height * 0.8
                    Layout.preferredWidth: 3
                }
                Image {
                    id: madiaIcon
                    Layout.preferredHeight: parent.height * 0.8
                    Layout.preferredWidth: parent.width / 6
                    Layout.margins: 5
                    fillMode:Image.PreserveAspectFit
                    source: "qrc:/new/icons/music.png"

                    // anchors.left: parent.left

                }
            }
        }
    }
}
