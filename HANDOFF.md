# TypoFix handoff

Updated: 2026-12-16 00:22 EST

## Goal

Ship TypoFix 1.4 with two additions:

1. An app icon (the bundle had none).
2. A running copy that restarts itself as the new version when an update is dragged over it in Applications, so users no longer have to quit first.

Both are in one open pull request: [seandotsonama/TypoFix#11](https://github.com/seandotsonama/TypoFix/pull/11), branch `claude/vibrant-gauss-ohpp09`, base `main`.

## Current Progress

- Everything is pushed and the working tree is clean. The branch head is the commit that last touched this file; the last code change is the merge `d359f7d`.
- Commits on the branch, oldest first:
  - `d7c7490` Relaunch watcher in `Source/main.swift` (bottom of the file, after the update-check timer) and a README note.
  - `9b623e0` Icon: `Source/AppIcon.icns`, `Source/AppIcon.svg`, `CFBundleIconFile` in `Source/Info.plist`, icon copy step in both README build blocks and in `ops/deploy.env`.
  - `68bfde3` Version 1.3 to 1.4 in `Source/Info.plist`; README release example moved to 1.5.
  - `19ce968` `.github/workflows/build.yml`: builds on `macos-26` for pull requests and pushes to `main`, lints `Info.plist`, runs `iconutil` on the icon, builds and ad hoc signs the app, uploads `TypoFix.dmg` as artifact `TypoFix-dmg`.
  - `d359f7d` Merge of `origin/main` (main's README restyle, commit `669b216`) with the README conflict resolved.
  - `9f57e73` and after: this `HANDOFF.md` only. A session hook required committing it, so it is part of pull request #11.
- Pull request #11 is open and mergeable. Its body has the test checklist; only the first item (the `.icns` parses back correctly) is ticked.
- Build job status at the time of writing: `in_progress` on `d359f7d`, run https://github.com/seandotsonama/TypoFix/actions/runs/49725712137. Result not yet known. Each later push starts a new run on the new head.
- This session is subscribed to pull request activity on #11, and a one-shot check-in is scheduled for 05:28 UTC on 2026-12-16 to read the build result. A new session does not inherit either.
- The owner picked icon option B ("Squiggle": black T over a red spell-check underline, light tile) from four concepts.
- The owner approved the relaunch approach (the running copy watches itself) over an in-app updater.

How the relaunch watcher works:

- Every 3 seconds it reads inode, modification date and size of its own executable.
- When that stamp differs from the one at launch and matches the previous check (the copy has settled), and no fix is in progress (`busy` is false), it starts `/bin/sh` with a loop that waits for the old process to exit, sleeps 0.5 s, then runs `/usr/bin/open -n` on the bundle path. Then it calls `exit(1)`.
- The exit code is 1 on purpose: under the owner's launchd agent (`ops/local.typofix.plist`, `KeepAlive` with `SuccessfulExit` false) launchd restarts the job and kills the helper with the job's process group.

## What Worked

- Drawing icon concepts as SVG and rendering a comparison sheet with the pre-installed Playwright Chromium (large view plus 128, 64, 32 and 16 px on light and dark).
- Building the `.icns` on Linux without `iconutil`: render the SVG to PNG at 16, 32, 64, 128, 256, 512 and 1024 px with Playwright (`omitBackground: true`), then write the container by hand in Python. Entries: `ic04` and `ic05` as `ARGB` (16 and 32 px, each channel as literal runs of up to 128 bytes), `ic07` 128, `ic08` 256, `ic09` 512, `ic10` 1024, `ic11` 32, `ic12` 64, `ic13` 256, `ic14` 512, all PNG. Parsing the file back confirmed every entry.
- Pushing a workflow file from this session: the push of `.github/workflows/build.yml` was accepted.
- Merging `origin/main` into the branch to clear the conflict. The build job started only after that.
- Pull request body in the repository's established format: Summary, Issue, Changes, Test Requirements (checkboxes plus notes on how each ticked item was checked), Risk Assessment.

## What Didn't Work

- Compiling in the cloud container: it is Linux with no Swift toolchain, and `main.swift` needs AppKit and FoundationModels. Nothing on the branch had been compiled when the pull request was opened.
- Building on the owner's Mac through Remote Control: `list_computer_folders` returned no usable folder. HAL9000 lists AutomationAMA, Automatika and CommandCenter, all with reason `not_available`, and no TypoFix folder.
- Expecting the build job to start right after the pull request opened: it did not, because the pull request had a merge conflict with `main` (GitHub does not run `pull_request` workflows on a conflicted pull request). The first guess, that Actions was turned off, was wrong.
- Reading Actions settings through `gh api repos/.../actions/permissions`: the session proxy refuses that path with HTTP 403. `actions/runs` and commit `check-runs` are readable.
- Verifying the 16 and 32 px `ARGB` entries with Pillow 13: it does not list `ic04` or `ic05`, so they were checked with a hand-written parser. macOS has not read the file yet; the workflow's `iconutil` step is the first real check.
- `gh pr` and other `gh` porcelain: refused in this environment. Use `gh api` REST calls.

## Next Steps

1. Read the build job result: `gh api repos/seandotsonama/TypoFix/commits/$(git rev-parse HEAD)/check-runs`. If it failed, read the log, fix the cause on the branch and push. Likely failure points, none confirmed: a compile error in the watcher block at the bottom of `Source/main.swift`, `iconutil` rejecting the hand-built `.icns`, or the `macos-26` runner label or its Xcode lacking the FoundationModels SDK.
2. If `iconutil` rejects the icon, rebuild it on a Mac from an iconset: render `Source/AppIcon.svg` to the standard `icon_16x16.png` through `icon_512x512@2x.png` set, then `iconutil -c icns`.
3. On the owner's Mac, from the branch: run `./ops/deploy.sh` and confirm exactly one TypoFix process remains under the launchd agent. The watcher is expected to cause one extra restart during a deploy.
4. On the owner's Mac: check the icon in Finder, on the disk image and in System Settings, Privacy & Security, Accessibility. How macOS 26 and 27 treat a classic `.icns` (re-masking or insetting the tile) is untested. If Finder shows the generic icon after a rebuild, `touch` the `.app`.
5. Drag test: with a copy running from Applications, drag a newer build over it and confirm it restarts as the new version within a few seconds, with one process. The DMG from the workflow artifact (or the README steps) is ad hoc signed, so Accessibility permission has to be granted again.
6. Tick the checklist items in the pull request body as they are confirmed, with a note on how each was checked.
7. Merging needs the owner's explicit ask. After merge, publish the release per the README: tag `v1.4`, file name `TypoFix.dmg`.
8. Open decisions for the owner: keep or drop the build workflow commit (`19ce968`, added without being asked), and whether `HANDOFF.md` should be removed from the branch before merge so it does not land on `main`.

## Key Files and References

- Repository: `seandotsonama/TypoFix` (public). Working directory in the cloud session: `/home/user/TypoFix`.
- Branch: `claude/vibrant-gauss-ohpp09`. Push only there. Pull request: https://github.com/seandotsonama/TypoFix/pull/11
- `Source/main.swift`: the whole app. Single-instance guard near line 42; relaunch watcher at the bottom, before `app.run()`.
- `Source/Info.plist`: bundle id `local.typofix`, version 1.4, `CFBundleIconFile` `AppIcon`, `LSUIElement` true (no Dock icon).
- `Source/AppIcon.svg`, `Source/AppIcon.icns`: icon drawing and the built icon.
- `README.md`: written in the owner's voice. Update note is inside the `> [!NOTE]` callout above "How it works". Build and DMG steps under "For the tinkerers". Release steps follow them.
- `ops/deploy.env`, `ops/deploy.sh`, `ops/local.typofix.plist`: the owner's local deploy. `deploy.sh` calls `$HOME/Claude/ops/deploy.sh`, which exists only on the owner's Mac. Signing identity there: "TypoFix Local Signing" (a local certificate in the owner's keychain).
- `.github/workflows/build.yml`: the build job.
- Commit message trailer and pull request footer used in this session: see the last commit on the branch (`git log -1 --format=%B 19ce968`).
- Credentials: none in the repository. GitHub access comes from the session's Claude GitHub App connection.
- Owner preferences that affect this work: no em dashes anywhere, direct tone, README prose in his own voice, a recommendation with every set of options.
