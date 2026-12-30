// swiftc -swift-version 5 -D TEST_FIX_LOG Source/main.swift Tests/FixLogTests.swift -o /tmp/TypoFixTests && /tmp/TypoFixTests
import Foundation

func runFixLogTests() async throws {
    precondition(prefersClipboard(appName: "Google Chrome", bundleID: nil))
    precondition(prefersClipboard(appName: "Chrome", bundleID: "com.google.Chrome"))
    precondition(prefersClipboard(appName: "Chrome", bundleID: "com.google.Chrome.canary"))
    precondition(prefersClipboard(appName: "ChatGPT", bundleID: nil))
    precondition(!prefersClipboard(appName: "TextEdit", bundleID: "com.apple.TextEdit"))

    // An acknowledged edit can leave a web editor unchanged.
    let original = "Teh  parts shiped."
    let fixed = "The parts shipped."
    let draft = FieldSnapshot(value: original, selection: NSRange(location: 0, length: original.utf16.count))
    precondition(draft.result(after: original, original: original, fixed: fixed) == .unchanged)
    precondition(draft.result(after: fixed, original: original, fixed: fixed) == .verified)
    precondition(draft.result(after: nil, original: original, fixed: fixed) == .unknown)
    precondition(draft.result(after: original + fixed, original: original, fixed: fixed) == .unknown)
    precondition(draft != FieldSnapshot(value: original, selection: NSRange(location: 3, length: 0)))
    precondition(draft != FieldSnapshot(value: fixed, selection: draft.selection))
    let part = FieldSnapshot(value: "🔧 teh part\u{a0}teh", selection: NSRange(location: 3, length: 3))
    precondition(part.result(after: "🔧 the part teh", original: "teh", fixed: "the") == .verified)
    precondition(part.result(after: "🔧 teh part the", original: "teh", fixed: "the") == .unknown)
    let invalid = FieldSnapshot(value: "abc", selection: NSRange(location: 9, length: 2))
    precondition(invalid.result(after: "abc", original: "abc xyz", fixed: "xyz") == .unknown)
    print("Chrome routing and replacement verification tests passed.")

    let files = FileManager.default
    let root = files.temporaryDirectory.appending(path: UUID().uuidString)
    let url = root.appending(path: "TypoFix/Corrections.txt")
    let originalPreference = UserDefaults.standard.object(forKey: "logFixes")
    defer {
        UserDefaults.standard.set(originalPreference, forKey: "logFixes")
        try? files.removeItem(at: root)
    }
    FixLog.enabled = true
    let log = FixLog(url: url)
    try log.prepareForViewing() // View Log before the first check
    let attributes = try files.attributesOfItem(atPath: url.path)
    precondition(attributes[.posixPermissions] as? Int == 0o600)
    log.record("Test check", startingCheck: true)

    let cases = [
        ("  teh ", " The\n", "  The ", "correction accepted"),
        ("Café", "Café", "Café", "unchanged"),
        ("Hi", "", "Hi", "empty reply"),
        ("Go", " \t\n", "Go", "empty reply"),
        ("test", "one\ntwo", "test", "rejected extra line break"),
        ("word", "This is far too long for a single word.", "word", "rejected length change")
    ]
    for (index, test) in cases.enumerated() {
        let (input, reply, expected, outcome) = test
        let number = index + 1
        let result = try await correctLine(input, number: number, log: log) { prompt in
            let core = input.trimmingCharacters(in: .whitespacesAndNewlines)
            precondition(prompt == "<text>\n\(core)\n</text>")
            let before = try String(contentsOf: url, encoding: .utf8)
            precondition(before.hasSuffix("Line \(number) sent to Apple Intelligence: \(core.debugDescription)\n"))
            return reply
        }
        precondition(result == expected)
        let text = try String(contentsOf: url, encoding: .utf8)
        let last = text.split(separator: "\n").last!
        precondition(last.contains(outcome) && last.hasSuffix(reply.debugDescription))
    }

    let skipped = try await correctLine("123", number: 7, log: log) { _ in fatalError("Sent nonletters") }
    precondition(skipped == "123")
    do {
        _ = try await correctLine("test", number: 8, log: log) { _ in
            throw NSError(domain: "TestModel", code: 41, userInfo: [NSLocalizedDescriptionKey: "No reply"])
        }
        fatalError("The model error was swallowed")
    } catch {
        precondition((error as NSError).code == 41)
    }
    let text = try String(contentsOf: url, encoding: .utf8)
    precondition(text.contains("Line 7 skipped") && text.contains("Apple Intelligence error (TestModel 41): No reply"))

    FixLog.enabled = false
    log.record("disabled while waiting")
    let privateCheck = FixLog(url: url)
    FixLog.enabled = true
    privateCheck.record("started with logging off")
    let afterToggle = try String(contentsOf: url, encoding: .utf8)
    precondition(afterToggle == text)

    let handle = try log.openFile()
    try handle.truncate(atOffset: 5 * 1024 * 1024)
    try handle.close()
    log.record("last event")
    FixLog(url: url).record("next check", startingCheck: true)
    let previous = try String(contentsOf: url.deletingLastPathComponent().appending(path: "Corrections.previous.txt"), encoding: .utf8)
    let current = try String(contentsOf: url, encoding: .utf8)
    precondition(previous.hasSuffix("last event\n") && !current.contains("last event") && current.hasSuffix("next check\n"))
    let archive = url.deletingLastPathComponent().appending(path: "Corrections.previous.txt")
    let now = try Date.ISO8601FormatStyle().parse("2026-12-30T17:00:00Z")
    let old = "[2026-12-27T11:59:59.999-0500] [00000001] expired error\n  details\n"
    let recent = "[2026-12-27T18:00:00.000+0100] [00000002] exactly 72 hours old\n"
    let newest = "[2026-12-30T12:00:00.000-0500] [00000003] Café 🔧\n"
    try Data((old + "\n" + recent + newest).utf8).write(to: url)
    try Data((old + newest).utf8).write(to: archive)
    FixLog.enabled = false
    log.prune(now: now)
    let trimmed = try String(contentsOf: url, encoding: .utf8)
    let trimmedArchive = try String(contentsOf: archive, encoding: .utf8)
    precondition(trimmed == recent + newest && trimmedArchive == newest)
    for file in [url, archive] {
        let permissions = try files.attributesOfItem(atPath: file.path)[.posixPermissions] as? Int
        precondition(permissions == 0o600)
    }
    log.prune(now: now.addingTimeInterval(72 * 60 * 60 + 1))
    precondition(!files.fileExists(atPath: url.path) && !files.fileExists(atPath: archive.path))
    FixLog.enabled = true
    FixLog(url: url).record("new check after cleanup", startingCheck: true)
    log.prune()
    let restarted = try String(contentsOf: url, encoding: .utf8)
    precondition(restarted.hasSuffix("new check after cleanup\n"))
    print("72-hour retention tests passed for current and rotated logs, including disabled logging.")
    print("Fix log tests passed.")
}
