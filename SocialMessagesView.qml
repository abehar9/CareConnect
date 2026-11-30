import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root
    required property ListModel posts
    required property ListModel messages

    property int subTab: 0

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 12

        RowLayout {
            Layout.fillWidth: true
            Button {
                Layout.fillWidth: true
                text: "Fil d'actualité pro"
                checked: root.subTab === 0
                onClicked: root.subTab = 0
            }
            Button {
                Layout.fillWidth: true
                text: "Messages (" + root.messages.count + ")"
                checked: root.subTab === 1
                onClicked: root.subTab = 1
            }
        }

        // Vue 1 : Fil d'actualité médical
        ListView {
            visible: root.subTab === 0
            Layout.fillWidth: true
            Layout.fillHeight: true
            model: root.posts
            spacing: 10
            clip: true

            delegate: Rectangle {
                width: ListView.view.width
                implicitHeight: postCol.implicitHeight + 20
                radius: 10
                color: "white"
                border.color: "#E2E8F0"

                ColumnLayout {
                    id: postCol
                    anchors.fill: parent
                    anchors.margins: 10
                    spacing: 6

                    Text {
                        text: model.author + " • " + model.timeAgo
                        font.bold: true
                        font.pixelSize: 13
                        color: "#0F172A"
                    }
                    Text {
                        text: model.role
                        font.pixelSize: 11
                        color: "#64748B"
                    }
                    Text {
                        text: model.content
                        font.pixelSize: 13
                        color: "#334155"
                        wrapMode: Text.WordWrap
                        Layout.fillWidth: true
                    }
                    Button {
                        text: (model.liked ? "❤️ Soutenu (" : "🤍 Soutenir (") + model.likes + ")"
                        onClicked: {
                            var newLiked = !model.liked
                            root.posts.setProperty(index, "liked", newLiked)
                            root.posts.setProperty(index, "likes", model.likes + (newLiked ? 1 : -1))
                        }
                    }
                }
            }
        }

        // Vue 2 : Messagerie directe avec les établissements
        ColumnLayout {
            visible: root.subTab === 1
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 10

            ListView {
                Layout.fillWidth: true
                Layout.fillHeight: true
                model: root.messages
                spacing: 8
                clip: true

                delegate: Rectangle {
                    width: ListView.view.width
                    implicitHeight: msgCol.implicitHeight + 18
                    radius: 10
                    color: model.unread ? "#EFF6FF" : "white"
                    border.color: "#CBD5E1"

                    ColumnLayout {
                        id: msgCol
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 4

                        RowLayout {
                            Layout.fillWidth: true
                            Text {
                                text: model.sender
                                font.bold: true
                                font.pixelSize: 13
                            }
                            Item { Layout.fillWidth: true }
                            Text {
                                text: model.time
                                font.pixelSize: 11
                                color: "#64748B"
                            }
                        }
                        Text {
                            text: model.preview
                            font.pixelSize: 13
                            color: "#334155"
                            wrapMode: Text.WordWrap
                            Layout.fillWidth: true
                        }
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                TextField {
                    id: replyField
                    Layout.fillWidth: true
                    placeholderText: "Répondre à M. Girard..."
                }
                Button {
                    text: "Envoyer"
                    enabled: replyField.text.trim().length > 0
                    onClicked: {
                        root.messages.insert(0, {
                            sender: "Moi (Camille Laurent)",
                            facility: "Réponse directe",
                            preview: replyField.text.trim(),
                            time: "À l'instant",
                            unread: false
                        })
                        replyField.text = ""
                    }
                }
            }
        }
    }
}