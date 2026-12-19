pragma ComponentBehavior: Bound

import QtQuick
import qs.Common
import qs.Modules.Plugins
import qs.Services

BasePill {
    id: root
    property var widgetData: null
    property var surfaceContext: null
    readonly property bool playerAvailable: source.available
    enableBackgroundHover: true
    MediaActivitySource { id: source }
    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.MiddleButton | Qt.BackButton | Qt.ForwardButton
        enabled: source.available
        onClicked: mouse => {
            if (mouse.button === Qt.MiddleButton) {
                if (MprisController.activePlayer?.canTogglePlaying) {
                    SessionData.suppressOSDTemporarily();
                    MprisController.activePlayer.togglePlaying();
                }
            } else if (mouse.button === Qt.BackButton) {
                MprisController.previous();
            } else if (mouse.button === Qt.ForwardButton) {
                MprisController.next();
            }
        }
    }
    content: Component {
        MediaActivityFace {
            mediaModel: source
            widgetData: root.widgetData
            dense: true
            isVertical: root.isVerticalOrientation
            contentScale: root.surfaceContext?.kind === "dock" ? root.widgetThickness / 40 : 1
            artworkSize: Math.min(root.widgetThickness, Theme.iconSizeLarge * contentScale)
            enabled: root.surfaceLive
            onClockClicked: root.clicked()
        }
    }
}
