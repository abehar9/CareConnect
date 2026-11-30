import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root
    required property string userName
    required property string userRole
    required property string userRpps
    required property bool isAvailable
    required property bool documentsComplete

    signal toggleAvailable(bool val)
    signal toggleDocuments(bool val)

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 14

        Rectangle {
            Layout.fillWidth: true
            implicitHeight: profCol.implicitHeight + 24
            radius: 12
            color: "white"
            border.color: "#E2E8F0"

            ColumnLayout {
                id: profCol
                anchors.fill: parent
                anchors.margins: 12
                spacing: 6

                Text {
                    text: root.userName
                    font.pixelSize: 18
                    font.bold: true
                    color: "#0F172A"
                }
                Text {
                    text: root.userRole
                    font.pixelSize: 13
                    color: "#475569"
                }
                Text {
                    text: "N° RPPS : " + root.userRpps + " (Authentifié)"
                    font.pixelSize: 12
                    font.bold: true
                    color: "#0F4C81"
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            implicitHeight: ctrlCol.implicitHeight + 24
            radius: 12
            color: "white"
            border.color: "#E2E8F0"

            ColumnLayout {
                id: ctrlCol
                anchors.fill: parent
                anchors.margins: 12
                spacing: 10

                Text {
                    text: "Paramètres & Démonstration IHM"
                    font.bold: true
                    font.pixelSize: 14
                }

                Switch {
                    text: "Disponible pour les missions Flash"
                    checked: root.isAvailable
                    onToggled: root.toggleAvailable(checked)
                }

                Switch {
                    text: "Dossier justificatif complet (Diplôme + RCP)"
                    checked: root.documentsComplete
                    onToggled: root.toggleDocuments(checked)
                }

                Text {
                    text: "Astuce démo : désactivez le dossier justificatif ci-dessus puis tentez de postuler à une mission pour montrer la prévention d'erreurs au professeur."
                    font.pixelSize: 12
                    color: "#64748B"
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                }
            }
        }

        Item { Layout.fillHeight: true }
    }
}