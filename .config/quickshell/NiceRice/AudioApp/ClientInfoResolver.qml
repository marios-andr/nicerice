import QtQuick
import Quickshell
import Quickshell.Io
import "../resources/js/pwClientCache.js" as ClientCache

QtObject {
    id: clientInfoResolver

    property string appId: ""

    property string appName: ""

    property string appBin: ""

    // The client ID to query (set this from node.properties["client.id"])
    property string clientId: ""

    function apply(info) {
        appId = info.appId;
        appName = info.appName;
        appBin = info.appBin;
    }

    onClientIdChanged: {
        if (clientId === "")
            return;

        // Client ids are not reused while PipeWire runs, so a cached hit is safe.
        const cached = ClientCache.get(clientId);
        if (cached) {
            apply(cached);
            return;
        }

        pwProcess.running = false;
        Qt.callLater(() => {
            pwProcess.running = true;
        });
    }

    property Process pwProcess: Process {
        id: pwProcess
        // pw-cli info outputs the properties of a specific object ID
        command: ["pw-cli", "i", clientInfoResolver.clientId]
        running: false

        stdout: StdioCollector {
            onStreamFinished: {
                const output = text;

                const appIdMatch = output.match(/pipewire\.access\.portal\.app_id = "(.*?)"/);
                const appNameMatch = output.match(/application\.name = "(.*?)"/);
                const appBinMatch = output.match(/application\.process\.binary = "(.*?)"/);

                const info = {
                    appId: appIdMatch ? appIdMatch[1] : "",
                    appName: appNameMatch ? appNameMatch[1] : "",
                    appBin: appBinMatch ? appBinMatch[1] : ""
                };

                ClientCache.put(clientInfoResolver.clientId, info);
                clientInfoResolver.apply(info);
            }
        }
    }
}
