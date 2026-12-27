<div align="center">

<img src="docs/icon.svg" width="80" height="80" alt="">

# nhutruong-struct/tap

**Small, open-source Mac apps, installed with one command**

[Website](https://nhutruong-struct.github.io/homebrew-tap/) ·
[Report a problem](https://github.com/nhutruong-struct/homebrew-tap/issues)

</div>

## Apps

| App | What it does | Needs | Install |
|---|---|---|---|
| [**SnapLite**](https://nhutruong-struct.github.io/snap-lite/) | Capture, mark up and record your screen | macOS 15 or later, Apple silicon | `brew install --cask nhutruong-struct/tap/snaplite` |

## Install

You need [Homebrew](https://brew.sh). Copy the command of an app from the table, for example:

```sh
brew install --cask nhutruong-struct/tap/snaplite
```

With the full name, Homebrew trusts only the app that you install, not everything in this tap.

## Update and remove

```sh
brew upgrade --cask --greedy nhutruong-struct/tap/snaplite    # update
brew uninstall --cask snaplite                                # remove, and keep the settings
brew uninstall --cask --zap snaplite                          # remove with the settings
```

SnapLite can also update itself: **Settings > About > Check for updates**.

## Is it safe?

- Every app is signed with a Developer ID and notarized by Apple.
- Homebrew downloads it from the releases of the app on GitHub and compares its SHA-256 with the one in this repository.
- The source of every app is public.

## Problems

If installing fails, [open an issue here](https://github.com/nhutruong-struct/homebrew-tap/issues) with the output of the command. If the app itself does something wrong, open one in the repository of the app: [SnapLite](https://github.com/nhutruong-struct/snap-lite/issues).

<details>
<summary><b>For maintainers</b></summary>

**A new version of an app:** change `version` and `sha256` in its file in `Casks/`. The SHA-256 is that of the `.dmg` in the release:

```sh
shasum -a 256 SnapLite-2.0.0-macos-arm64.dmg
```

**A new app:** add `Casks/<name>.rb`, a row in the table above, and an entry in `docs/index.html`, where a comment marks the place.

**Before a push:** `brew style Casks/*.rb`

</details>
