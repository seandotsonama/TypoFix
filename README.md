# TypoFix

TypoFix is a macOS background app that corrects spelling, grammar, punctuation, and capitalization in the text you’re editing. It uses Apple’s on-device language model and is designed to preserve your word choice, tone, and formatting.

## Requirements

- A Mac running macOS 26 or later with the Apple Intelligence on-device model available. [Apple’s model availability guide](https://developer.apple.com/documentation/foundationmodels/detecting-available-apple-foundation-models)
- Apple’s Swift toolchain with the macOS 26 SDK or later to build from source.
- Accessibility permission in **System Settings → Privacy & Security → Accessibility** to use the shortcut.

## Build and run

From the repository root, build and open a local copy of the app.

```sh
app="$PWD/data/build/TypoFix.app"
mkdir -p "$app/Contents/MacOS"
cp Source/Info.plist "$app/Contents/Info.plist"
swiftc -O -swift-version 5 Source/main.swift -o "$app/Contents/MacOS/TypoFix"
codesign --force --sign - "$app"
open "$app"
```

Select the text you want to correct and press **⌘⇧Space**. With no selection, TypoFix tries to correct the entire focused field. The first time you use the shortcut, macOS may prompt you to grant Accessibility permission. Enable it and press the shortcut again.

If **⌘⇧Space** opens the screenshot menu, check **System Settings → Keyboard → Keyboard Shortcuts → Screenshots**. If a screenshot action uses the same keys, double-click its key combination to change it or clear its checkbox to disable it. [Apple’s guide to keyboard shortcuts](https://support.apple.com/guide/mac-help/mchlp2262/mac)

A compiled release of TypoFix is planned with an option to change the shortcut in the app.

TypoFix uses the clipboard in the ChatGPT desktop app and as a fallback in other apps. It restores your clipboard contents when the operation finishes.

To proofread a string in Terminal, run the built executable with the text as an argument. It prints the correction to standard output.

```sh
./data/build/TypoFix.app/Contents/MacOS/TypoFix 'teh parts shiped yesterday'
```

The deployment files in `Source/ops/` reference a local login agent and signing setup. The shared deployment script expects `ops/` at the repository root. Use the build commands above with the current layout.
