import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: window
    width: 430
    height: 820
    visible: true
    title: "CareConnect — Prototype IHM"
    color: "#F4F7FA"

    // --- État global simulé (Modèle utilisateur & données fictives) ---
    property string userName: "Camille Laurent"
    property string userRole: "Infirmière Diplômée d'État (IDE) — Pédiatrie"
    property string userRpps: "10105849201"
    property bool isAvailable: true
    property bool documentsComplete: true
    property int currentTab: 0
    property int selectedMissionIndex: -1

    ListModel {
        id: missionsModel
        ListElement {
            title: "Urgences Pédiatriques — Garde de jour"
            facility: "CHU Grenoble Alpes"
            city: "La Tronche"
            distanceKm: 6
            schedule: "Demain • 07h00 – 19h00 (12h)"
            rate: "380 € brut"
            urgency: "CRITIQUE"
            specialty: "Pédiatrie"
            requirements: "Diplôme IDE, expérience urgences ou pédiatrie souhaitée."
            applied: false
        }
        ListElement {
            title: "Médecine Interne — Renfort après-midi"
            facility: "Clinique des Alpes"
            city: "Grenoble"
            distanceKm: 11
            schedule: "Jeudi • 13h30 – 21h00 (7h30)"
            rate: "240 € brut"
            urgency: "URGENT"
            specialty: "Médecine"
            requirements: "Diplôme IDE, numéro RPPS valide."
            applied: false
        }
        ListElement {
            title: "Unité Protégée — Remplacement de nuit"
            facility: "EHPAD Les Tilleuls"
            city: "Meylan"
            distanceKm: 4
            schedule: "Ce soir • 20h00 – 08h00 (12h)"
            rate: "310 € brut"
            urgency: "CRITIQUE"
            specialty: "Gériatrie"
            requirements: "IDE ou Aide-Soignant expérimenté."
            applied: false
        }
    }

    ListModel {
        id: postsModel
        ListElement {
            author: "Dr. Thomas Mercier"
            role: "Médecin urgentiste • CHU Grenoble"
            timeAgo: "Il y a 2h"
            content: "Nouveau protocole d'accueil rapide mis en place pour les soignants remplaçants aux urgences : badge et accès logiciel prêts dès l'arrivée."
            likes: 24
            liked: false
        }
        ListElement {
            author: "Claire Moreau"
            role: "Cadre de santé • Clinique des Alpes"
            timeAgo: "Hier"
            content: "Merci aux 4 infirmiers intérimaires qui ont répondu en moins de 30 minutes via CareConnect ce week-end !"
            likes: 41
            liked: true
        }
    }

    ListModel {
        id: messagesModel
        ListElement {
            sender: "M. Girard (Cadre de santé)"
            facility: "CHU Grenoble Alpes"
            preview: "Bonjour Camille, votre profil vérifié correspond parfaitement au besoin de demain."
            time: "10:42"
            unread: true
        }
        ListElement {
            sender: "Service RH — Clinique des Alpes"
            facility: "Grenoble"
            preview: "Votre attestation d'assurance RCP a bien été validée."
            time: "Hier"
            unread: false
        }
    }

    // --- En-tête commun (Cohérence visuelle & Guidage) ---
    header: Rectangle {
            height: 64
            color: "#0F4C81"

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 16
                anchors.rightMargin: 16

                // --- Logo ---
                Image {
                    id: appLogo
                    source: "/Users/martiniani/Desktop/IHM/CareConnect/logo_careconnect.png"

                    // Ajustements pour l'affichage
                    Layout.preferredWidth: 48  // Taille du logo dans l'en-tête
                    Layout.preferredHeight: 48 // Taille du logo dans l'en-tête
                    fillMode: Image.PreserveAspectFit // Garde les proportions de l'image
                    smooth: true // Pour un affichage de meilleure qualité

                    // Optionnel : Un petit espacement à droite du logo
                    Layout.rightMargin: 10
                }
                // --- FIN DU REMPLACEMENT ---

                ColumnLayout {
                    spacing: 2
                    // --- Optionnel : Tu peux garder le texte "CareConnect" ou l'enlever ---
                    // Si tu enlèves le texte, ajuste Layout.fillWidth de l'Item spacer
                    Text {
                        text: "CareConnect" // Ou supprime cette ligne si le logo suffit
                        color: "white"
                        font.pixelSize: 20
                        font.bold: true
                    }
                    Text {
                        text: isAvailable ? "● Disponible pour missions Flash" : "○ Indisponible"
                        color: isAvailable ? "#7CE8B5" : "#CBD5E1"
                        font.pixelSize: 12
                    }
                }

                Item { Layout.fillWidth: true }

                Rectangle {
                    radius: 12
                    color: "#1E6091"
                    implicitWidth: badgeText.implicitWidth + 16
                    implicitHeight: 28
                    Text {
                        id: badgeText
                        anchors.centerIn: parent
                        text: "RPPS Vérifié"
                        color: "white"
                        font.pixelSize: 12
                        font.bold: true
                    }
                }
            }
        }

    // --- Contenu principal ---
    StackLayout {
        anchors.fill: parent
        currentIndex: window.currentTab

        MissionsView {
            missions: missionsModel
            onOpenMission: (idx) => {
                window.selectedMissionIndex = idx
                detailDialog.open()
            }
        }

        SocialMessagesView {
            posts: postsModel
            messages: messagesModel
        }

        ProfileView {
            userName: window.userName
            userRole: window.userRole
            userRpps: window.userRpps
            isAvailable: window.isAvailable
            documentsComplete: window.documentsComplete
            onToggleAvailable: (val) => window.isAvailable = val
            onToggleDocuments: (val) => window.documentsComplete = val
        }
    }

    // --- Pop-up de détail & candidature en 1 clic ---
    MissionDetailDialog {
        id: detailDialog
        missions: missionsModel
        missionIndex: window.selectedMissionIndex
        documentsComplete: window.documentsComplete
        onGoToProfile: {
            detailDialog.close()
            window.currentTab = 2
        }
    }

    // --- Barre de navigation inférieure ---
    footer: Rectangle {
        height: 62
        color: "white"
        border.color: "#E2E8F0"
        border.width: 1

        RowLayout {
            anchors.fill: parent
            spacing: 0

            Repeater {
                model: [
                    { label: "Flash Missions", icon: "⚡" },
                    { label: "Réseau & Chat", icon: "💬" },
                    { label: "Mon Profil", icon: "🩺" }
                ]

                delegate: Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    color: window.currentTab === index ? "#EFF6FF" : "transparent"

                    ColumnLayout {
                        anchors.centerIn: parent
                        spacing: 2
                        Text {
                            Layout.alignment: Qt.AlignHCenter
                            text: modelData.icon
                            font.pixelSize: 18
                        }
                        Text {
                            Layout.alignment: Qt.AlignHCenter
                            text: modelData.label
                            font.pixelSize: 12
                            font.bold: window.currentTab === index
                            color: window.currentTab === index ? "#0F4C81" : "#64748B"
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: window.currentTab = index
                    }
                }
            }
        }
    }
}