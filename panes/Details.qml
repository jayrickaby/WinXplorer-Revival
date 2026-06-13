import QtQuick
import QtQuick.Layouts

import org.kde.kirigami as Kirigami

Item {
    id: detailsPane

    readonly property string iconName: root.selectedFile != null ? root.selectedFile.model.iconName : filesModel.currentDirIcon
    readonly property string header: root.selectedFile != null ? root.selectedFile.model.name : filesModel.count + " items"
    readonly property string description: root.selectedFile != null ? root.selectedFile.model.mimeType : ""

    readonly property bool isFile: root.selectedFile != null
    readonly property string dateModified: root.selectedFile != null ? root.selectedFile.model.modifiedDate : ""
    readonly property string size: root.selectedFile != null ? root.selectedFile.model.size : ""
    readonly property string dateCreated: root.selectedFile != null ? root.selectedFile.model.createdDate : ""

    property int sharedHeight: 52

    implicitHeight: sharedHeight

    Rectangle {
        id: shadowBG
        border.width: 0
        anchors.fill: parent

        gradient: Gradient {
            orientation: Gradient.Vertical

            GradientStop { position: 0.0; color: "#ccd9ea" }
            GradientStop { position: 0.08; color: "#f1f5fb" }

        }
    }

    // BorderImage {
    //     visible: false
    //     anchors.fill: parent

    //     border {
    //         top: 4
    //         bottom: 0
    //         left: 1
    //         right: 1
    //     }
    //     source: "qrc:/aero/misc/detailsShadow.png"
    // }

    Row {
        id: detailsRow
        height: sharedHeight
        topPadding: 4
        anchors {
            bottom: parent.bottom
            left: parent.left
            leftMargin: 4
            right: parent.right
            rightMargin: 4
        }

        spacing: 2

        Item {
            id: spacerStart
            x: 0
            width: 12
            height: 1
        }

        Kirigami.Icon {
            id: icon

            width: 45
            height: width
            roundToIconSize: false

            source: detailsPane.iconName
        }

        Item { id: spacerIconToPane; width: 7; height: 1 }

        ColumnLayout {
            anchors.top: parent.top

            uniformCellSizes: true
            spacing: 2

            Text {
                text: detailsPane.header
                font.pointSize: 10
            }
            Text {
                text: detailsPane.description
            }
            Item { Layout.fillHeight: true }
        }
        RowLayout {
            anchors.top: parent.top

            spacing: 2

            visible: detailsPane.isFile

            ColumnLayout {
                spacing: 0

                Text {
                    Layout.minimumWidth: parent.width

                    text: "Date modified: "
                    horizontalAlignment: Text.AlignRight
                    opacity: 0.5
                }
                Text {
                    Layout.minimumWidth: parent.width

                    text: "Size: "
                    horizontalAlignment: Text.AlignRight
                    opacity: 0.5
                }
                Text {
                    Layout.minimumWidth: parent.width

                    text: "Date created: "
                    horizontalAlignment: Text.AlignRight
                    opacity: 0.5
                }
            }
            ColumnLayout {
                uniformCellSizes: true
                spacing: 0

                Text { text: detailsPane.dateModified }
                Text { text: detailsPane.size }
                Text { text: detailsPane.dateCreated }
            }
        }

    }
}
