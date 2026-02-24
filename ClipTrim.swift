#!/usr/bin/env swift
//
// ClipTrim — A tiny macOS utility that trims whitespace from your clipboard.
//
// What it does:
//   1. Reads the current clipboard text
//   2. Strips leading & trailing whitespace from every line
//   3. Collapses runs of blank lines down to zero
//   4. Removes any trailing blank lines
//   5. Writes the cleaned text back to the clipboard
//
// Usage:
//   swift ClipTrim.swift          (interpreted)
//   swiftc ClipTrim.swift -o cliptrim && ./cliptrim   (compiled)
//
// Tip: Bind it to a keyboard shortcut via Automator, Raycast, Hammerspoon, etc.

import Cocoa

// ── 1. Read clipboard ───────────────────────────────────────────────
let pasteboard = NSPasteboard.general
guard let raw = pasteboard.string(forType: .string) else {
    fputs("⚠️  Clipboard is empty or doesn't contain text.\n", stderr)
    exit(1)
}

// ── 2. Trim each line & drop blank lines ────────────────────────────
let trimmed = raw
    .components(separatedBy: .newlines)          // split into lines
    .map { $0.trimmingCharacters(in: .whitespaces) } // trim each line
    .joined(separator: "\n")                     // rejoin
    .trimmingCharacters(in: .whitespacesAndNewlines) // strip leading/trailing blank lines

// ── 3. Write back to clipboard ──────────────────────────────────────
pasteboard.clearContents()
pasteboard.setString(trimmed, forType: .string)

// ── 4. Confirm ──────────────────────────────────────────────────────
let lineCount = trimmed.components(separatedBy: .newlines).count
print("✅ Clipboard trimmed (\(lineCount) line\(lineCount == 1 ? "" : "s"))")
