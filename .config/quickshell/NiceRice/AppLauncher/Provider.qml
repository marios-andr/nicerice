import QtQuick

// Base for launcher providers. Only AppsProvider needs the prepared desktop-entry
// index; the other providers used to inherit from AppsProvider and so each built
// (and re-sorted) their own copy of it every time the launcher opened.
QtObject {
    property string prefix: ""
    property string icon: ""
    property string name: ""
    property var results: [] //[{ name, icon, desc, execute: function }]

    function update(query: string) {
        results = [];
    }
}
