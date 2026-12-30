<div align="center">

<img src="docs/images/icon.png" alt="DevKeeper icon" width="112">

# DevKeeper

**Manage developer packages and find known vulnerabilities**

npm, pip, Homebrew, local databases and AI command-line tools in one window.

**[Download DevKeeper.dmg](https://github.com/liaw-boy/DevKeeper/releases/latest/download/DevKeeper.dmg)** · [繁體中文](README.md)

[![CI](https://github.com/liaw-boy/DevKeeper/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/liaw-boy/DevKeeper/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/liaw-boy/DevKeeper)](https://github.com/liaw-boy/DevKeeper/releases/latest)
![Platform](https://img.shields.io/badge/platform-macOS%2014%2B%20%7C%20Linux-lightgrey)

[Install](#install) · [Quick start](#quick-start) · [Features](#features) · [Command line and web page](#command-line-and-web-page) · [Updates and going back](#updates-and-going-back) · [Privacy](#privacy-and-network) · [Known limits](#known-limits)

<img src="docs/images/overview.png" alt="The Overview page in DevKeeper: a vulnerability notice and package counts at the top, then a list of available updates with the current version, the new version and an update button" width="820">

(The packages and vulnerabilities in the pictures are made up. The interface is in Traditional Chinese.)

</div>

---

## Install

| Platform | What you get | How |
|---|---|---|
| macOS 14+ (Apple silicon) | Desktop app | Homebrew or dmg |
| Linux x86_64 | Read-only desktop viewer | AppImage |
| macOS / Linux | `devkeeper-cli` and a local web page | Prebuilt file, Homebrew or source |

### macOS app

```bash
brew tap liaw-boy/devkeeper https://github.com/liaw-boy/DevKeeper
brew install --cask devkeeper
```

Or download `DevKeeper.dmg` from [Releases](https://github.com/liaw-boy/DevKeeper/releases/latest) and drag the app into Applications.

> **macOS blocks the first launch.** The app is ad-hoc signed and not notarized by Apple. On macOS 15 or later, open it once, then go to System Settings > Privacy & Security and press Open Anyway. On macOS 14, right-click the app and choose Open.

### Linux viewer

```bash
curl -LO https://github.com/liaw-boy/DevKeeper/releases/latest/download/DevKeeper-x86_64.AppImage
curl -LO https://github.com/liaw-boy/DevKeeper/releases/latest/download/DevKeeper-x86_64.AppImage.sha256
sha256sum -c DevKeeper-x86_64.AppImage.sha256
chmod +x DevKeeper-x86_64.AppImage
./DevKeeper-x86_64.AppImage
```

It shows the overview, Python, npm, pip and the security audit, and never changes anything. Use the command line to apply fixes.

### Command line

Prebuilt, Linux x86_64:

```bash
curl -LO https://github.com/liaw-boy/DevKeeper/releases/latest/download/devkeeper-cli-linux-x86_64.tar.gz
curl -LO https://github.com/liaw-boy/DevKeeper/releases/latest/download/devkeeper-cli-linux-x86_64.tar.gz.sha256
sha256sum -c devkeeper-cli-linux-x86_64.tar.gz.sha256
tar xzf devkeeper-cli-linux-x86_64.tar.gz
sudo install devkeeper-cli /usr/local/bin/
```

On Linux x86_64 with Homebrew: tap as above, then `brew install devkeeper-cli`.

From source (Swift 5.10 or later; use this on ARM and on macOS):

```bash
git clone https://github.com/liaw-boy/DevKeeper && cd DevKeeper
swift build -c release --product devkeeper-cli
.build/release/devkeeper-cli version
```

---

## Quick start

### macOS app

1. The Overview page shows how many packages can be updated, and a notice when a known vulnerability is found.
2. Press the update button beside a package, or update npm and Homebrew together. Python packages are updated one at a time so they do not affect each other.
3. To install something, choose a source and enter its name. Output appears live in the log.
4. On the vulnerabilities page, run a full audit. Each card shows one affected package, the safe version and its CVEs. Fix one, or fix all.
5. When a package cannot be updated in place, DevKeeper offers to move the tool to its own environment or to remove the package. Nothing happens until you confirm.

<img src="docs/images/security.png" alt="The vulnerabilities page: each card lists the package, its environment, vulnerability ids, the command that will run and a fix button" width="820">

### Command line

```bash
devkeeper-cli scan         # what can be updated
devkeeper-cli audit        # known vulnerabilities; exit code 1 if any are found
devkeeper-cli fix          # preview only, changes nothing
devkeeper-cli fix --yes    # apply the fixes
```

> **`fix --yes` really updates, moves or removes packages.** Python packages go to the lowest safe version. DevKeeper runs `pip check` before and after, and restores the old version if the update breaks another package's requirements. If pip cannot find an installable safe version, it installs the newest one your Python supports. Each fix is recorded in `~/Library/Application Support/DevKeeper/fix-history.jsonl` (Linux: `~/.local/share/DevKeeper/`).

| Exit code | Meaning |
|---|---|
| `0` | Nothing left to do |
| `1` | `audit` found vulnerabilities, or `serve` could not start |
| `2` | `fix` left something unfixed, or was run without `--yes` while fixes were waiting |
| `3` | Some lookups failed, so the result is incomplete |
| `64` | Wrong command or option |

---

## Features

- **AI tools**: versions of Claude Code, Codex, OpenCode and others, with install and update.
- **npm, Python and Homebrew**: compares what is installed with the npm registry, PyPI and Homebrew. Python covers pip packages and `uv tool` tools.
- **Databases**: start, stop, restart and watch PostgreSQL, MySQL, Redis, MongoDB and MariaDB.
- **Security audit**: checks every Python environment, `uv tool` and global npm packages, and can fix what it finds.
- **Clean removal**: Homebrew casks are removed with `--zap`, formulae are followed by `brew autoremove`, and databases are stopped first with their data folder kept.
- **Automatic refresh**: watches the Homebrew and npm install folders, so changes made in a terminal show up.

Python installations marked `EXTERNALLY-MANAGED` (PEP 668) are only read. Packages that ship with Apple's Python in Xcode or the command line tools are left out of the audit, because only Apple can update them.

---

## Command line and web page

`devkeeper-cli serve` starts a local page and prints an address with a one-time key.

- It listens on `127.0.0.1` only and is **read-only**.
- The key changes on every start. Requests without it, or with a Host that is not local, are refused.
- The page shows package versions, CVEs and paths, so do not forward the port to a network you do not trust. For a remote server use `ssh -L 8765:127.0.0.1:8765 user@server`.

Useful options: `--json`, `--all` (include built-in exceptions), `--projects PATH` (also check a project's `package.json` and `requirements.txt`), `--port NUMBER` (default 8765).

---

## Updates and going back

DevKeeper tells you when a new version of itself exists. It never downloads or installs it for you. Changes are listed on the [Releases](https://github.com/liaw-boy/DevKeeper/releases) page.

| Installed with | Update |
|---|---|
| dmg | Download the new `DevKeeper.dmg`, drag it into Applications and choose Replace |
| Homebrew | `brew update && brew upgrade --cask devkeeper` (command line: `brew upgrade devkeeper-cli`) |
| AppImage or prebuilt file | Download it again and check it as shown under [Install](#install) |

To go back, open [Releases](https://github.com/liaw-boy/DevKeeper/releases), pick the version and put its file in place of the current one. macOS asks you to allow the first launch again. Homebrew only offers the latest version, so run `brew uninstall --cask devkeeper` first and install the older one from Releases.

---

## Privacy and network

DevKeeper has no server of its own and collects no usage data. It connects to:

| Address | Why |
|---|---|
| `registry.npmjs.org`, `pypi.org` | Latest package versions |
| `api.osv.dev` (Google OSV) | Known vulnerabilities. Sends the names and versions of installed npm and Python packages, and of a project's dependencies if you chose one. You can turn off the automatic check in Settings; a manual audit, the check after a fix, and restoring ignored items still connect |
| `api.github.com` | Versions on GitHub, including DevKeeper's own |

Installing, updating and removing run `brew`, `npm`, `pip` or `uv` on your computer, which connect to their own sources. Some AI tools are officially installed by running a remote script; DevKeeper asks before doing that.

---

## Known limits

- The macOS app is not notarized and is published for Apple silicon only. On an Intel Mac, build it yourself.
- The Linux viewer has only been tested without a display in CI, not on a real Linux desktop.
- System packages on Linux are supported through apt only. The prebuilt Linux files are x86_64 and need glibc 2.35 or later (Ubuntu 22.04 onwards).
- The interface is in Traditional Chinese only.

---

## Build and test

```bash
swift build                          # on Linux: shared core and CLI only
swift test
swift run DevKeeper                  # macOS app
swift run devkeeper-cli serve        # web page
./bundle.sh                          # make DevKeeper.app and DevKeeper.dmg
```

CI builds and tests on macOS and on Linux (Swift 5.10 and 6.0).

## Licence

No licence has been chosen yet.
