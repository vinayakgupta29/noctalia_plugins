import QtQuick 2.15
import qs.Commons
import qs.Services.UI
import qs.Widgets
import Quickshell

NIconButton {
    id: root
    property var pluginApi
    property ShellScreen screen
    icon: "language"

    applyUiScale: false 
    onClicked: {
      pluginApi.openPanel("panel", this)
    }

    NPopupContextMenu {
        id: contextMenu
        model: pluginApi.pluginSettings.ims.map(function(im) {
            return { label: im, action: im }
        })

        onTriggered: function(action) {
            if (!action) return
            pluginApi.pluginSettings.setInputMethod(action)
        }
    }
}
