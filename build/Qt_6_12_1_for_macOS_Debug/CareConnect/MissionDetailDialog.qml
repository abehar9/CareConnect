import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Dialog {
    id: dialog
    required property ListModel missions
    property int missionIndex: -1
    property bool documentsComplete: true
    signal goToProfile()

    anchors.centerIn: parent
    width: Math.min(parent.width - 32, 390)
    modal: true
    title: "Détail de la mission Flash"

    property var currentItem: (missionIndex >= 0 && missionIndex < missions.count)
                              ? missions.get(missionIndex) : null

    contentItem: ColumnLayout {
        spacing: 12
        visible: dialog.currentItem !== null

        Text {
            text: dialog.currentItem ? dialog.currentItem.title : ""
            font.pixelSize: 16
            font.bold: true
            wrapMode: Text.WordWrap
            Layout.fillWidth: true
        }

        Text {
            text: dialog.currentItem ? (dialog.currentItem.facility + " (" + dialog.currentItem.city + " — " + dialog.currentItem.distanceKm + " km)") : ""
            color: "#475569"
            font.pixelSize: 13
        }

        Text {
            text: dialog.currentItem ? ("Horaires : " + dialog.currentItem.schedule + "\nRémunération : " + dialog.currentItem.rate) : ""
            font.pixelSize: 13
            color: "#1E293B"
        }

        Rectangle {
            Layout.fillWidth: true
            implicitHeight: reqText.implicitHeight + 16
            radius: 8
            color: "#F8FAFC"
            border.color: "#E2E8F0"
            Text {
                id: reqText
                anchors.fill: parent
                anchors.margins: 8
                text: "Prérequis : " + (dialog.currentItem ? dialog.currentItem.requirements : "")
                wrapMode: Text.WordWrap
                font.pixelSize: 12
                color: "#334155"
            }
        }

        // Critère IHM : Prévention d'erreurs si document manquant
        Rectangle {
            visible: !dialog.documentsComplete
            Layout.fillWidth: true
            implicitHeight: warnCol.implicitHeight + 16
            radius: 8
            color: "#FEF2F2"
            border.color: "#EF4444"

            ColumnLayout {
                id: warnCol
                anchors.fill: parent
                anchors.margins: 8
                spacing: 6
                Text {
                    text: "⚠️ Candidature bloquée : attestation RCP manquante dans votre profil."
                    color: "#B91C1C"
                    font.pixelSize: 12
                    font.bold: true
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                }
                Button {
                    text: "Compléter mon profil"
                    onClicked: dialog.goToProfile()
                }
            }
        }

        // Action principale en 1 clic ou annulation (Contrôle utilisateur)
        Button {
            Layout.fillWidth: true
            enabled: dialog.documentsComplete
            text: (dialog.currentItem && dialog.currentItem.applied)
                  ? "Annuler ma candidature"
                  : "⚡ Postuler en 1 clic (Profil pré-validé)"

            onClicked: {
                if (dialog.currentItem) {
                    missions.setProperty(dialog.missionIndex, "applied", !dialog.currentItem.applied)
                }
            }
        }
    }

    standardButtons: Dialog.Close
}