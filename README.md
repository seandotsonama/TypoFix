# TypoFix

TypoFix is a macOS menu bar app that corrects spelling, grammar, punctuation, and capitalization in the text you’re editing. It uses Apple’s on-device language model and is designed to preserve your word choice, tone, and formatting.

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

Select the text you want to correct and press **⌘⇧Space**. With no selection, TypoFix tries to correct the entire focused field. The first time TypoFix runs, it opens a window asking which shortcut to use, and macOS asks you to grant Accessibility permission. Press Esc in the window to keep **⌘⇧Space**. Turn TypoFix on in the Accessibility list, then use the shortcut.

If an older copy of TypoFix is still listed under Accessibility, TypoFix removes that entry when it starts without permission, so the list shows only the current copy.

TypoFix corrects each line on its own and puts the text back with the same line breaks, blank lines and indentation.

## Menu bar

TypoFix shows a white circle with a **T** in the menu bar. It turns red while a fix is running and shows a red **!** for two seconds when a fix fails. Click it for these options.

- **Fix Typos** runs the fix on the app in front, the same as the shortcut.
- **Enabled** turns the shortcut on and off. The icon is dimmed while TypoFix is off.
- **Change Shortcut…** opens a window that records the next key combination you press and uses it as the trigger. The combination must include ⌘, ⌃ or ⌥. Esc cancels.
- **Undo Last Fix** puts the original text back. Use it in the app where the fix was made, before you edit the text further.
- **Start at Login** opens TypoFix when you log in.
- **Quit TypoFix** stops it.

The shortcut and the on/off choice are kept when TypoFix restarts.

If **⌘⇧Space** opens the screenshot menu, check **System Settings → Keyboard → Keyboard Shortcuts → Screenshots**. If a screenshot action uses the same keys, double-click its key combination to change it or clear its checkbox to disable it. You can also pick a different shortcut for TypoFix from its menu. [Apple’s guide to keyboard shortcuts](https://support.apple.com/guide/mac-help/mchlp2262/mac)

A compiled release of TypoFix is planned.

TypoFix uses the clipboard in the ChatGPT desktop app and as a fallback in other apps. It restores your clipboard contents when the operation finishes.

To proofread a string in Terminal, run the built executable with the text as an argument. It prints the correction to standard output.

```sh
./data/build/TypoFix.app/Contents/MacOS/TypoFix 'teh parts shiped yesterday'
```

The files in `ops/` deploy TypoFix on the author’s Mac with a local signing certificate and a login agent. You don’t need them to build or package the app.

## Package as a DMG

To install TypoFix on another Mac, build it for macOS 26 and package it as a disk image. The result is `data/TypoFix.dmg`. It runs on Apple silicon Macs.

```sh
app="$PWD/data/dmg/TypoFix.app"
rm -rf data/dmg
mkdir -p "$app/Contents/MacOS"
cp Source/Info.plist "$app/Contents/Info.plist"
swiftc -O -swift-version 5 -target arm64-apple-macos26.0 Source/main.swift -o "$app/Contents/MacOS/TypoFix"
codesign --force --sign - "$app"
ln -s /Applications data/dmg/Applications
hdiutil create -volname TypoFix -srcfolder data/dmg -ov -format UDZO data/TypoFix.dmg
```

On macOS 27, `hdiutil` prints a deprecation warning and still creates the image.

### Install from the DMG

On the other Mac:

1. Open `TypoFix.dmg` and drag TypoFix to Applications.
2. Open TypoFix from Applications. macOS blocks it because the app is not notarized by Apple. Go to **System Settings → Privacy & Security**, find the message about TypoFix, and click **Open Anyway**.
3. Pick a shortcut in the window that opens, or press Esc to keep **⌘⇧Space**. Grant Accessibility permission when macOS asks.
4. To start TypoFix at login, click its menu bar icon and choose **Start at Login**.

TypoFix has no Dock icon. To quit it, click its menu bar icon and choose **Quit TypoFix**.
