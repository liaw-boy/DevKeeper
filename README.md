<div align="center">

<img src="docs/images/icon.png" alt="DevKeeper 圖示" width="112">

# DevKeeper

**開發者套件管理與安全弱點稽核**

一個畫面管理 npm、pip、Homebrew、本機資料庫與 AI CLI 工具，並找出已知的安全弱點。

**[下載 DevKeeper.dmg](https://github.com/liaw-boy/DevKeeper/releases/latest/download/DevKeeper.dmg)** · [English](README.en.md)

[![CI](https://github.com/liaw-boy/DevKeeper/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/liaw-boy/DevKeeper/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/liaw-boy/DevKeeper)](https://github.com/liaw-boy/DevKeeper/releases/latest)
![Platform](https://img.shields.io/badge/platform-macOS%2014%2B%20%7C%20Linux-lightgrey)

[安裝](#安裝) · [快速上手](#快速上手) · [功能](#功能) · [命令列版與網頁介面](#命令列版與網頁介面) · [Python 稽核與修復](#python-環境稽核與修復) · [更新與回到舊版](#更新與回到舊版) · [隱私與網路](#隱私與網路) · [已知限制](#已知限制)

<img src="docs/images/overview.png" alt="DevKeeper 的「總覽」頁：上方是安全弱點提醒與各類套件的數量，下方是待更新清單，每列有目前版本、新版本與更新按鈕" width="820">

（畫面中的套件與弱點都是虛構的範例。）

</div>

---

## 安裝

| 平台 | 內容 | 方式 |
|---|---|---|
| macOS 14+（Apple 晶片） | 圖形應用程式 | Homebrew 或下載 dmg |
| Linux x86_64 | 圖形檢視程式（唯讀） | 下載 AppImage |
| macOS / Linux | 命令列版 `devkeeper-cli` 與網頁介面 | 預編譯檔、Homebrew 或原始碼 |

### macOS 應用程式

```bash
brew tap liaw-boy/devkeeper https://github.com/liaw-boy/DevKeeper
brew install --cask devkeeper
```

也可以到 [Releases](https://github.com/liaw-boy/DevKeeper/releases/latest) 下載 `DevKeeper.dmg`，拖曳到「應用程式」。

> **第一次開啟會被 macOS 擋下。** 應用程式為 ad-hoc 簽署、未經 Apple 公證。macOS 15 以上先開啟一次，再到「系統設定 > 隱私權與安全性」按「仍要打開」；macOS 14 在 App 上按右鍵 >「打開」。

自行打包：

```bash
./bundle.sh        # 產生 DevKeeper.app 與 DevKeeper.dmg
```

### Linux 圖形檢視程式

```bash
curl -LO https://github.com/liaw-boy/DevKeeper/releases/latest/download/DevKeeper-x86_64.AppImage
curl -LO https://github.com/liaw-boy/DevKeeper/releases/latest/download/DevKeeper-x86_64.AppImage.sha256
sha256sum -c DevKeeper-x86_64.AppImage.sha256
chmod +x DevKeeper-x86_64.AppImage
./DevKeeper-x86_64.AppImage
```

可以查看總覽、Python、npm、pip 與安全稽核，不會更新或移除任何東西；要修復請用命令列版。說明見 [`linux-gui/README.md`](linux-gui/README.md)。

### 命令列版（Linux 與 macOS）

<details open>
<summary><b>下載預編譯檔</b>（Linux x86_64，不需要 Swift）</summary>

```bash
curl -LO https://github.com/liaw-boy/DevKeeper/releases/latest/download/devkeeper-cli-linux-x86_64.tar.gz
curl -LO https://github.com/liaw-boy/DevKeeper/releases/latest/download/devkeeper-cli-linux-x86_64.tar.gz.sha256
sha256sum -c devkeeper-cli-linux-x86_64.tar.gz.sha256
tar xzf devkeeper-cli-linux-x86_64.tar.gz
sudo install devkeeper-cli /usr/local/bin/
```

</details>

<details>
<summary><b>Homebrew</b>（Linuxbrew，x86_64）</summary>

```bash
brew tap liaw-boy/devkeeper https://github.com/liaw-boy/DevKeeper
brew install devkeeper-cli
```

</details>

<details>
<summary><b>從原始碼編譯</b>（需要 Swift 5.10 以上；ARM 與 macOS 用這個）</summary>

```bash
git clone https://github.com/liaw-boy/DevKeeper && cd DevKeeper
swift build -c release --product devkeeper-cli
.build/release/devkeeper-cli version
```

</details>

---

## 快速上手

### macOS 應用程式

1. **看總覽**：打開後就在「總覽」，會顯示各類套件的待更新數量與上次檢查時間。有已知安全弱點時，上方會出現提醒。
2. **更新套件**：在套件旁按「更新」，或用「更新 npm 與 Homebrew」一次更新（Python 套件逐一更新，避免互相影響）。「重新檢查」會重新向官方來源查詢版本。
3. **安裝套件**：按「安裝套件」，選擇來源、輸入名稱，再按「安裝」；輸出會即時顯示在「執行日誌」。
4. **乾淨移除**：在套件旁按移除圖示，確認後會連同殘留設定一起清掉。
5. **處理安全弱點**：到「安全弱點」按「全面稽核」。每張卡片是一個受影響的套件，列出目前版本、建議的安全版本與 CVE；按「修復」修單一套件，或按「修復全部」。
   - 更新不了時，畫面會提出「搬到獨立環境」或「移除套件」的替代方案，按「確認搬移」或「確認移除」才會執行。
   - 無法修復的風險可按「忽略此風險」；被忽略的項目可用「全部還原」重新列出。
   - 要稽核自己的專案，從右上角的選單按「稽核特定專案資料夾…」，或到「設定」指定「本機專案資料夾」。
6. **調整設定**：「設定」可選背景檢查頻率（15 分鐘、30 分鐘、1 小時、6 小時）、是否在選單列顯示、登入時自動啟動、主題，以及是否檢查 DevKeeper 本身的新版本（只通知，不會自動安裝）。

<img src="docs/images/security.png" alt="DevKeeper 的「安全弱點」頁：每張卡片列出套件、所在環境、弱點編號與說明、會執行的修復指令和修復按鈕" width="820">

### 命令列版

典型流程是「看狀況、找弱點、預覽修復、執行修復」：

```bash
# 1. 看有哪些東西可以更新
devkeeper-cli scan

# 2. 稽核安全弱點（有弱點時結束代碼為 1，可用在 CI）
devkeeper-cli audit

# 3. 預覽修復會執行哪些指令（不加 --yes 只會預覽，不會改動任何東西）
devkeeper-cli fix

# 4. 確認後執行
devkeeper-cli fix --yes
```

`audit` 的輸出類似下面這樣（套件名稱與編號為範例）：

```
1 個套件存在弱點，共 2 個 CVE

[高] example-lib  Python 3.12 (Homebrew)
    版本 1.2.0 → 安全版本 1.2.5
    CVE-2026-0001、CVE-2026-0002
```

| 結束代碼 | 意義 |
|---|---|
| `0` | 沒有待處理項目 |
| `1` | `audit` 發現弱點（即使同時有部分查詢失敗），或 `serve` 無法啟動 |
| `2` | `fix` 後仍有無法修復的項目，或沒加 `--yes` 而有待修復的項目 |
| `3` | 有部分查詢失敗、結果不完整：`audit` 沒有發現弱點，或 `fix` 沒有找到可修復的弱點時 |
| `64` | 指令或參數錯誤 |

> **`fix --yes` 會真的更新、搬移或移除套件。** Python 套件會升到「最低的安全版本」（`==`），不會一路升到最新版；例外是 pip 找不到可安裝的安全版本時（例如它不支援目前的 Python），會改用 `pip install --upgrade` 裝這個 Python 可用的最新版。更新前後各跑一次 `pip check`（uv 環境用 `uv pip check`），如果更新讓其他套件的版本限制不成立，會自動還原為原本的版本，並列出是哪個套件的限制。每次修復的前後版本都記錄在 `~/Library/Application Support/DevKeeper/fix-history.jsonl`（Linux 為 `~/.local/share/DevKeeper/`）。

需要自動化時加上 `--json`；稽核專案目錄用 `--projects 路徑`（也可用環境變數 `DEVKEEPER_PROJECTS`）。不加 `--yes` 時只會列出計畫就結束（結束代碼 2；`--dry-run` 同樣只預覽，結束代碼 0），加上 `--yes` 才會執行更新、搬移或移除。

### 常見問題

| 狀況 | 處理 |
|---|---|
| macOS 說「無法打開 DevKeeper」 | 應用程式未公證，處理方式見[安裝](#安裝)。 |
| `serve` 說連接埠被占用 | 換一個埠：`devkeeper-cli serve --port 9000`；`--port 0` 會自動挑一個空的。 |
| 網頁顯示「驗證失敗」 | 金鑰每次啟動都會變，請用最新印出的網址重新開啟。 |
| `audit` 沒找到任何 Python | 確認 `python3` 在 PATH 中，且有安裝 pip。 |
| 修不了的 Python 套件 | 受 PEP 668 保護的 Python 只讀取；改用 uv 或虛擬環境，或使用「搬到獨立環境」。 |

---

## 功能

| 類別 | 說明 |
|---|---|
| **AI 工具** | 查看 Claude Code、Codex、OpenCode 等命令列工具的版本，並安裝或更新。 |
| **npm 全域工具** | 追蹤本機全域安裝的 Node.js CLI 工具，自動比對 npm Registry 的最新版本。 |
| **Python 套件（pip、uv）** | 列出 Python 環境中的 pip 套件與 `uv tool` 工具，向 PyPI 查詢最新版本。 |
| **Homebrew** | 支援 Formulae（命令列工具）與 Casks（圖形應用程式）的過期檢查與相依管理。 |
| **資料庫與背景服務** | 啟動、停止、重啟與監控 PostgreSQL、MySQL、Redis、MongoDB、MariaDB。 |
| **安全稽核** | 掃描所有 Python 環境、`uv tool` 與 npm 的已知弱點，並提供修復。 |
| **自動重新整理** | 監看 Homebrew、npm 等安裝目錄的變動，在終端機安裝、移除套件後自動更新清單。 |
| **安裝與乾淨移除** | 原生安裝視窗，輸出即時串流到日誌面板；移除時一併清理殘留。 |

### 乾淨移除

| 對象 | 做法 |
|---|---|
| Cask 應用程式 | 使用 `--zap`，清除 `~/Library/Application Support/`、`Caches/`、`Preferences/` 內的關聯檔案。 |
| Formulae 工具 | 自動執行 `brew autoremove`，清掉不再需要的相依項目。 |
| 資料庫 | 先停止服務再移除程式，**保留資料目錄**。 |
| npm / Python | 從全域路徑與符號連結中移除。 |

---

## 命令列版與網頁介面

`devkeeper-cli` 在 macOS 與 Linux 都能用，並內建一個本機網頁，適合沒有桌面環境的伺服器。

| 指令 | 作用 |
|---|---|
| `scan` | 待更新套件總覽（Python、npm、pip、系統套件） |
| `python list` | 列出偵測到的 Python 與支援狀態 |
| `audit` | 安全弱點稽核，發現弱點時結束代碼為 1 |
| `fix` | 修復弱點；不加 `--yes` 只預覽，加上 `--yes` 才執行 |
| `serve` | 啟動本機網頁介面 |
| `version` | 顯示版本 |

常用選項：`--json` 以 JSON 輸出（`audit` 再加 `--report` 會附上查詢失敗數）、`--all` 連內建例外也顯示、`--projects 路徑` 一併稽核專案的 `package.json` 與 `requirements.txt`、`--port 埠號` 指定 `serve` 的連接埠（預設 8765）。

### 網頁介面

```bash
devkeeper-cli serve
```

指令會印出一組含一次性金鑰的網址，例如 `http://127.0.0.1:8765/?token=…`，用瀏覽器開啟即可查看概覽、Python 環境與安全稽核。「重新整理」會重新掃描，結果會快取 10 秒。

- 只監聽 `127.0.0.1`，**唯讀**，不會修改系統；需要修復請用 `devkeeper-cli fix`。
- 金鑰每次啟動重新產生；沒有金鑰、金鑰錯誤或 Host 不是本機的請求一律拒絕。
- 頁面會顯示本機的套件版本、CVE 與路徑，請不要把連接埠轉發到不信任的網路。
- 在遠端伺服器上使用時，用 SSH 轉發再從本機瀏覽器開啟：

  ```bash
  ssh -L 8765:127.0.0.1:8765 user@server
  ```

> Linux 的系統套件目前只支援 apt（Debian、Ubuntu 系）；其他發行版只會顯示 npm 與 Python。

---

## Python 環境稽核與修復

- **全環境稽核**：掃描每個 Python（系統、Homebrew、pyenv、uv）與每個 `uv tool` 獨立環境。同一套件跨環境合併成一張卡，可依序一鍵修復，並有獨立的進度條。
- **修不了時的替代做法**：先嘗試直接更新；更新不了（例如修復版本要求較新的 Python）時，自動規劃「把命令列工具搬到 uv 獨立環境」或「移除沒人使用的套件」，整批只需確認一次。新環境全部成功才會移除舊的，失敗不會動到舊環境。需要 [uv](https://docs.astral.sh/uv/)。
- **例外與忽略**：無法修復的已知風險可以標記忽略，僅針對當時的版本，更新後會重新檢查。
- **受保護的 Python**：帶有 PEP 668 `EXTERNALLY-MANAGED` 標記的直譯器只讀取與掃描，不會用 pip 直接修改。
- **基礎工具**：`pip`、`setuptools`、`wheel` 屬於環境本身，不會被移除計畫處理。

<details>
<summary><b>關於 macOS 內建 Python（Xcode / 命令列工具）</b></summary>

macOS 本身不附 Python 3。`/usr/bin/python3` 只是轉接頭，真正的 Python（例如 3.9.6，實際版本依你的 Xcode 或命令列工具而定）由 Apple 編譯後放在 **Xcode 命令列工具**或 `Xcode.app` 的 `Python3.framework` 裡，依 `xcode-select -p` 轉接過去，推測主要供 LLDB 等 Apple 開發工具使用。版本由 Apple 決定，使用者無法單獨更新；例如 Python 3.9 已於 2025-10-31 終止支援。

它附帶的 `pip`、`setuptools`、`wheel` 版本較舊，而這些套件的修復版本都要求 Python 3.10 以上，所以無法在該 Python 內修復。

DevKeeper 的處理方式：

- 沒有安裝命令列工具時，不會執行 `/usr/bin/python3`，避免跳出系統的「安裝開發者工具」視窗。
- 找不到其他仍受支援的 Python 時，才可能用到它（最後的備援）；它是 Apple 的檔案，無法移除或更新。
- 套件實際位置在 Xcode 或命令列工具資料夾內的（Apple 隨附，只有 Apple 能更新）**不納入稽核**；你自己安裝進該 Python 的套件（例如在 `~/Library/Python/3.9`）仍會照常稽核。
- `pip`、`setuptools`、`wheel` 的漏洞預設列為**內建例外**並隱藏。安全稽核頁會顯示已忽略的數量，可以「全部還原」重新顯示；其他安裝在該 Python 裡的套件照常稽核與修復。

**建議做法**：不要把套件裝進它，改用 uv 或 Homebrew 的 Python，每個專案與工具各用自己的虛擬環境。已經裝進去的套件，可用安全稽核頁的「搬到獨立環境」或「移除套件」清理。

</details>

---

## 更新與回到舊版

DevKeeper 會查詢自己有沒有新版本，但只通知，不會自動下載或安裝。每一版改了什麼寫在 [Releases](https://github.com/liaw-boy/DevKeeper/releases)。

| 安裝方式 | 更新 |
|---|---|
| dmg | 下載新的 `DevKeeper.dmg`，拖進「應用程式」並選「取代」 |
| Homebrew | `brew update && brew upgrade --cask devkeeper`（命令列版用 `brew upgrade devkeeper-cli`） |
| AppImage、預編譯檔 | 重新下載並照[安裝](#安裝)的步驟驗證 |

想回到舊版，到 [Releases](https://github.com/liaw-boy/DevKeeper/releases) 選該版本，下載它的檔案蓋過現在的版本。macOS 第一次開啟時要再允許一次。Homebrew 只提供最新版，要用舊版請先 `brew uninstall --cask devkeeper`，再從 Releases 安裝。

想還原的是套件而不是 DevKeeper 時，`fix-history.jsonl` 有每次 Python 修復前後的版本，見[命令列版](#命令列版)的說明。

---

## 隱私與網路

DevKeeper 沒有自己的伺服器，也不蒐集使用資料。它會連到這些地方：

| 對象 | 用途 |
|---|---|
| `registry.npmjs.org`、`pypi.org` | 查詢套件的最新版本 |
| `api.osv.dev`（Google OSV） | 比對已知弱點，會送出已安裝的 npm 與 Python 套件名稱與版本（指定了專案時也包含專案的相依套件）。在 App 的「設定」關閉「用 Google OSV 比對已知弱點」後，掃描時不會自動比對；手動按「全面稽核」、修復後的重新稽核，或還原已忽略項目時仍會連線 |
| `api.github.com` | 查詢 GitHub 上的版本，包括 DevKeeper 本身的新版本 |

安裝、更新與移除是執行你電腦上的 `brew`、`npm`、`pip`、`uv`，它們會連到各自的來源。「AI 工具」裡有些項目的官方安裝方式是下載並執行遠端腳本，執行前會先請你確認。

---

## 已知限制

- macOS 版沒有經過 Apple 公證，只提供 Apple 晶片版本；Intel Mac 需要自行編譯。
- Linux 圖形檢視程式只在 CI 的無畫面環境測過，還沒有在真正的 Linux 桌面上驗證。
- Linux 系統套件只支援 apt；Linux 預編譯檔只有 x86_64，需要 glibc 2.35 以上（Ubuntu 22.04 起）。
- 介面只有繁體中文。

---

## 開發

```bash
swift build                          # 編譯（Linux 上只有共用核心與 CLI）
swift test                           # 執行測試
swift run DevKeeper                  # 執行 macOS 應用程式
swift run devkeeper-cli serve        # 執行網頁介面
```

專案分成三個 target：`DevKeeperCore`（只依賴 Foundation 的共用邏輯）、`devkeeper-cli`（命令列版）、`DevKeeper`（SwiftUI 應用程式，只在 macOS 編譯）。CI 在 macOS 與 Linux（Swift 5.10、6.0）上執行編譯、測試與 CLI 煙霧測試。

## 授權

目前沒有附上授權條款，作者尚未選定。
