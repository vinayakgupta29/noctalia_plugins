import QtQuick 2.15
import Quickshell
import Quickshell.Io

Item {
    id: root
    required property var pluginApi

    property string currentInputMethod: "unknown"
    property var inputMethods: []

    // ---- Fetch current input method ----
    Process {
        id: getCurrent
        command: ["/usr/bin/fcitx5-remote", "-n"]

        stdout: StdioCollector {
            onStreamFinished: {
              root.currentInputMethod = text.trim()
              if (pluginApi.pluginSettings) pluginApi.pluginSettings.currentIm = root.currentInputMethod
                console.log("Current IM:", root.currentInputMethod)
            }
        }
    }

    // ---- Fetch available methods ----
    Process {
        id: getAll
        command: ["sh", "-c",
                  "awk -F= 'BEGIN { IGNORECASE=1 } /^Name=/ && $0 !~ /Default/ { print $2 }' \"$HOME/.config/fcitx5/profile\""
        ]

        stdout: StdioCollector {
            onStreamFinished: {
              root.inputMethods = text.trim().split("\n").filter(function(e){ return e.length > 0 })
              if (pluginApi.pluginSettings) pluginApi.pluginSettings.ims = root.inputMethods
                console.log("Available IMs:", root.inputMethods)
            }
        }
    }

   // ---- Switch input method ----
Process {
    id: setProcess
    stdout: StdioCollector {}
    onExited: {
        console.log("Switched IM to:", root.currentInputMethod)
    }
}

function setInputMethod(method) {
    setProcess.command = ["/usr/bin/fcitx5-remote", "-s", method]
    setProcess.running = true
    root.currentInputMethod = method
}
    Component.onCompleted: {
        getCurrent.running = true
        getAll.running = true

        // expose properties & functions to pluginApi
        if (pluginApi) {
            pluginApi.pluginSettings.currentIm = root.currentInputMethod
            pluginApi.pluginSettings.ims = root.inputMethods
            pluginApi.pluginSettings.setInputMethod = setInputMethod
          }
    }
}
