

<p align="center">
  <img src="banner.svg" alt="TypoFix: fix typos anywhere on your Mac with one shortcut" width="100%">
</p>

<p align="center">
  <a href="https://github.com/seandotsonama/TypoFix/releases/latest"><img src="https://img.shields.io/github/v/release/seandotsonama/TypoFix?label=version&color=2ea44f" alt="Latest version"></a>
  <img src="https://img.shields.io/badge/macOS-26%2B-000000?logo=apple&logoColor=white" alt="macOS 26 or later">
  <img src="https://img.shields.io/badge/Apple%20silicon-required-555555" alt="Apple silicon required">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/seandotsonama/TypoFix?color=blue" alt="MIT license"></a>
  <a href="https://github.com/sponsors/seandotsonama"><img src="https://img.shields.io/badge/Sponsor-%E2%9D%A4-ea4aaa?logo=githubsponsors&logoColor=white" alt="Sponsor"></a>
</p>

<p align="center">
  <a href="#-will-it-run-on-my-mac-read-this-first">Requirements</a> ·
  <a href="#-install-it-two-minutes-one-scary-dialog">Install</a> ·
  <a href="#-using-it">Use</a> ·
  <a href="#-updating-it-does-that-itself">Update</a> ·
  <a href="#-how-it-works-no-magic-some-plumbing">How it works</a> ·
  <a href="#-uninstall">Uninstall</a> ·
  <a href="#-for-the-tinkerers-build-it-yourself">Build</a>
</p>

You type the message. You hit send. Then you see "teh" sitting there in front of forty coworkers, and now you get to decide whether editing it makes you look careful or just draws a circle around it.

I got tired of making that decision. So I built a button.

**TypoFix is a tiny Mac menu bar app that fixes the spelling, grammar, punctuation and capitalization in whatever you are typing, wherever you are typing it.** Select the text, press a shortcut, keep moving. It runs on Apple Intelligence, on your Mac, so nothing you write goes anywhere.

<p align="center">
  <a href="https://github.com/seandotsonama/TypoFix/releases/latest/download/TypoFix.dmg"><img src="https://img.shields.io/badge/Download-TypoFix-2ea44f?style=for-the-badge&logo=apple&logoColor=white" alt="Download TypoFix"></a>
</p>

| ⚡ Fast | 🔒 Private | 🆓 Free |
| :---: | :---: | :---: |
| A sentence takes about a third of a second. | It runs on your Mac. Nothing you write goes anywhere. | No account. No subscription. No API key. |

<p align="center">
  <img src="demo.gif" alt="TypoFix fixing a post, an email and meeting notes">
</p>

<p align="center">
  <a href="TypoFix%20demo.mp4">▶ Download the 27-second demo video</a>
</p>

## ✅ Will it run on my Mac? (Read this first)

Three things have to be true. All three.

1. **An Apple silicon Mac.** M1 or newer. Intel Macs cannot run Apple Intelligence, so they cannot run this.
2. **macOS 26 or later.** TypoFix is built for macOS 26. I have only tested it on macOS 27.2. Anything older does not have the on-device language model TypoFix talks to.
3. **Apple Intelligence turned ON.** System Settings → Apple Intelligence & Siri. If it is off (or still downloading its model), TypoFix has nothing to think with. It will beep, flash a red **!** and leave your text alone.

No account. No subscription. No API (Application Programming Interface) key. If those three boxes are checked, you are done shopping.

## 📦 Install it (two minutes, one scary dialog)

