ClipTrim is a small macOS utility which takes what's in my clipboard and trims the whitespace (spaces, tabs, etc.) out of it.

It is a single-file Swift script that uses `NSPasteboard` directly — no shell piping through `pbpaste`/`pbcopy`.

**To use it:**

```bash
# Run directly (interpreted)
swift ClipTrim.swift

# Or compile it for instant execution
swiftc ClipTrim.swift -o cliptrim
./cliptrim
```

**What it does to each clipboard read:**
1. Trims leading/trailing whitespace from every line
2. Strips trailing blank lines
3. Writes the clean result back to the clipboard

**To make it a hotkey**, drop the compiled binary somewhere in your `$PATH` and wire it up with whichever launcher you prefer — Raycast (create a Script Command), Automator (Run Shell Script action → wrap in a Quick Action), Hammerspoon, Karabiner, etc.
