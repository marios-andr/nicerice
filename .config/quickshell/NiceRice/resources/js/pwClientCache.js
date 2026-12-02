.pragma library

// Shared across every importer (.pragma library => one instance per engine).
// pw-cli lookups are cached per client id so re-opening the audio popup doesn't
// spawn one `pw-cli` process per stream every single time.
const cache = {}

function get(clientId) {
    return cache[clientId]
}

function put(clientId, info) {
    cache[clientId] = info
}