1. **Download** [`TypoFix.dmg`](https://github.com/seandotsonama/TypoFix/releases/latest/download/TypoFix.dmg) (the green button at the top does the same thing).
2. **Open it** and drag TypoFix onto the Applications folder.
3. **Open TypoFix** from Applications. macOS will refuse. Go to System Settings → Privacy & Security, find the message about TypoFix, and click **Open Anyway**.

> [!NOTE]
> Disclosure: macOS refuses because the app is not notarized by Apple. Notarizing costs $99 a year and this is a free tool. You only have to click Open Anyway once. Updates install themselves after that.

## 👋 First run: it asks you two things

1. **Pick your shortcut.** A small window opens and waits. Press the key combination you want to trigger a fix (it has to include ⌘, ⌃ or ⌥). Press Esc to keep the default, **⇧⌘Space**.
2. **Give it permission.** macOS will tell you TypoFix "would like to control this Mac." That sounds worse than it is. TypoFix needs Accessibility permission to read the text you selected and put the corrected version back. Open System Settings → Privacy & Security → Accessibility and turn TypoFix on.

That is the whole setup. A white circle with a **T** is now sitting in your menu bar.

> [!TIP]
> If **⇧⌘Space** opens the screenshot menu, macOS already gave those keys to something else. Either pick a different shortcut for TypoFix, or free them up in System Settings → Keyboard → Keyboard Shortcuts → Screenshots. ([Apple's guide to keyboard shortcuts](https://support.apple.com/guide/mac-help/mchlp2262/mac))

> [!NOTE]
> If an older copy of TypoFix is still listed under Accessibility, the new one removes that stale entry when it starts without permission. You turn on one switch, not two.

## 🪄 Using it

Select the text. Press your shortcut. That's it.

Nothing selected? TypoFix fixes the entire field you are typing in.

The **T** turns red while it works and goes back to white when it is done. A sentence takes about a third of a second. A nine-line email took 2.1 seconds on my Mac.

Click the **T** for the rest:

- **Fix Typos** does the same thing as the shortcut, for the days you forget the shortcut.
- **Enabled** turns the shortcut on and off. The icon dims while it is off.
- **Change Shortcut…** records a new key combination.
- **Undo Last Fix** puts your original text back. Use it in the same app, before you type anything else.
- **Start at Login** opens TypoFix when you log in.
- **Log Text and Replies** saves the text you check and the replies on this Mac. It starts on. Turn it off before checking sensitive text.
- **View Log…** opens the correction log in TextEdit, even if logging is off.
- **Check for Updates…** asks GitHub whether a newer TypoFix exists and tells you either way. If there is one, it offers to install it.
- **Donate…** opens a small pop-up with a link to my GitHub Sponsors page. TypoFix is free either way.
- **Quit TypoFix** does what it says.

> [!NOTE]
> Disclosure: every 15 days TypoFix asks whether you want to chip in (a small pop-up under the **T** that does not interrupt your typing). Click **Don't Ask Again** and it never will (the Donate… menu item still works if you change your mind).
>
> Disclosure: TypoFix also checks GitHub for a newer version when it starts and every 6 hours after that (the next section covers what it does when it finds one).

## 🔄 Updating (it does that itself)

When a newer version exists, a pop-up under the **T** says **Update Available**.

Click **Update**. TypoFix downloads the new version, swaps itself out and restarts a few seconds later. No DMG. No dragging. No trip to System Settings. Your shortcut and your Accessibility permission stay put.

Click **Later** and it stays quiet until the next version. Impatient? **Check for Updates…** in the **T** menu asks right now.

> [!IMPORTANT]
> That trick needs version 1.5 or later. Coming from 1.4 or older, it is the old way one last time: choose **Quit TypoFix**, download the DMG, drag TypoFix into Applications, click Open Anyway and turn Accessibility back on. Do not skip the quitting part (Finder refuses to replace an app that is running).

> [!NOTE]
> If TypoFix cannot install an update itself, it says so and offers the browser download instead. It only accepts a copy signed with the same certificate as the one that is running, and it needs permission to write to the folder it lives in.

## 🔧 How it works (no magic, some plumbing)

1. **It grabs your text.** TypoFix normally uses macOS Accessibility. In Google Chrome and the ChatGPT desktop app it uses Copy and Paste. It restores your clipboard afterward unless you copied something else in the meantime.
2. **It hands each line to Apple's on-device language model** with exactly one job: fix the errors, change nothing else. Not your word choice. Not your tone. Not your formatting.
3. **It puts the corrected text back** where it found it, with your line breaks, blank lines and indentation intact.

All of that happens on your Mac. There is no server. I could not read your text if I wanted to, and I don't want to.

> [!NOTE]
> The one thing TypoFix does ask the internet is whether a newer version exists. That request goes to GitHub and carries none of your text. Click **Update** and it downloads the new version from GitHub too.

"But Sean, what if I select a sentence that tells the AI to do something?" Fair question. TypoFix tells the model to proofread and never to answer. Select "write a poem about cats" and you get "Write a poem about cats." back, with a capital letter and a period... not a poem. And if the model ever returns something wildly longer or shorter than what you wrote, TypoFix throws that answer away and keeps your line as it was.

## Pressed the shortcut and nothing changed?

Click the **T** and choose **View Log…**. Go to the bottom for the latest check. Each check has a short ID and a timestamp. TypoFix records what it sent to Apple Intelligence line by line, the raw reply, how long it took and any errors. An **unchanged** reply means the model sent the same text back. An empty reply, an extra line break or a large change in length means TypoFix kept your original line.

**Correction accepted** means the reply passed TypoFix's checks. The next step is getting it back into the editor. TypoFix reads the field again when it can and logs whether the correction appeared, the original remained or it couldn't verify the edit. If you move the selection or switch apps while the model is working, TypoFix skips the paste. If the check stopped before reaching Apple Intelligence, look for a missing permission, an empty selection or a check already in progress.

The log is plain text in `~/Library/Logs/TypoFix/Corrections.txt`. If nothing is selected, it can include the whole field. TypoFix creates the file with access limited to your account. Once it reaches 5 MiB, the next check starts a new file and keeps one previous copy as `Corrections.previous.txt`.

TypoFix removes entries older than 72 hours from both files at startup, every hour while running and when you open the log. Cleanup continues when **Log Text and Replies** is off. If TypoFix is closed, cleanup resumes at the next launch. Delete both files to clear the history immediately.

## 🚫 What it won't do

To be fair to every grammar tool that costs money:

- **It is a small model, not an editor.** It catches "teh," "their" for "there," the missing capital and the stray comma. It will sometimes miss a real word used wrong, and once in a while it changes a word you meant. That is what Undo Last Fix is for.
- **It works one line at a time.** That is how your blank lines survive. It also means a sentence hard-wrapped across two lines gets fixed as two fragments.
- **It is not built for Terminal windows.** Text fields, yes. Command lines, no.
- **It does not explain itself.** No red squiggles, no lecture about the Oxford comma. It fixes the text and gets out of the way.

## 🧹 Uninstall

1. Click the **T** and turn off **Start at Login** (if you turned it on).
2. Click the **T** and choose **Quit TypoFix**.
3. Drag TypoFix from Applications to the Trash.
4. In System Settings → Privacy & Security → Accessibility, select TypoFix and click **−**.

Optional: `defaults delete local.typofix` in Terminal erases the saved shortcut. Then it is as if we never met.

## 🔨 For the tinkerers: build it yourself

It is one Swift file (plus an icon, `Source/AppIcon.icns`, drawn in `Source/AppIcon.svg`). You need Apple's Swift toolchain with the macOS 26 SDK (Software Development Kit) or later.

From the repository root, build and open a local copy:

```sh
app="$PWD/data/build/TypoFix.app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
cp Source/Info.plist "$app/Contents/Info.plist"
cp Source/AppIcon.icns "$app/Contents/Resources/AppIcon.icns"
swiftc -O -swift-version 5 Source/main.swift -o "$app/Contents/MacOS/TypoFix"
codesign --force --sign - "$app"
open "$app"
```

To proofread a string in Terminal, run the executable with the text as an argument. It prints the correction and exits:

```sh
./data/build/TypoFix.app/Contents/MacOS/TypoFix 'teh parts shiped yesterday'
```

To package a disk image (DMG) for another Mac, build for macOS 26 and wrap it up. The result is `data/TypoFix.dmg`:

```sh
app="$PWD/data/dmg/TypoFix.app"
rm -rf data/dmg
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
cp Source/Info.plist "$app/Contents/Info.plist"
cp Source/AppIcon.icns "$app/Contents/Resources/AppIcon.icns"
swiftc -O -swift-version 5 -target arm64-apple-macos26.0 Source/main.swift -o "$app/Contents/MacOS/TypoFix"
codesign --force --sign - "$app"
ln -s /Applications data/dmg/Applications
hdiutil create -volname TypoFix -srcfolder data/dmg -ov -format UDZO data/TypoFix.dmg
```

On macOS 27, `hdiutil` prints a deprecation warning and still creates the image.

To publish that DMG as a release (this is what the update check looks for):

1. **Raise the version.** Change `CFBundleShortVersionString` in `Source/Info.plist` (1.7 becomes 1.8).
2. **Build the DMG** with the steps above, with one change. Sign it with the release certificate, not ad hoc:

```sh
codesign --force --sign "TypoFix Local Signing" "$app"
```

3. **Publish it** with the GitHub CLI (command-line interface):

```sh
gh release create v1.8 data/TypoFix.dmg --title "TypoFix 1.8" --notes "What changed."
```

The tag has to be `v` plus the version in `Info.plist`. TypoFix compares the two, and a copy only offers an update when the tag is higher than its own version.

> [!IMPORTANT]
> Every release has to be signed with the same certificate. A running copy only installs an update that is signed with its own certificate (anything else gets sent to the browser download). That certificate lives in my keychain, not in this repository. Build your own copy with the ad hoc steps above and **Update** will do the same to you.

> [!IMPORTANT]
> Keep the file name `TypoFix.dmg`. The download button at the top of this page points at the latest release's file by that name.

> [!NOTE]
> macOS ties the Accessibility permission to the app's signature. Sign every build with the same certificate and the permission survives an update. Sign ad hoc (the `-` above) and every new build has to be granted permission again.

The files in `ops/` deploy TypoFix on my own Mac with a local signing certificate and a login agent. You don't need them to build or package the app.

## 📣 One last thing

The message still goes out to forty people. It just doesn't take "teh" with it.
