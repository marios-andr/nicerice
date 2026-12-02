import QtQuick
import Quickshell
import "../resources/js/search.js" as Search

Provider {
    name: "Apps"
    property var prepared: Search.prepare(DesktopEntries.applications.values)

    property var frequencies: []

    property string lastQuery: ""
    onPreparedChanged: update(lastQuery)
    onFrequenciesChanged: update(lastQuery)

    function update(query: string) {
        results = Search.search(query, prepared, frequencies);
        lastQuery = query;
    }
}
