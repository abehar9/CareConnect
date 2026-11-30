import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root
    required property ListModel missions
    signal openMission(int idx)

    property string activeFilter: "TOUT"

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 12

        Text {
            text: "Missions Flash à proximité"
            font.pixelSize: 18
            font.bold: true
            color: "#1E293B"
        }

        // Filtres rapides (Réduction de la charge de travail)
        RowLayout {
            spacing: 8
            Repeater {
                model: ["TOUT", "CRITIQUE", "< 10 km"]
                delegate: Button {
                    text: modelData
                    checkable: true
                    checked: root.activeFilter === modelData
                    onClicked: root.activeFilter = modelData

                    background: Rectangle {
                        radius: 16
                        color: parent.checked ? "#0F4C81" : "white"
                        border.color: "#CBD5E1"
                    }
                    contentItem: Text {
                        text: parent.text
                        color: parent.checked ? "white" : "#334155"
                        font.bold: parent.checked
                        font.pixelSize: 12
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }
            }
        }

        ListView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            model: root.missions
            spacing: 12
            clip: true

            delegate: Item {
                width: ListView.view.width
                property bool visibleByFilter:
                    root.activeFilter === "TOUT" ||
                    (root.activeFilter === "CRITIQUE" && model.urgency === "CRITIQUE") ||
                    (root.activeFilter === "< 10 km" && model.distanceKm < 10)

                height: visibleByFilter ? card.implicitHeight : 0
                visible: visibleByFilter

                Rectangle {
                    id: card
                    width: parent.width
                    implicitHeight: cardCol.implicitHeight + 24
                    radius: 12
                    color: "white"
                    border.color: model.applied ? "#16A34A" : (model.urgency === "CRITIQUE" ? "#FCA5A5" : "#E2E8F0")
                    border.width: model.applied ? 2 : 1

                    ColumnLayout {
                        id: cardCol
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 6

                        RowLayout {
                            Layout.fillWidth: true
                            Rectangle {
                                radius: 6
                                color: model.urgency === "CRITIQUE" ? "#FEE2E2" : "#FEF3C7"
                                implicitWidth: urgTxt.implicitWidth + 12
                                implicitHeight: 22
                                Text {
                                    id: urgTxt
                                    anchors.centerIn: parent
                                    text: model.urgency === "CRITIQUE" ? "🔥 URGENCE CRITIQUE" : "⚡ RENFORT"
                                    font.pixelSize: 11
                                    font.bold: true
                                    color: model.urgency === "CRITIQUE" ? "#B91C1C" : "#B45309"
                                }
                            }

                            Item { Layout.fillWidth: true }

                            Text {
                                text: model.distanceKm + " km"
                                font.pixelSize: 12
                                font.bold: true
                                color: "#475569"
                            }
                        }

                        Text {
                            text: model.title
                            font.pixelSize: 15
                            font.bold: true
                            color: "#0F172A"
                            wrapMode: Text.WordWrap
                            Layout.fillWidth: true
                        }

                        Text {
                            text: model.facility + " • " + model.city
                            font.pixelSize: 13
                            color: "#475569"
                        }

                        Text {
                            text: "🕒 " + model.schedule
                            font.pixelSize: 13
                            color: "#334155"
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            Layout.topMargin: 4

                            Text {
                                text: model.rate
                                font.pixelSize: 14
                                font.bold: true
                                color: "#0F4C81"
                            }

                            Item { Layout.fillWidth: true }

                            Rectangle {
                                radius: 8
                                color: model.applied ? "#DCFCE7" : "#0F4C81"
                                implicitWidth: btnLabel.implicitWidth + 20
                                implicitHeight: 32
                                Text {
                                    id: btnLabel
                                    anchors.centerIn: parent
                                    text: model.applied ? "✓ Candidature envoyée" : "Voir & Postuler →"
                                    color: model.applied ? "#166534" : "white"
                                    font.pixelSize: 12
                                    font.bold: true
                                }
                            }
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: root.openMission(index)
                    }
                }
            }
        }
    }
}