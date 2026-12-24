# Dev_One-Click_Setting_Kit — One-Click Vibe-Coding Setup Kit

> A tool that automatically installs the developer tools you need to start coding with AI (“vibe coding”) on a Windows PC — with **one double-click of a single file**.
> When you double-click it, **an app-like window called “개발 환경 설치 도우미” (“Dev Environment Setup Helper”)** opens. If this is your first time, you only need to press **one big blue button**.
> **Even people who are new to computers and AI** can just follow along.

**New to computers?** There is a separate, very easy guide for first-time users (in Korean) → [처음_쓰는_분을_위한_설명서.html](./처음_쓰는_분을_위한_설명서.html) · **How to open it:** on GitHub the link shows only text (code), so press the **down-arrow button** next to **Raw** at the top right (hover text: “Download raw file”), then **double-click** the downloaded file. It opens in your web browser with pictures (no internet connection needed). If you downloaded the ZIP in [§4](#4-how-to-download), it is already in the unzipped folder.

**Other formats / languages:** [한국어 (README.md)](./README.md) · [Korean HTML (README.html)](./README.html) · [English HTML (README_EN.html)](./README_EN.html)

**License:** Apache License 2.0 · Copyright © 2026 SoDam AI Studio · **Commercial use allowed (with conditions)** → details in [§21](#21-legal--copyright--license--commercial-use)

**Document date:** 2026-12-25 · This guide is **based on the `dev-one-click-setting-kit.bat` (v1.9.1) included with it**. The latest Release right now is **v1.9.1**, and the installer window (dashboard) is included **from v1.9.0**. **Files of v1.8.1 or older have no installer window** (they only have the black-window menu) → [§4](#4-how-to-download). What changed is in [§11](#11-changelog-summary).

> **Note:** The kit's screens and menus are in Korean. This guide shows each Korean label with an English translation in parentheses so you can match what you see.

---

## Table of Contents

1. [What is this?](#1-what-is-this)
2. [Prerequisites](#2-prerequisites)
3. [Programs installed (tool list)](#3-programs-installed-tool-list)
4. [How to download](#4-how-to-download)
5. [How to install](#5-how-to-install)
6. [Quick start (3-minute summary)](#6-quick-start-3-minute-summary)
7. [How to run](#7-how-to-run)
8. [How to use](#8-how-to-use)
   - [8-1. Using the installer window (dashboard)](#8-1-using-the-installer-window-dashboard)
   - [8-2. Using the black-window menu](#8-2-using-the-black-window-menu)
9. [How it works](#9-how-it-works)
10. [Commands](#10-commands)
11. [Changelog summary](#11-changelog-summary)
12. [File / document locations](#12-file--document-locations)
13. [Workflow](#13-workflow)
14. [Architecture](#14-architecture)
15. [Security / data flow](#15-security--data-flow)
16. [Environment variables](#16-environment-variables)
17. [Build · test · release](#17-build--test--release)
18. [Operational notes](#18-operational-notes)
19. [Troubleshooting](#19-troubleshooting)
20. [FAQ](#20-faq)
21. [Legal / copyright / license / commercial use](#21-legal--copyright--license--commercial-use)

---

## 1. What is this?

“Vibe coding” is **a way of making programs by asking an AI in plain everyday language, as if you were talking to it**.
But before you can code with AI, you first have to install several **developer tools** (Git, Python, Node.js, etc.) on your PC.
Finding and installing them one by one takes 30 minutes to 1 hour the first time, and mistakes are common.

With this kit, you run **just one file, `dev-one-click-setting-kit.bat`**, and:

- **The “개발 환경 설치 도우미” (“Dev Environment Setup Helper”) window** opens and guides you with big buttons through the flow: **choose what to install → confirm → install → see the results**.
- It **automatically finds and installs** the tools you need, and for tools you already have, it **skips them or upgrades them to the latest version**.
- When installation is finished, it creates a **result summary file**.
- The **black-window menu** the kit has always had (a screen where you choose by pressing numbers) is still there. You can open it with one button in the installer window, and on PCs where the installer window does not open, **the black-window menu appears automatically.**
- **An environment for making smartphone (Android) apps** is installed from menu **[M]**, and **web · desktop · data/AI/server development environments** and a **Markdown viewer** are installed from menu **[D]**.

> ⚠️ **Windows only.** It does not work on macOS or Linux.

**Glossary (if this is your first time, this is all you need to know)**

| Term | In very simple words |
|------|----------|
| Installer window (dashboard) | The **app-like window** that opens when you double-click the file. It is not a website; it is a screen that opens **only inside your own PC** |
| Black-window menu | The **text menu screen** the kit has always had. You choose by typing a number or letter and pressing Enter |
| Terminal / console | The black screen where you type commands as text |
| winget | Windows' built-in “automatic program installer” |
| scoop | Another tool that helps install programs (for text commands). The kit installs it together with the other tools |
| CLI | A program you use with text commands instead of a mouse |
| LTS | “A stable version that is supported for a long time” (the long-term safe version) |
| PATH | The list of places where the terminal looks for programs. Right after installing, you must open **a new terminal** for it to take effect |
| Administrator rights | Rights that let you change the whole PC. If you open the file with **right-click → “Run as administrator”** (“관리자 권한으로 실행”), it runs with these rights |
| Windows permission prompt (UAC) | The Windows window that asks “Do you want to allow this app to make changes to your device?” (“이 앱이 디바이스를 변경하도록 허용하시겠습니까?”). You must press **[Yes]** ([예]) to continue |
| Shortcut | An **icon** that opens the original file. Even if you delete the shortcut, the original file stays as it is |
| Flutter | Google's **app-making tool**. Once you build an app, it runs on Android and more |
| Android Studio | The **official program** for making and testing Android apps |
| adb | The **connection tool** that links your PC and an Android phone over USB |
| Emulator | A **pretend smartphone** that runs inside your PC |
| Virtualization | A PC feature that makes the emulator run fast (you turn it on in the computer settings [BIOS]). **Not needed if you use a real phone** |

---

## 2. Prerequisites

| Item | Requirement |
|------|-----------|
| Operating system | **Windows 10 (21H2, build 19044 or later)** or **Windows 11** |
| Internet | **Required** (winget downloads the tools from the internet) |
| Browser (for the installer window) | Either **Microsoft Edge** or **Google Chrome**. Windows 10 and 11 usually come with Edge built in. If you have neither, or the window does not open within about 30 seconds, it **automatically switches to the black-window menu**, and you can still install as usual |
| Free disk space | Beginner · Easiest recommended install **3GB** / Intermediate **4GB** / Advanced **6GB** / All-in-one **7GB** or more (the kit warns you if you have less than this) / **Mobile [M] about 10GB** |
| Rights | **It runs even without administrator rights.** However, without administrator rights, the **10 tools** that show a Windows permission prompt during install (Node.js etc. — [§3](#3-programs-installed-tool-list)) are **automatically skipped so that you do not have to click the prompt.** To install everything, open the file with **right-click → “Run as administrator”** (“관리자 권한으로 실행”) |
| winget | Usually built into Windows 10/11. If it is missing, see [§19](#19-troubleshooting) |
| PowerShell | Built into Windows. It is used for the installer window, the date and disk checks, number validation, and installing scoop (if it is blocked, the black-window menu may open instead of the installer window, or some features may not work) |
| Time | Easiest recommended install about 6 min · Beginner about 7 min to All-in-one about 45 min, **Mobile [M] about 30–40 min** (depends on your internet speed) |

> On older versions of Windows 10 (21H1 or below), winget is unstable. In this case, in the black-window menu the kit warns you and asks whether to continue, and an install started from the installer window continues without asking.

---

## 3. Programs installed (tool list)

Installation is split into **4 levels (cumulative)**. Each higher level includes all of the lower levels. The 4 cards under **“수준에 맞게 고르기”** (“Choose by your level”) in the installer window and **[1]–[4]** in the black-window menu install the same lists.

| Level | Cumulative count | Tools added | Est. time |
|------|:--------:|--------------|:--------:|
| **Beginner** | 6 | Git · Python 3 · Node.js LTS · VS Code · Windows Terminal · scoop | \~7 min |
| **Intermediate** | 12 | + Git LFS · GitHub CLI · PowerShell 7 · pnpm · Bun · Ollama | \~15 min |
| **Advanced** | 17 | + Java 21 LTS · Go · Rust · Flutter+Dart · Stripe CLI | \~35 min |
| **All-in-one** | 19 | + Ruby · PHP | \~45 min |

**Easiest recommended install (the big blue button in the installer window · black-window menu [A])**

| Count | Tools installed | Est. time |
|:----:|--------------|:--------:|
| 6 | Git · Python 3 · Node.js LTS · VS Code · Windows Terminal · scoop | \~6 min |

- The tool list is the same as the Beginner level, but the difference is that **it does not install Claude Code CLI after installation is finished**. (Beginner · Intermediate · Advanced · All-in-one install Claude Code CLI at the end of installation — see “What happens automatically after install” below)
- The AI programs **Cursor** (an AI code editor) and **Claude Desktop** (an AI chat app) are not installed automatically. Black-window menu [A] **opens the official download pages** of these two programs when installation is finished. The installer window does not open the pages automatically; instead, its final screen shows the buttons **[Cursor 받기]** (“Get Cursor”) · **[Claude Desktop 받기]** (“Get Claude Desktop”).

> **Versions that get installed:** In levels [1]–[4] · the recommended install · item 2 of [5], **Python is 3.13**, and in item 16 of [5] and All-in-one, **PHP is 8.4**. The winget repository no longer has the names without a version number (`Python.Python.3`, `PHP.PHP`), so they are set to the current stable versions. For other Python versions, choose from 3.11 / 3.12 / 3.13 in **[V]**. PHP 8.4 is installed as a compressed file (zip), and whether `php -v` works after installation **could not be confirmed with a real install** — check in a new terminal, and if it does not work, see [§19](#19-troubleshooting).

**10 tools that need administrator rights — automatically skipped if you run without administrator rights**

The tools below are the kind that make Windows show a **Windows permission prompt (UAC)** when they are installed (the ones whose official install information says “supports machine-wide install only” or “raises its own rights”, checked 2026-12).

| Tool | Notes |
|------|------|
| Node.js LTS | Included in Beginner–All-in-one · Easiest recommended install |
| Java (JDK) 8 · 11 · 17 · 21 | Advanced · All-in-one (21), [V] Version-select install, etc. |
| Go | Advanced · All-in-one, etc. |
| Android Studio | [M] Mobile, etc. |
| Docker Desktop · C++ build tools · PostgreSQL | [D] Dev environments by field |

- **Without administrator rights**, these 10 are **skipped** so that no permission prompt appears. The screen shows `[관리자 권한이 필요해서 건너뜀 - 확인 창을 누르지 않기 위해]` (“Skipped because administrator rights are needed — so you do not have to click the permission prompt”), and the report shows `[관리자 권한 필요]` (“Administrator rights needed”). **If a tool is already installed, it is left untouched.**
- **If you run with administrator rights**, everything, including these 10, is installed **without asking**. In the installer window, you can switch with the **[관리자 권한으로 다시 열기]** (“Reopen with administrator rights”) button ([§8-1](#8-1-using-the-installer-window-dashboard)).
- ⚠️ **If Node.js is skipped, the tools that need Node.js are not installed either.** If Node.js was not on this PC to begin with, the **Claude Code CLI at the end of a level install is not installed** (the screen now says why; files of v1.9.0 or older say nothing), and in Advanced · All-in-one the **Railway CLI shows as `[실패]`** (“Failed”). In this case, **run it again with administrator rights** (tools that are already installed are skipped).
- Git · GitHub CLI · Git LFS · Rust · PHP · uv *may* show a permission prompt according to their install information, but they are not on the list. We could not confirm on a new PC whether a prompt actually appears. If a prompt appears, press **[Yes]** ([예]).

**Extra things you can choose ([5] Custom install)**

- winget tool: **uv** (Python package management)
- npm tools: Vercel CLI · Supabase CLI · Stripe SDK · Resend SDK · Railway CLI · Clerk · Prisma · Uploadthing
- If you install the Intermediate level or higher from the **black-window menu**, it asks about Vercel CLI · Supabase CLI · Stripe SDK · Resend SDK one by one with **1=예 / 2=아니오** (“1=yes / 2=no”). **If you install a level from the installer window, these 4 are skipped without asking** (if you need them, install them with black-window menu [5]).

**Installing a specific version ([V] Version-select install)** — stable/LTS versions only

- **Python**: 3.11 / 3.12 / 3.13
- **Java (JDK)**: 8 / 11 / 17 / 21 (all LTS)
- **Ruby**: 3.2 / 3.3

**scoop — automatically included in levels [1]–[4] · Easiest recommended install · install it on its own with [S]**

- **scoop**: a command-line package manager for development. It is not in winget, so the kit downloads and runs the official installer (`https://get.scoop.sh`). It is **automatically included in levels [1]–[4] and the Easiest recommended install** (you can see it in the list on the confirmation screen before starting), and it can also be installed on its own with [S].
- When installation is finished, the kit checks **whether scoop was actually created**, and if it failed, it records the reason (could not download it from the internet / ended without installing / did not finish within 10 minutes / could not move the folder left by an earlier stopped install) on screen and in the `install-log` file.
- If there is a `scoop` folder left behind by an earlier install that stopped, the kit **does not delete it**; it moves it to the name `scoop.broken-DATE-TIME` and then installs fresh. Security details: [§15](#15-security--data-flow).

**Flutter — not in winget, so it is installed from the official repository (git)**

- **Flutter+Dart**: winget has no Flutter package, so the kit downloads **stable** from Flutter's official repository (`github.com/flutter/flutter`) with git and installs it in `%USERPROFILE%\develop\flutter` (the location recommended by Flutter's official docs). **Git is required** (it is included in the Beginner level), and **Java is not needed** to install Flutter. If Flutter is already there, it is skipped, and if a folder already exists at the install location, the kit **does not overwrite it** and reports a failure. After installation, it is **automatically added to your user PATH**, so you can use `flutter` in a new terminal. Security: [§15](#15-security--data-flow); settings changes: [§16](#16-environment-variables).

**Mobile app development — main menu [M] (Flutter + Android)**

This is a **separate menu that does not mix with** levels [1]–[4]. In the installer window, pressing the **“모바일 앱 개발”** (“Mobile app dev”) tile opens the black window and starts [M] right away.

| Item | How it is installed | Description |
|------|----------|------|
| Git | winget (`Git.Git`) | Needed to download Flutter. If it is missing, it is installed automatically along with the rest |
| Flutter+Dart | Official repository (git) | See the description above |
| **Android Studio** | winget (`Google.AndroidStudio`) | The official development tool that comes with the Android SDK, the emulator and Java (a bundled JDK). **Needs administrator rights** (one of the 10 above) |
| **adb** (Android platform tools) | winget (`Google.PlatformTools`) | Used when you test with a real phone connected by USB |
| scrcpy (optional) | winget (`Genymobile.scrcpy`) | See and control the phone screen from your PC |

- **[M] menu**: `[1] 모바일 기본` (“Mobile basic”: Git · Flutter · Android Studio · adb) · `[2] 기본 + scrcpy` (“Basic + scrcpy”) · `[3] 골라서 설치` (“Pick and install”) · `[4] 설치 후 할 일 안내` (“What to do after install”). You can also choose the same tools in [5] Custom install (`28` Android Studio · `29` adb · `30` scrcpy).
- **Check before install**: about 10GB of free disk space (measured: Flutter 2.56 + Android SDK 4.35 + Android Studio 3.09GB), and whether virtualization is turned on (for the emulator — **it only tells you and does not block the install**; not needed for connecting a real phone).
- **Guide after install (steps that are not automated)**: first launch of Android Studio (downloads the SDK) → `flutter doctor --android-licenses` (you accept the licenses **yourself**) → `flutter doctor` → how to turn on USB debugging on the phone. The kit **does not register environment variables**; it only shows guidance.
- **[9] Check install**: has Android Studio · adb · scrcpy items, and if you want, it shows a summary (OK / warnings / errors) of the `flutter doctor` result (this can take 1–2 minutes, so it runs only when you press **1=예** (“1=yes”); it does not run in the installer window's “잘 깔렸는지 확인” (“Check that it installed properly”)).
- **iOS apps cannot be built on Windows** (a Mac is needed). This kit prepares the environment up to Android app development.

**Dev environments by field — main menu [D]**

This is a **separate menu that does not mix with** levels [1]–[4] · [M]. In the installer window, pressing the **“분야별 개발 환경”** (“Dev environments by field”) tile opens the black window and starts [D] right away. After choosing a field, you choose only between two options: **[기본] / [전부]** (“[Basic] / [Everything]”). On the selection screen, choose with the **Up/Down arrows + Enter** or by **number**.

| Field | [기본] (Basic) | Added in [전부] (Everything) | Notes |
|------|--------|----------------|------|
| Web development | Git · Node.js · VS Code · pnpm | GitHub CLI · Bun · Vercel CLI · Supabase CLI | The npm tools (Vercel · Supabase) are tried right away in this window, even if Node.js was only just installed |
| Desktop app development | Git · Node.js · VS Code · **Rust** · **C++ build tools** | GitHub CLI · pnpm | C++ build tools **need administrator rights**, about 10GB of disk (estimate) |
| Mobile app development | Connects to main menu **[M]** | | See the [M] description above |
| Data / AI / server | Python 3 · uv · VS Code · Ollama | **Docker Desktop** · **PostgreSQL** | Docker · PostgreSQL **need administrator rights**; a warning and consent screen comes before install |
| Markdown viewer | Table below | | Choose one at a time |

- **Why are the C++ build tools in Desktop [기본] (Basic)?** To make Windows programs with Rust, the Microsoft C++ build tools (the linker) are absolutely required. Without them, `cargo build` fails even if Rust is installed. A default winget install alone leaves out the C++ tools, so the kit directly specifies the **“Desktop development with C++”** (“C++를 사용한 데스크톱 개발”) component when installing (several GB, 10–20 minutes).
- **Administrator rights**: the same rule as “10 tools that need administrator rights” above applies. Without administrator rights, the C++ build tools · Docker Desktop · PostgreSQL (and Node.js) are skipped and the reason is shown on screen (the rest keep installing).
- **Docker Desktop**: before installing, you read a notice (the PC may need to restart · WSL2/virtualization · free for personal and learning use, may be paid for business use at large companies) and choose **1=동의 / 2=빼고 진행** (“1=agree / 2=continue without it”).
- **PostgreSQL**: you **type the password for the administrator (`postgres`) yourself, on screen, during install** (no characters appear as you type · at least 8 characters of English upper/lowercase letters and numbers · entered twice to confirm). After installing, the kit shows **cautions and troubleshooting** on screen (checking the connection · a forgotten password · how to turn off the service). The password is not saved in the kit's logs or reports (see [§15](#15-security--data-flow)).
- **Rust note**: if you installed only Rust with Advanced · All-in-one · item 14 of [5] and the C++ build tools are missing, the note **“[D] 데스크톱 앱 개발에서 설치하세요”** (“Install them from [D] Desktop app development”) appears at the end of the install (it does not appear if they are already there).
- **Install success check**: for [D] and the Markdown viewers, even when the installer (winget) says “success”, the kit **checks once more that it was really installed** (program list · the executable file for Rust and Docker · the service for PostgreSQL · the component for the C++ build tools). If it cannot confirm, it **does not count it as a success and reports `[확인실패]`** (“Verification failed”). It may simply not be visible yet right after installation, so **check again with [9] Check install in a new terminal**.
- **Remove · update · direct download**: the [D] tools are also in [6] · [7] · [8]. Single removal in [7] covers **23 Obsidian · 24 MarkText · 25 Zettlr · 26 Docker Desktop · 27 PostgreSQL · 28 C++ build tools**.
  - **When removing PostgreSQL, you choose yourself between “프로그램만” (“Program only”: keeps the data, recommended) and “데이터까지” (“Data too”: cannot be undone, asks once more).** If the data folder is not in the default location, you can tell the kit with an environment variable ([§16](#16-environment-variables)).
  - **Remove-all does not include PostgreSQL or the C++ build tools** (they affect DB data and other development tools). If you need to, use items 27 · 28 of single removal.
  - [6] Update upgrades Obsidian · MarkText · Zettlr · uv. Docker Desktop updates itself; for PostgreSQL, to protect your data, the kit tells you to upgrade it **after backing it up yourself**; and the C++ build tools are updated in the Visual Studio Installer.

**Markdown viewer — the last item in [D]**

Choose and install a program that opens `.md` (Markdown) documents nicely, **one at a time**. Before you choose, the features of each program are explained on screen.

| Viewer | Method | Description |
|------|------|------|
| Obsidian | winget | The most popular note app. You can open a whole folder to gather and view your documents. At first it may look complicated because it has many features |
| MarkText | winget | One of the simplest. Free and open source (MIT) |
| Zettlr | winget | Good for writing papers and long texts. Free and open source (GPL-3.0) |
| Typora | **Only opens the official page** | It is paid, so it is not installed automatically (it is also not in winget) |
| VS Code | Nothing to install | Only explains how to preview with `Ctrl+Shift+V` in the editor you already installed |

**What happens automatically after install (levels [1]–[4] · Easiest recommended install)**

- Git line-ending setting (`core.autocrlf true`), automatically
- Git name and email are **not saved automatically; only guidance is shown** (to protect your personal information)
- Updates Python `pip` to the latest (when Python was newly installed or you chose “최신 버전으로 올리기” (“Update to the latest version”)), turns off Node's ad messages (`npm config set fund false`)
- **Claude Code CLI is installed automatically — levels [1]–[4] only** (success/failure is shown honestly). **It is not installed in the Easiest recommended install.** If Node.js (npm) is missing, this step is skipped (see the ⚠️ above)
- Ollama local AI models: **guidance only** (no automatic download — they are large)
- Prints a **PATH check** to show whether the installed tools are recognized properly

> AI editors (Cursor, Claude Desktop, etc.) are **programs**, so they are not installed automatically. You can also open their official pages from black-window menu **[8] Direct download**.

---

## 4. How to download

**Option A — Download as a ZIP (recommended: the files from the same point in time as this guide)**
On the repository page, click the green `< > Code` button → **Download ZIP** → **right-click** the downloaded file **→ “Extract All”** (“압축 풀기”) → use `dev-one-click-setting-kit.bat` inside the extracted folder.

**Option B — Download from Releases (only versions that have the file attached)**
On the right side of the repository page, **Releases** → the version you want → click and save `dev-one-click-setting-kit.bat` **only if it is** in the **Assets** list.

> ⚠️ **What we checked (2026-12-25):** The latest Release is **v1.9.1**, and it has the `.bat` file attached. This guide's installer window (dashboard) · automatic handling of administrator rights · the scoop install fix are included **from v1.9.0**, so when you use Option B, choose **v1.9.0 or later**. **Files of v1.8.1 or older do not have the installer window**; when you double-click them, the black-window menu opens right away. Also, **the v1.8.0 Release has no `.bat` file attached**, and the code at the v1.8.0 point still has the problem where installing Python 3 · PHP fails. If you get v1.7.1 or older with Option B, there is no [D] menu.

> You only need one file (`.bat`). The other files are guides · development records · source files for the people who make the kit.
>
> **How to check whether your file includes the installer window:** right-click the `.bat` → open it with Notepad; if the version written **near the top, like `DEV-KIT.bat v1.9.0`**, is **v1.9.0 or later**, the file includes the installer window. Or: ① if, when you double-click it, you briefly see **“대시보드 창을 여는 중입니다”** (“Opening the dashboard window”) in the black window, the file includes the installer window; and ② if you right-click the `.bat` → open it with Notepad and there are **lines starting with `::DB:` · `::HT:` near the very bottom**, the file includes the installer window.
>
> **Which version each feature arrived in:** the **[M] mobile menu** is in v1.7.0 or later; **number (1/2) choices · number validation · prevention of repeated Enter** are in v1.7.1 or later; **[D] Dev environments by field · Markdown viewer · arrow-key selection** are in v1.8.0 or later; **the Python 3 · PHP install fix and the elapsed-time display fix** are in v1.8.1 or later; and **the installer window · automatic handling of administrator rights · the scoop install fix · scoop included in the Easiest recommended install** are in **v1.9.0 or later**; and **the fixes for the npm step · “keep as is” · level [3] remove · the upgrade result display** are in **v1.9.1 or later**.

---

## 5. How to install

This kit is **not a program that you install separately.** When you run the `.bat` file you downloaded, that file installs the developer tools for you.

**Step 1 — Decide where to put the kit file**

1. Download the ZIP with Option A in [§4](#4-how-to-download).
2. **Right-click** the ZIP file → press **“Extract All”** (“압축 풀기” or “모두 압축 풀기”) and **be sure to extract it.** If you run the file directly inside the ZIP without extracting it, the install result files may be created in some unexpected temporary folder.
3. Put the extracted folder **somewhere you can create files, such as Documents or the Desktop**. This is because the install result files (`install-report-DATE.txt`, `install-log-DATE.txt`) are created **in the same folder as the `.bat` file**.
   - It is fine if the folder name contains **spaces · Korean characters · `(1)`** (we tested 14 paths like these to confirm).

**Step 2 — (Optional) Make a Desktop icon**

1. Double-click the `.bat` file to open the installer window.
2. In the guide bar on the first screen, **“바탕화면에 아이콘을 만들어 두세요”** (“Make an icon on your Desktop”), press **[아이콘 만들기]** (“Make icon”).
3. A **“개발 환경 설치 도우미”** (“Dev Environment Setup Helper”) icon (shortcut) appears on your Desktop. From then on, just double-click this icon.
   - Because of Windows rules, a picture cannot be attached to the `.bat` file itself, so the picture is attached **to the shortcut**.
   - The shortcut points to where the `.bat` file was when the shortcut was made. **If you move the `.bat` file to another folder**, the old shortcut will not open it. In that case, ① delete the old shortcut on the Desktop, ② double-click the moved `.bat`, and ③ press **[아이콘 만들기]** (“Make icon”) again. The guide bar appears **only when there is no shortcut with the same name on the Desktop**.

**Step 3 — Install the developer tools**

- If this is your first time, the installer window's **[이걸로 시작하기]** (“Start with this”) (Easiest recommended install) is all you need → [§6](#6-quick-start-3-minute-summary).
- If you have used these tools a bit before, choose from the table below.

| If this sounds like you | What to choose |
|--------------|---------|
| Coding on a computer for the first time | **Easiest recommended install** (6 tools) |
| New to this, but also want to try an AI tool in the terminal (Claude Code CLI) | **Beginner** (6 tools + Claude Code CLI at the end of install) |
| Have made websites or simple services | **Intermediate** (12 tools) |
| Have made apps or servers | **Advanced** (17 tools) |
| Want every tool at once | **All-in-one** (19 tools) |
| Phone apps (Android) | The **“모바일 앱 개발”** (“Mobile app dev”) tile in the installer window (= black window [M]) |
| Only one field among web · desktop · data/AI/server | The **“분야별 개발 환경”** (“Dev environments by field”) tile in the installer window (= black window [D]) |

**Step 4 — To install everything, use administrator rights**

Without administrator rights, the 10 tools that show a Windows permission prompt (Node.js etc.) are skipped ([§3](#3-programs-installed-tool-list)). To install everything, do one of these two things.

- In the guide bar on the installer window's first screen (**“Node.js·Java·Go 같은 프로그램은 윈도우의 허락 창이 꼭 떠야 해서, 지금 상태로는 건너뛰어요.”** (“Programs like Node.js · Java · Go must show a Windows permission prompt, so in the current state they will be skipped.”)), press **[관리자 권한으로 다시 열기]** (“Reopen with administrator rights”) → press **[Yes]** ([예]) in the Windows permission prompt → a new installer window opens.
- Or close the window and **right-click** the `.bat` file → **“Run as administrator”** (“관리자 권한으로 실행”) → **[Yes]** ([예]).

**When you want to delete the kit itself**

- The **developer tools** installed by the kit are removed with black-window menu **[7] Remove** (the **“제거”** (“Remove”) tile in the installer window).
- **The kit itself** is gone once you delete the extracted folder. The only things the kit leaves elsewhere are the items below, and you may delete them.
  - The **“개발 환경 설치 도우미”** (“Dev Environment Setup Helper”) shortcut on the Desktop (if you made one)
  - The `%LOCALAPPDATA%\DevOneClickKit` folder (the shortcut picture file `devkit.ico`)
  - The `%LOCALAPPDATA%\devkit_intro_seen` file (a marker so that the black window's first-time guide is shown only once)

---

## 6. Quick start (3-minute summary)

1. If you downloaded the ZIP, **extract it first**, then **double-click** `dev-one-click-setting-kit.bat` inside the folder.
2. If a blue warning window (SmartScreen) appears: **[More info] → [Run anyway]** (**[추가 정보] → [실행]**).
3. After “대시보드 창을 여는 중입니다” (“Opening the dashboard window”) appears in the black window, the **“개발 환경 설치 도우미”** (“Dev Environment Setup Helper”) **window** opens (the black window closes by itself).
4. On the **“무엇부터 설치할까요?”** (“What should we install first?”) screen, press the big blue button **[이걸로 시작하기]** (“Start with this”).
5. On the confirmation screen, look at the list of programs that will be installed, and with **“그대로 두기 (추천)”** (“Leave as is (recommended)”) selected, press **[설치 시작]** (“Start install”) at the bottom right.
6. **All you have to do is wait.** Do not turn off the computer. If Windows asks **“Do you want to allow this app to make changes to your device?”** (“이 앱이 디바이스를 변경하도록 허용하시겠습니까?”), press **[Yes]** ([예]) (this helper cannot press it for you).
7. When the **“설치가 끝났어요!”** (“Installation is done!”) screen appears, press **[VS Code 열어 보기]** (“Try opening VS Code”) or **[처음 쓰는 방법 보기]** (“See how to get started”) to begin. You must **open a new terminal** before the tools you just installed show up in it.

> **If, at step 3, you see “대시보드를 열지 못해 예전 방식[검은 창]으로 엽니다” (“Could not open the dashboard, so opening the old way [black window]”) instead of the installer window:** just keep using the black-window menu. If this is your first time, type **`A`** (Easiest recommended install) and press **Enter** → at “1=설치 시작” (“1=Start install”), type **`1`**. In a level install, if it asks “이미 설치된 도구 처리 방법” (“How to handle tools that are already installed”), just press **Enter** (skip). For details, see [§8-2](#8-2-using-the-black-window-menu).

---

## 7. How to run

**① The usual way — double-click (the installer window opens)**

1. **Get the file** → [§4](#4-how-to-download).
2. **Double-click** `dev-one-click-setting-kit.bat` (or double-click the Desktop icon **“개발 환경 설치 도우미”** (“Dev Environment Setup Helper”)).
3. It is normal if a **blue SmartScreen window** appears: **[More info] → [Run anyway]** (**[추가 정보] → [실행]**).
4. A black window opens briefly and shows **“대시보드 창을 여는 중입니다. 잠시만 기다려 주세요...”** (“Opening the dashboard window. Please wait a moment...”), then an **app-like window with no address bar** opens and the black window closes.
5. If the installer window does not open (no Edge or Chrome, it takes more than about 30 seconds, a security program blocks it, etc.), **“대시보드를 열지 못해 예전 방식[검은 창]으로 엽니다.”** (“Could not open the dashboard, so opening the old way [black window].”) appears, and it **automatically continues to the black-window menu.** The features used for installing are the same.

**② Run as administrator (install everything, including the 10 tools)**

- **Right-click** the `.bat` file → **“Run as administrator”** (“관리자 권한으로 실행”) → **[Yes]** ([예]). The installer window opens in the same way, and this time the tools that show a permission prompt are also installed without asking.
- If the installer window is already open, you can also press **[관리자 권한으로 다시 열기]** (“Reopen with administrator rights”) on the first screen.

**③ Open the black-window menu from the start**

1. Open the folder that has the `.bat` file in File Explorer.
2. Click once on the **address bar** at the top of File Explorer, type `cmd`, and press **Enter** → a black command window opens at that folder's location.
3. Type `dev-one-click-setting-kit.bat --classic` and press **Enter**. (A first-time guide screen appears once, and then the main menu appears)

- You can also open the black-window menu by pressing the **[검은 창 전체 메뉴 열기]** (“Open the full black-window menu”) button in the installer window, or one of the 8 tiles under **“더 하고 싶은 일이 있나요?”** (“Anything else you want to do?”) ([§8-1](#8-1-using-the-installer-window-dashboard)).

**Common notes**

- It downloads from the internet, so it may take a while. **Do not close the window during installation.**
- When you close the installer window, it **cleans up and exits by itself** (it removes the screen server (the small local server behind the window) it briefly ran inside your PC, and its temporary folder). If you try to close it during installation, a warning appears.
- Answer the yes/no questions in the black-window menu with **`1`=예 / `2`=아니오** (“1=yes / 2=no”). **If you press only Enter without typing anything, nothing runs** (for questions that have a default, the default is used).

---

## 8. How to use

You can use this kit from two kinds of screens. **The install features they offer are the same.**

| Screen | When to use it | How to choose |
|------|----------|------------|
| **Installer window (dashboard)** | Opens by default when you double-click. Recommended for first-time users | Click buttons with the mouse |
| **Black-window menu** | When you want Update · Remove · Custom install · Version select · Direct download · scoop · Mobile · install by field, or when the installer window does not open | Type a number/letter, then press Enter |

### 8-1. Using the installer window (dashboard)

The installer window is called **“개발 환경 설치 도우미”** (“Dev Environment Setup Helper”). The screens move in this order: **choose → confirm → install → done**.

**Top row (same on every screen)**

| Button | What it does |
|------|--------|
| **[글자 크게]** (“Bigger text”) / **[글자 원래대로]** (“Normal text”) | Makes the text on the screen bigger, or sets it back to normal |
| **[도움말]** (“Help”) | Opens the “도움이 필요하세요?” (“Need help?”) screen (common places where people get stuck · plain explanations of hard words) |

**① First screen — “무엇부터 설치할까요?” (“What should we install first?”)**

| Part of the screen | Description |
|-------------|------|
| Status display | Next to **“이 컴퓨터는 준비됐어요”** (“This computer is ready”) you see Windows 10/11, **인터넷 연결됨** (“Connected to the internet”) / **인터넷 연결을 확인해 주세요** (“Please check your internet connection”), **저장 공간 N GB 남음** (“N GB of storage left”; a warning mark if under 3GB), and **이미 설치된 프로그램 N개** (“N programs already installed”) |
| Notice bar | Appears depending on the situation. If winget is missing: **“winget(앱 설치 관리자)을 찾지 못했어요”** (“Could not find winget (App Installer)”) + [도움말 보기] (“See help”) · If not running with administrator rights: **“Node.js·Java·Go 같은 프로그램은 윈도우의 허락 창이 꼭 떠야 해서, 지금 상태로는 건너뛰어요.”** (“Programs like Node.js, Java and Go must show a Windows permission prompt, so they will be skipped as things are now.”) + **[관리자 권한으로 다시 열기]** (“Reopen with administrator rights”) · If running with administrator rights: **“관리자 권한으로 열려 있어요.”** (“Opened with administrator rights.”) · If there is no Desktop icon: **“바탕화면에 아이콘을 만들어 두세요.”** (“Make an icon on your Desktop.”) + **[아이콘 만들기]** (“Make icon”) |
| **가장 쉬운 추천 설치** (“Easiest recommended install”) (dark area) | “처음이라면 여기예요” (“If this is your first time, start here”). Installs the 5 basic programs you really need plus the install helper (scoop), 6 in total, in one go. Big blue button **[이걸로 시작하기]** (“Start with this”) |
| **수준에 맞게 고르기** (“Choose by your level”) (4 cards) | 왕초보 (Beginner, level 1) · 중급 (Intermediate, level 2) · 고급 (Advanced, level 3) · 올인원 (All-in-one, level 4). Each card shows who it is for · number of programs · time needed · space needed · **“이미 N개 설치됨”** (“N already installed”); **[어떤 프로그램인지 보기]** (“See which programs”) opens the list, and **[설치하기]** (“Install”) starts |
| **더 하고 싶은 일이 있나요?** (“Anything else you want to do?”) (8 tiles) | **Pressing one opens a black window, and that task starts right away** (table below) |
| 3 buttons at the bottom | **[잘 깔렸는지 확인]** (“Check that it installed properly”) · **[설치 기록 폴더 열기]** (“Open install record folder”; opens the folder with the `.bat` in File Explorer) · **[검은 창 전체 메뉴 열기]** (“Open the full black-window menu”; opens the black-window main menu) |

**The 8 tiles of “더 하고 싶은 일이 있나요?” (“Anything else you want to do?”) — each goes straight into that feature of the black-window menu**

| Tile | Black-window menu | What it does |
|----|:-----------:|--------|
| 직접 다운로드 (Direct download) | [8] | Get it from the official site when automatic install does not work |
| 선택 설치 (Custom install) | [5] | Pick only what you want from a list and install it |
| 업데이트 (Update) | [6] | Bring all installed tools up to the latest version |
| 제거 (Remove) | [7] | Delete the installed tools you pick, or all of them |
| 모바일 앱 개발 (Mobile app dev) | [M] | Setup for making phone apps (Flutter, Android Studio) |
| 분야별 개발 환경 (Dev environments by field) | [D] | Web · Desktop · Server · Markdown viewer |
| scoop 설치 (Install scoop) | [S] | A tool that helps install programs |
| 버전 선택 설치 (Version-select install) | [V] | Python · Java · Ruby in the version you want |

- When you press a tile, **a new black window opens and, without going through the main menu,** the first screen of that feature appears. Update · Remove · Install **ask once more before starting**, as before.
- When that feature is finished, the main menu appears in the same black window. Press **`0`** (Exit), then close the window with the **X** at its top right.

**② Confirm screen — “○○ 설치를 시작할게요” (“Starting the ○○ install”)**

- In the **“설치할 프로그램 N개”** (“N programs to install”) list, each program gets a tag: **새로 설치** (“New install”) · **이미 있어서 건너뜀** (“Already there, skipped”) · **최신 버전으로 올려요** (“Will update to the latest version”) · **관리자 권한이 필요해요** (“Needs administrator rights”) · **설치 예정** (“Will be installed”).
- **“이미 설치된 프로그램은 어떻게 할까요?”** (“What should we do with programs that are already installed?”) — **그대로 두기 (추천)** (“Leave as is (recommended)”; keeps the current version) or **최신 버전으로 올리기** (“Update to the latest version”; takes a little longer).
- Warnings appear when needed: how many will be skipped because you are not running with administrator rights (+ [관리자 권한으로 다시 열기] (“Reopen with administrator rights”)) · not enough storage · no internet connection · no winget. You can still start even with warnings.
- It shows **걸리는 시간 · 저장 공간 · 인터넷 · 설치하는 동안 컴퓨터를 켜 두세요** (“Time needed · Storage · Internet · Keep your computer on while installing”), and tells you to press **[Yes]** (Korean: **[예]**) when the Windows permission prompt (UAC) (“Do you want to allow this app to make changes to your device?” — Korean: “이 앱이 디바이스를 변경하도록 허용하시겠습니까?”) appears.
- **[뒤로]** (“Back”) takes you to the first screen; **[설치 시작]** (“Start install”) starts the install.

**③ Install screen — “설치하고 있어요” (“Installing”)**

- You see the **overall progress %** with a progress bar, and **남은 시간 약 N분** (“About N min left”). Until the final clean-up step it may look stuck at 95% (**“마무리하는 중이에요”** (“Finishing up”)).
- The status of each program changes: **기다리는 중 → 지금 설치 중 → 설치 완료** (“Waiting → Installing now → Installed”) / **이미 있어서 건너뜀** (“Already there, skipped”) / **관리자 권한 필요 · 건너뜀** (“Needs administrator rights · skipped”) / **설치하지 못함** (“Could not install”).
- **[자세한 기록 보기]** (“See detailed log”) opens up the install log text.
- **[그만하기]** (“Stop”) → “정말 그만할까요? 이미 설치된 것은 그대로 남아요.” (“Really stop? Anything already installed stays as it is.”) → **[네, 그만할게요]** (“Yes, stop”) stops it.
- There is **nothing for you to do** on this screen. Even if the screen seems frozen for a moment, it is still working as long as the progress bar is there.

**④ Finish screen**

| Title | Meaning |
|------|----|
| **설치가 끝났어요!** (“Install finished!”) | Everything went fine (new installs · skipped) |
| **설치가 끝났지만 못 한 것이 있어요** (“Install finished, but some things could not be done”) | Some programs could not be installed |
| **설치를 시작하지 못했어요** (“Could not start the install”) | winget (App Installer) could not be run |

- 4 numbers: **새로 설치 · 이미 있어서 건너뜀 · 관리자 권한이 필요해서 건너뜀 · 설치하지 못함** (“New install · Already there, skipped · Skipped, needs administrator rights · Could not install”).
- If anything was skipped because of administrator rights, **[관리자 권한으로 다시 열기]** (“Reopen with administrator rights”) appears. Reopen and run **the same install**, and only the skipped programs get installed (the rest are skipped because they are already there).
- For each **program that could not be installed**, you get **[다시 시도]** (“Try again”) · **[직접 받기]** (“Download directly”; official site) · **[도움 요청 글 복사]** (“Copy help-request text”).
- When winget is missing, you get **[앱 설치 관리자 받기]** (“Get App Installer”; Microsoft's official address https://aka.ms/getwinget) · **[직접 받기 메뉴 열기]** (“Open the direct download menu”; black window [8]).
- **“이제 이렇게 해보세요”** (“Now try this”): **[VS Code 열어 보기]** (“Open VS Code”) · **[잘 깔렸는지 확인]** (“Check that it installed properly”) · **[처음 쓰는 방법 보기]** (“See how to get started”) · **[설치 기록 파일 열기]** (“Open install record file”; opens the most recent `install-report` file in Notepad). If it was the Easiest recommended install, **[Cursor 받기]** (“Get Cursor”) · **[Claude Desktop 받기]** (“Get Claude Desktop”) also appear (each opens its official download page).
- Programs you just installed show up properly in **a newly opened window**. Close any terminal that was already open and open it again.

**⑤ “잘 깔렸는지 확인” (“Check that it installed properly”) screen**

- It runs, out of sight, the same check as black-window menu [9] Check install, and shows **“N/M 설치됨”** (“N/M installed”) for each group and **설치됨 / 없음** (“Installed / Not found”) for each tool.
- At the top it shows **“설치됨 N개 · 없음 M개예요. ‘없음’은 이 도우미로 설치하지 않았거나 아직 안 깔린 것이에요.”** (“N installed · M not found. ‘Not found’ means it was not installed with this helper, or is not installed yet.”)
- **[다시 확인]** (“Check again”) · **[처음 화면으로]** (“Back to the first screen”). (The `flutter doctor` check is not done here — you can do it in black window [9])

**⑥ Help screen — “도움이 필요하세요?” (“Need help?”)**

- 6 questions you can open up: 화면이 멈춘 것 같아요 (“The screen seems frozen”) · “허용하시겠습니까?” 창이 떠요 (“A ‘Do you want to allow…?’ window pops up”) · 설치하지 못한 게 있어요 (“Something could not be installed”) · 설치 중에 컴퓨터를 꺼도 되나요? (“Can I turn off the computer while installing?”) · 나중에 지우고 싶어요 (“I want to remove it later”) · 설치한 뒤 뭘 해야 할지 모르겠어요 (“I don't know what to do after installing”).
- There is a **어려운 말 풀이** (“Hard words explained”) list.
- **[설치 기록 폴더 열기]** (“Open install record folder”) · **[도움 요청 글 복사하기]** (“Copy help-request text”) · **[돌아가기]** (“Go back”).
- When you press **[도움 요청 글 복사하기]** (“Copy help-request text”), the content below is **only copied (to the clipboard)** as text. It is not sent over the internet; you paste it yourself into a message to a friend or into an AI chat window.
  - Windows 10/11 and its build number · whether you have administrator rights · whether the internet is connected · storage space left
  - What you just did and the counts (new · skipped · needs admin · could not), and the names of programs that could not be installed
  - **The last 25 lines of the install log** — the text shown on screen during the install goes in as it is, so **read it through once** before pasting and delete anything you don't want others to see (for example, your user name inside a folder path).

**⑦ When you close the window**

- Just close it with the **X** at the top right of the window. If you try to close it during an install, a warning appears.
- Even if you close the window during an install, **the install keeps going out of sight and cleans up by itself when it finishes.** If you open the file again in the meantime, **the same install may run twice at the same time**, so wait until it finishes.
- If you close the window when no install is running, the hidden screen server ends by itself **within a few seconds (about 15 seconds at most)** and deletes the temporary folder. If you closed it during an install, it does the same clean-up **after the install finishes**. Even with the window open, if the screen does not respond to the server for 5 minutes (when no install is running), it ends the same way.

### 8-2. Using the black-window menu

The black-window menu appears **automatically when the installer window does not open**, from **a button in the installer window**, or when you **run it with `--classic`** ([§7](#7-how-to-run)). The real screen is in Korean; the block below shows each line in English.

```
===========================================================
  Vibe-Coding Environment Kit | One-click AI dev setup
===========================================================

  [1] Beginner install      for first-timers         (6 tools,  ~7 min)
  [2] Intermediate install  have used it a bit       (12 tools, ~15 min)
  [3] Advanced install      build apps/servers       (17 tools, ~35 min)
  [4] All-in-one install    install every tool       (19 tools, ~45 min)
  ---------------------------------------------------
  [5] Custom install        pick only what you want
  [6] Update                bring all installed tools up to the latest
  [7] Remove                delete tools (single/all)
  [8] Direct download       get it yourself from the official site when auto-install fails
  [9] Check install         check with O/X that it installed well + show version
  [0] Exit

===========================================================
  [A] Easiest recommended install   pick this if you're new [5 basics + scoop + AI guide]
  [V] Version-select install        install the version you want [Python/Java/Ruby]
  [S] Install scoop                 a tool that helps install programs [for when you need it later]
  [M] Mobile app dev                setup for making phone apps [Flutter, Android Studio]
  [D] Dev environments by field     Web / Desktop / Server / Markdown viewer
  Enter a number:
```

| Menu | Description |
|------|------|
| **[1]–[4]** | Installs everything for a level. Before installing, it shows the list · time needed and asks **1=설치 시작 / 2=메인 메뉴로** (“1=Start install / 2=Back to main menu”). Next you choose “이미 설치된 도구 처리 방법” (“How to handle tools already installed”) from **[1] 건너뜀 / [2] 업그레이드 / [3] 제거** (“[1] Skip / [2] Upgrade / [3] Remove”) (Enter = 1 Skip). **[3] 제거** (“Remove”) removes only the tools that are installed and installs nothing. ⚠️ **In files of v1.9.0 or older, tools that are not installed get newly installed**, so if you use such a file, delete with main menu **[7]** |
| **[A]** | Installs the 5 basics + scoop (6 tools). When done, it **opens the official download pages** for Cursor · Claude Desktop. It does not install Claude Code CLI |
| **[5]** | Type numbers separated by commas (e.g. `1,3,8`). **Pressing just Enter = recommended basic pack (1–5)**. It **shows the names of the tools you picked first**, then installs |
| **[V]** | Choose a **specific stable version** of Python/Java/Ruby. If you are not sure, just press Enter (recommended value) |
| **[S]** | Installs **scoop**. Skipped if it is already there. Before installing, it asks for your consent with **1=예 / 2=아니오** (“1=Yes / 2=No”). Security details: [§15](#15-security--data-flow) |
| **[M]** | Installs the **mobile app development environment** (Git · Flutter · Android Studio · adb · scrcpy) and gives an **after-install to-do guide**. Details: [§3](#3-programs-installed-tool-list) |
| **[D]** | **Dev environments by field**: Web / Desktop apps / Mobile (→[M]) / Data·AI·Server / Markdown viewer. After picking a field, choose **[기본] / [전부]** (“[Basic] / [Everything]”). Details: [§3](#3-programs-installed-tool-list) |
| **[6]** | Updates only the tools this kit installed, **to stable (LTS) versions**. It first shows the full list of what can be updated and asks **1=예 / 2=아니오** (“1=Yes / 2=No”). Without administrator rights, tools that would show a permission prompt (Node.js · JDK · Go · Android Studio · Docker, etc.) are **not updated**, and it tells you so |
| **[7]** | Remove single tools or all |
| **[8]** | Opens the official download page in your browser when winget does not work (URLs: **Ctrl+click**) |
| **[9]** | Checks whether each tool is installed (O/X) and its version |
| **[0]** | Exit |

**Yes/no questions** can be answered with the numbers `1` (yes) / `2` (no), and `y`/`n` still work as before. If you press just Enter without typing anything, it goes back **without running anything**. In [5]·[M], if a number is wrong, it tells you and asks again.

**Selection screens inside [D]**: move with the **Up/Down arrows and press Enter**, or **press a number** to choose (`0` or `Esc` = back). If the arrow screen cannot be used in your environment, it **switches to number input automatically**. The other menus ([1]–[9], [M], etc.) use number input as before.

**One-time first-run guide screen**: when you open it with `--classic`, or when it switched to the black window because the installer window could not open, the first time you see the guide **“처음 오셨나요? 30초만 읽어주세요.”** (“First time here? Please read for just 30 seconds.”) (press any key to go to the menu). It does not appear in a black window opened from a button in the installer window.

---

## 9. How it works

The kit takes care of the hard parts by itself. Here is what happens inside, in plain words.

**① How the installer window opens**

1. When you double-click the `.bat` file, the kit makes a temporary folder (`%TEMP%\devkit-dash-RANDOMNUMBER`).
2. A **hidden PowerShell** reads and runs the **screen server code (the `::DB:` lines)** stored at the very bottom of the `.bat` file. This server sends the screen to **an address that can only be reached from inside your own PC (`127.0.0.1`, on a port whose number changes every time)**. It is not an internet site.
3. The server opens **Edge** (or **Chrome** if Edge is missing) as **an app-style window without an address bar** (size 1200×900). This window uses a temporary settings folder only for the kit, so it does not mix with the history · login info of the browser you normally use.
4. When it is ready, the black window closes. If it is not ready within about 30 seconds, the server stops and **it continues in the black-window menu.**

**② When you press a button in the installer window**

1. **[설치하기]·[이걸로 시작하기]·[설치 시작]** (“Install” · “Start with this” · “Start install”): the server runs the same `.bat` file **in a hidden window, in `--gui-run` mode**. This mode goes through **the same install process** as the level installs in the black-window menu, without asking questions (“그대로 두기” (“Leave as is”) = skip, “최신 버전으로 올리기” (“Update to the latest version”) = upgrade, the 4 optional npm tools are skipped, `flutter doctor` is not run).
2. The server reads the progress record that this run leaves behind and turns it into the progress bar and per-program status on the screen. Only **one install at a time** is possible.
3. **The 8 tiles · [검은 창 전체 메뉴 열기]** (“Open the full black-window menu”): the server opens a new **visible black window** and runs the `.bat` file with `--menu <number>` (the server only accepts 5 · 6 · 7 · 8 · V · S · M · D).
4. **[잘 깔렸는지 확인]** (“Check that it installed properly”): runs, out of sight, the same check as black window [9], and shows the results in a tidy form.
5. On the first screen, the **number of programs already installed** is checked with `winget export` (exports the install list to a file — it only reads), and the **internet connection** with 1 ping to `8.8.8.8` (2.5-second limit).

**③ The install process (same for the installer window and the black window)**

1. **Pre-check**: Windows version → winget → whether you have administrator rights → refresh the package list → internet → free disk space → detect existing Node.js · Python.
2. **Tool install**: each tool is installed from the official winget repository (`--source winget --silent`).
   - If you do not have administrator rights and it is one of the 10 tools that show a permission prompt → **skipped** (left as is if already there).
   - If it is already installed → **skip / upgrade**, as you chose.
   - If it fails → **1 automatic retry after 5 seconds** → if it still fails, it is marked **`[실패]`** (“failed”) and you are pointed to [8] Direct download.
   - scoop is installed with its official installer, Flutter from its official repository (git), and npm tools with npm.
3. **After-install settings**: Git line endings · pip upgrade (new Python, or update chosen) · turn off npm ads · (levels [1]–[4]) Claude Code CLI · (Intermediate and up) Ollama model guide · (Advanced and up) Rust update (when you chose “최신 버전으로 올리기” (“Update to the latest version”), or Rust does not work yet) and Railway CLI.
4. **Result record**: in the same folder as the `.bat`, it leaves `install-report-DATE.txt` (summary) and `install-log-DATE.txt` (details), and shows a **PATH check** of whether the installed tools are recognized.

**④ How administrator rights are judged**

- The kit treats it as administrator rights only when the result of the Windows command `whoami /groups` has the **“running with elevated rights” mark (`S-1-16-12288`)**. Even if your account is in the Administrators group, if you **just double-clicked**, it is treated as not having administrator rights (because in that state a permission prompt appears during the install).
- **[관리자 권한으로 다시 열기]** (“Reopen with administrator rights”) in the installer window reopens the same `.bat` file with “Run as administrator” (Korean: “관리자 권한으로 실행”) and closes the current window.

---

## 10. Commands

### Commands that open the kit (in a black command window, from the folder with the `.bat`)

| Command | What it does |
|------|--------|
| `dev-one-click-setting-kit.bat` | Opens the **installer window** (same as double-clicking). If it cannot open, it continues in the black-window menu |
| `dev-one-click-setting-kit.bat --classic` | Opens the **black-window menu** without the installer window (one-time first-run guide screen → main menu) |
| `dev-one-click-setting-kit.bat --menu` | Opens the **main menu** directly, without the guide screen |
| `dev-one-click-setting-kit.bat --menu 6` | Goes **straight to that feature** without going through the main menu. Add a main-menu number·letter after it (`1`–`9`, `0`, `A`, `V`, `S`, `M`, `D`). With any other letter, the main menu appears |
| `dev-one-click-setting-kit.bat --gui-run <step> <1/2>` | **This is a command the installer window uses internally. Do not use it yourself.** The install starts right away without any questions (`<step>` = `1` `2` `3` `4` `easy` `check`; the last number `2` = upgrade) |

- With no arguments, the installer window opens; with **any other text that is not `--gui-run` · `--menu`**, the black-window menu opens, **the same as `--classic`**.
- How to open a black command window: in File Explorer, open the folder with the `.bat`, type `cmd` in the **address bar** at the top → **Enter**.

### Commands to check after installing (in a new terminal)

With this kit you only use **buttons or menu numbers**, so there are no commands to memorize. After installing, you can check in **a new terminal** that things installed well with the commands below.

```
git --version
python --version
node --version
where scoop
claude --version
```

- `claude --version` shows a result **only if you installed with levels [1]–[4]** (the Easiest recommended install does not install Claude Code CLI).
- `where scoop` shows where scoop is installed. If nothing shows, try opening a new terminal again.

**If you installed mobile ([M]) — check in a new terminal**

```
flutter --version
flutter doctor
adb version
```

- `flutter doctor`: shows how ready you are for app development, item by item. If it shows warnings, follow the [M] → [4] guide in order.
- `adb version`: checks whether adb (the phone connection tool) is installed. Use `adb devices` to check whether your phone is visible.

**First time using Git (once only)** — set your name · email (the kit only shows how; it does not save them automatically):

```
git config --global user.name  "Your Name"
git config --global user.email "your@email.com"
```

---

## 11. Changelog summary

Click each line to open it.

<details open>
<summary><b>v1.9.1 (2026-12-25) — current latest Release</b></summary>

- **Fixed — the npm step stopping partway**: the Claude Code CLI · Railway CLI installs might not run. A failed npm command could also be shown as success.
- **Fixed — programs just installed on a new PC not being found**: new PATH entries are used in the same run. Windows’ own tools (System32) always run first.
- **Fixed — versions going up although you chose “keep as is”**, and **[3] 제거** (“Remove”) in a level install installing things.
- **Fixed — upgrade result display**: updated · already latest · failed (current version kept) are shown apart. [다시 시도] (“Try again”) in the installer window repeats the run the way you chose it.
- **Fixed — stopping before the final screen when the folder name has `)`**, and the installed check treating a similarly named program as “installed”.
- **Known issues · not checked**: a real install on a new PC, an end-to-end run of [5] select install · [7] remove all in the black window, and a visual check of the changed installer window were not done. npm failures are not counted in the report’s `실패 N개`, and a failed removal is still shown as `[제거]`.

</details>

<details>
<summary><b>v1.9.0 (2026-12-10)</b></summary>

- **Added — installer window (dashboard, stage 1)**: double-clicking the file opens **an app-style window, “개발 환경 설치 도우미” (“Dev Environment Setup Helper”)**, in Edge (or Chrome if Edge is missing). With big buttons you can do the Easiest recommended install · Beginner · Intermediate · Advanced · All-in-one installs, Check install and Help, and it shows in advance how many programs are already installed. It is still a single `.bat` file (the screen · screen server · icon are stored at the end of the file). It opens only inside your PC (`127.0.0.1`), can only be reached with a key newly made for each run, and cleans up automatically when you close the window. If neither Edge nor Chrome can open it, or starting takes more than about 30 seconds, it **switches to the black-window menu automatically** ([§8-1](#8-1-using-the-installer-window-dashboard)).
- **Added — 8 tiles on the first screen**: Direct download · Custom install · Update · Remove · Mobile app dev · Dev environments by field · Install scoop · Version-select install. Pressing one opens a black window and goes **straight** into the first screen of that feature. **[검은 창 전체 메뉴 열기]** (“Open the full black-window menu”) at the very bottom opens the black-window main menu. **Not a single item of the old black-window menu was left out.**
- **Added — ways to run**: `--classic` (black-window menu) · `--menu [number]` (main menu, or straight to that feature) · `--gui-run` (for the installer window only) ([§10](#10-commands)).
- **Added — Desktop icon**: **[아이콘 만들기]** (“Make icon”) on the first screen makes a shortcut with a picture, **“개발 환경 설치 도우미”** (“Dev Environment Setup Helper”). The picture file is saved at `%LOCALAPPDATA%\DevOneClickKit\devkit.ico`.
- **Added — administrator rights button**: if you are not running with administrator rights, **[관리자 권한으로 다시 열기]** (“Reopen with administrator rights”) appears on the first screen · confirm screen · finish screen.
- **Added (for the people who build the kit)** — `tools/dashboard/`: the source files of the screen · server · icon that go into the end of the file, the tool that puts them in (`embed.py`), and the tool that makes the icon (`make_ico.py`). People who use the kit do not need these.
- **Changed — no need to click permission prompts during install**: without administrator rights, the **10 tools** that show a permission prompt (Node.js, Java 8/11/17/21, Go, Android Studio, Docker Desktop, C++ build tools, PostgreSQL) are **skipped automatically** and written in the report as `[관리자 권한 필요]` (“needs administrator rights”). If you open the kit with administrator rights, all of them install without asking. Tools that are already installed are not touched either way. [6] Update follows the same rule.
- **Changed — Easiest recommended install [A]**: the Claude Code CLI install was taken out and **scoop was added** (5 basics + scoop, 6 tools). Beginner · Intermediate · Advanced · All-in-one still install Claude Code CLI, as before.
- **Changed**: added `--accept-source-agreements` to `winget list` · `winget upgrade`, so the terms question does not appear on a PC using winget for the first time.
- **Fixed — scoop was never getting installed**: the execution policy is now changed separately only when needed (when it is `Restricted`), and after downloading and running the official installer, the kit checks **whether scoop was really created**. If it fails, the reason is left on the screen and in `install-log`. A `scoop` folder left stuck from an earlier attempt is **not deleted** but moved to `scoop.broken-DATE-TIME`. When run with administrator rights, `-RunAsAdmin` is added to the installer.
- **Fixed — winget results were read wrongly (9 places)**: winget returns “not found / failed” as a negative code, but the old check read negative numbers as “success”. Because of this, a failed install could look like a success, [9] Check install always showed [O], or PostgreSQL did not get installed.
- **Known issues · not confirmed**
  - **Not confirmed on a new PC**: the real Windows permission prompt (UAC), how SmartScreen · antivirus react when the installer window is opened for the first time (it uses a hidden PowerShell, so there is a possibility of a warning — if it is blocked, use `--classic`), the real permission prompt of [관리자 권한으로 다시 열기] (“Reopen with administrator rights”), and whether the icon really shows as a picture in the taskbar · File Explorer.
  - For the administrator-rights check, only the “not administrator” side was really tested; for the “administrator” side, only the flow was checked.
  - In the level install menu, if you choose [3] 제거 (“Remove”), tools that are not installed get **newly installed** (behavior that existed before). To remove, use [7].
  - The `실패 N개` (“N failed”) count at the top of the report does not include failures of npm tools (Railway CLI, etc.) (a problem that existed before).
  - If you install without administrator rights and **Node.js gets skipped** (on a PC that did not have it), Claude Code CLI is not installed, **with no message on the screen**, and Railway CLI shows `[실패]` (“failed”).
  - Stage 1 of the installer window has no “만들고 싶은 것으로 고르기” (“Choose by what you want to make”) card, and the 4 optional npm tools (Vercel · Supabase · Stripe · Resend) are skipped in the installer window (they can still be installed from the black-window menu).
  - If you close the window during an install, the install keeps going out of sight. If you open it again in the meantime, the same install may run twice at the same time.
- **How it was checked**: nothing was installed on this PC; the **real `.bat` file** was run with a fake winget · fake npm · fake Edge · fake user folder. In the final check before release (2026-12-10), it passed 250 tests in 5 groups · the winget name check (`RESULT: PASS`) · 14 paths containing spaces · Korean letters · `(1)` · a real browser screen (width 1280 · 375, 0 errors).

</details>

<details>
<summary><b>v1.8.1 (2026-11-20)</b></summary>

- **Fixed (important)**: replaced 2 winget names that no longer exist — `Python.Python.3` → `Python.Python.3.13`, `PHP.PHP` → `PHP.PHP.8.4`. These two names are no longer in the winget repository (looked up 2026-11-20), so **Python 3 (levels [1]–[4] · [A] · item 2 of [5] · the default of [V] · [D] Data/AI) and PHP (item 16 of [5] · All-in-one) ended as `[실패]` (“failed”)**. The remove and update lists were fixed too. **With a v1.8.0 or older file, these items may fail** (get the file with Option A in [§4](#4-how-to-download)).
- **Added**: `tools/check-winget-ids.ps1` — a check tool that installs nothing and only **looks up whether** every winget name · download address · npm package used in the `.bat` **still exists** (for maintainers · [§17](#17-build--test--release)).
- **Fixed**: fixed a display error where, after an install finished, the screen showed 2 lines of `연산자 빠짐` (“operator missing”) and the time taken always showed `0분 0초` (“0 min 0 sec”) (the time calculation formula was fixed). This error was unrelated to the install result, and **files from v1.8.0 or older still show it** ([§19](#19-troubleshooting)).
- **Docs**: the Korean/English README was fully checked against the code and real lookup results — corrected download instructions, a per-tool license table (based on the looked-up values), notes on hidden test-only variables, and a cleaned-up list of known issues.
- **Not confirmed**: a **real full install on a new PC** (especially `php -v` for PHP 8.4, and Docker · PostgreSQL · C++ build tools · Android Studio) could not be confirmed. The install call shape and screen flow were tested on 12 paths with a fake winget.
- **Known issue (not fixed yet)**: the `실패 N개` (“N failed”) number at the top of the install result report **does not include failures of tools installed with npm (Railway CLI, etc.).** A failed tool is shown correctly as `[실패]` (“failed”) in the list further down the report, so **use the list to check** ([§19](#19-troubleshooting)).

</details>

<details>
<summary><b>v1.8.0 (2026-11-15)</b></summary>

- **Added**: main menu **[D] Dev environments by field** — Web / Desktop apps / Mobile (→[M]) / Data·AI·Server / Markdown viewer. For each field you choose only one of two: `[기본]` (“Basic”) or `[전부]` (“Everything”).
- **Added**: **Markdown viewers** — pick and install Obsidian · MarkText · Zettlr **one at a time**. Typora is paid, so only its official page opens; for VS Code, only how to preview is explained.
- **Added**: a selection screen with **Up/Down arrows + Enter (or a number)** (new menus only). If the arrows cannot be used, it switches to number input automatically, and you can also force number-only input with the environment variable `KIT_NO_ARROW=1`.
- **Added**: **C++ build tools** (Visual Studio Build Tools, with the C++ components selected) in Desktop apps [기본] (“Basic”). They are required to build programs with Rust.
- **Added**: **Docker Desktop · PostgreSQL** (Data/AI/Server [전부] (“Everything”)) — warning and consent screens before installing. The PostgreSQL password is typed in hidden on the screen and is not saved in the kit's log or report; after installing, cautions and troubleshooting are shown.
- **Added**: accounts that are not in the Administrators group skip only the tools that need administrator rights (C++ build tools · Docker · PostgreSQL), and are told why.
- **Added**: C++ build tools · Docker · PostgreSQL · Obsidian · MarkText · Zettlr items in [9] Check install.
- **Added**: **real check of install success** ([D] · Markdown viewers): even when winget says it succeeded, the kit checks once more that it was really installed, and if it cannot confirm, it does not count it as a success and shows `[확인실패]` (“verification failed”).
- **Added**: Obsidian · MarkText · Zettlr · Docker Desktop · PostgreSQL · C++ build tools were added to [6] Update · [7] Remove · [8] Direct download. Removing PostgreSQL lets you **choose yourself whether to keep or delete the data**, and the delete option asks once more.
- **Changed**: after Rust is installed via Advanced · All-in-one · [5]-14, if the C++ build tools are missing, a **one-line note** is shown (the install list stays the same).
- **Note**: the install lists and behavior of the existing levels [1]–[4] · [A] · [M] did not change. Installing Docker · PostgreSQL · C++ build tools with the real winget was not tested (they are installed system-wide); only the install call shape and screen flow were checked with a fake winget.

</details>

<details>
<summary><b>v1.7.1 (2026-11-14)</b></summary>

- **Fixed**: places where an install **failed but was shown as a red `[건너뜀]` (“skipped”)** (winget · npm · Claude Code CLI) now all show **`[실패]` (“failed”)**. The report was already recording them as `[실패]` (“failed”), so the screen and the report disagreed and caused confusion.
- **Fixed**: in **every input prompt (35 places)**, including the main menu, remove and version select, pressing just Enter without typing anything **repeated the previous choice** — fixed (e.g. Enter at the main menu ran the last menu again; in single remove, the same tool was removed again).
- **Fixed**: added **number input validation** to [5] Custom install and [M] pick items (digits and commas only, within range). Fixed: special characters froze the window; a number that does not exist showed "설치 완료" (“install complete”); in [7] single remove, a number that does not exist showed "제거 완료" (“remove complete”). The message that said only "설치가 완료되었습니다" (“The install is complete”) when everything had failed was also cleaned up.
- **Changed**: **19 yes/no questions can now also be answered with numbers** (`1`=yes / `2`=no). The old `y`/`n` still work. Remove/delete questions **say in their wording what will run**, like `1=삭제 / 2=취소` (“1=Delete / 2=Cancel”), and pressing just Enter does not run them.
- **Changed**: the main menu and first-screen wording was made into **plain words** (fewer terms like `winget` · `패키지 매니저` (“package manager”); a `[M]` mobile note was added to the first screen). On the finish screen, "강사에게 전달" (“send to your instructor”) was changed to **"강사 또는 도와주는 분께"** (“to your instructor or someone who helps you”), so people using it alone also understand it.
- **Note**: the install lists and install behavior did not change (only wording and input method changed).

</details>

<details>
<summary>v1.7.0 (2026-11-14)</summary>

- **Added**: main menu **[M] Mobile app dev** — installs Git · Flutter · **Android Studio** · **adb** · (optional) **scrcpy** in one go. `[1] 모바일 기본` (“Mobile basic”) / `[2] 기본 + scrcpy` (“Basic + scrcpy”) / `[3] 골라서` (“Pick items”) / `[4] 설치 후 할 일 안내` (“After-install to-do guide”). Also added to [5] Custom install as items 28–30.
- **Added**: a **virtualization check** before installing (guidance only, it does not block the install) and **step-by-step guidance** after installing (first Android Studio launch · license agreement · `flutter doctor` · USB debugging on the phone). Environment variables are not set; guidance only.
- **Added**: Android Studio · adb · scrcpy and an optional **`flutter doctor` summary** in [9] Check install. The new tools were also added to [6] Update · [7] Remove · [8] Direct download.
- **Note**: iOS apps cannot be built on Windows (a Mac is needed). The install lists of the existing levels [1]–[4] · [A] did not change.

</details>

<details>
<summary>v1.6.3 (2026-11-14)</summary>

- **Fixed**: **Flutter install always failed** — winget has no Flutter package (`Google.FlutterSDK`), so Advanced · All-in-one · [5] item 12 failed every time (including the 5-second retry). Now the kit downloads stable from Flutter's official repository (git), checks it up to the first run, and then honestly shows success/failure.
- **Changed**: **only 1** Flutter path is added to the user PATH automatically (no duplicates · existing values kept). [7] Remove deletes only the location the kit installed and also cleans up the PATH entry. Flutter does not need Java, so if you pick Flutter in [5], it checks for **Git** first instead of Java.
- **Safety measures**: never overwrites or deletes a folder that already exists at the install location · includes a setting that prevents Windows long-path (260 characters) errors.

</details>

<details>
<summary>v1.6.2 (2026-09-08)</summary>

- Docs only: added sections on environment variables · build/test/release · operational notes (no change to install behavior).

</details>

<details>
<summary>v1.6.1 (2026-07-22)</summary>

- **Changed**: **scoop automatically included in the Beginner [1]–[4] installs**. When you pick a level install, scoop is installed with it (after the Y confirmation when the level starts). Standalone [S] install is kept too. Counts updated (Beginner 6 · Intermediate 12 · Advanced 17 · All-in-one 19).
- **Note**: in this version, the [A] recommended install did not include scoop (included from v1.9.0).

</details>

<details>
<summary>v1.6.0 (2026-07-22)</summary>

- **Added**: **[S] Install scoop** menu item — a package manager for development. It is not in winget, so it is installed with the official install script (get.scoop.sh), with **consent before running (Y/N)**. Also added to [9] Check install.
- **Fixed (critical)**: **bug where [5] Custom install installed none of the selected items** — the `!SEL:,= !` (delayed expansion) loop misbehaved in cmd, running only once. Corrected to `%SEL:,= %` + restored the preview `%n`→`%%n` (levels [1]–[4] were not affected).
- **Security**: scoop is this kit's first path that runs a remote script — official source (HTTPS) only, no signature verification, user consent required.

</details>

<details>
<summary>v1.5.1 (2026-07-22)</summary>

- **Fixed**: fixed problems that appeared when the GitHub ZIP was downloaded and run on another PC — ① the window closed right after launching (kept the `.bat` line endings (CRLF) with `.gitattributes`) ② a parsing bug where the pre-check wrongly judged a normal Windows as an “오래된 버전” (“old version”) and oddly printed only “winget 수동 설치” (“install winget manually”) (cleaned up 28 display parentheses inside `if`/`for` blocks — install logic unchanged)
- **More robust winget detection**: for cases where winget is installed but was not detected — on failure, adds the WindowsApps path to the session PATH and retries (handles App execution alias OFF · missing PATH)
- **Better guidance**: when winget is missing, a **3-step fix guide** ([8] Direct download as a workaround / install “App Installer” (Korean: “앱 설치 관리자”) / turn on the “App execution aliases” (Korean: “앱 실행 별칭”))

</details>

<details>
<summary>v1.5.0 (2026-07-22)</summary>

- **Fixed**: install results are shown honestly (fake “완료” (“done”) removed), disk free-space check per level, Cursor shown first in [8], accurate elapsed-time calculation
- **Added**: in [5] Custom install, **Enter = recommended basic pack** + **name preview of the selected tools**, **[V] Version-select install** (Python 3.11–13 / Java 8·11·17·21 LTS / Ruby 3.2·3.3), version coverage matched across install/update/remove
- **UX**: [5] menu readability reorganized (groups merged · aligned)
- **Encoding**: the switch to UTF-8 (chcp 65001) was **reverted** because of a cmd.exe parser bug; the verified **CP949 is kept** (works normally on Korean Windows)

</details>

<details>
<summary>v1.4.0 (2026-06-17)</summary>

- Wider install scope (uv, etc.), clearer stable (LTS) baseline, added [A] recommended install · first-run guidance · colored result display. Standalone apps (Cursor, etc.) moved to [8] Direct download.

</details>

<details>
<summary>v1.3.0 / v1.2.0 / v1.1.0 (2026-04–06)</summary>

- Regression bug fixes, new Direct download menu ([8]), Git LFS · Stripe CLI added, stabilization such as disk check · retry · elapsed-time display.

</details>

<details>
<summary>v1.0.0 (2026-04-20)</summary>

- First release: winget-based one-click install, 4 levels, 2 kinds of install reports, remove/check menus.

</details>

> Full change history: [CHANGELOG.md](./CHANGELOG.md)

---

## 12. File / document locations

All documents are in the **project's top-level folder**.

```
dev-one-click-setting-kit.bat   ← main executable (this is all you need · the installer window is inside it too)
README.md / README.html          ← Korean guide (same content)
README_EN.md / README_EN.html    ← English guide (same content)
처음_쓰는_분을_위한_설명서.html  ← Very easy guide for first-time users (Korean only · download and double-click to open in a browser)
CHANGELOG.md                     ← change history by version
LICENSE                          ← license (Apache License 2.0)
NOTICE                           ← copyright and third-party (installed tools) notice
.gitattributes                   ← setting that keeps the .bat line endings (CRLF) (do not delete · §17)
.gitignore                       ← setting that keeps install result files etc. out of the repository
tools/check-winget-ids.ps1       ← check tool for maintainers (only looks things up, installs nothing · regular users don't need it)
tools/dashboard/                 ← for the kit's makers: installer window source (regular users don't need it · table below)
PRD/                             ← 5 early planning documents (for reference · may differ from the current implementation — e.g. old winget names remain)
```

**`tools/dashboard/` — installer window source (for the kit's makers)**

| File | What it is | Where it goes inside the `.bat` |
|------|------|:----------------------:|
| `dashboard.html` | The installer window screen | `::HT:` lines |
| `dash_server.ps1` | The small screen server that runs only inside your PC (`127.0.0.1`) | `::DB:` lines |
| `icon_mark.svg` | The original icon drawing | - |
| `icon16.png` \~ `icon256.png` | The drawing above, drawn at sizes 16 · 32 · 48 · 64 · 256 | - |
| `make_ico.py` | Makes `devkit.ico` · `devkit_ico.b64` from the five PNGs | - |
| `devkit.ico` · `devkit_ico.b64` | The icon file and its text form (base64) | `::IC:` lines |
| `embed.py` | Puts the sources above back at the very end of the `.bat` | - |
| `README.md` | Description of this folder | - |

**Files · folders the kit creates while running**

| Name | Location | When it appears | OK to delete? |
|------|------|------------|------------|
| `install-report-DATE.txt` (summary) | Same folder as the `.bat` | When an install finishes | Yes |
| `install-log-DATE.txt` (detail) | Same folder as the `.bat` | When the kit runs from the black-window menu · the installer window's install/check · the 8 tiles | Yes |
| `devkit-dash-RANDOMNUMBER` (folder) | `%TEMP%` | When the installer window opens | Deleted automatically when you close the window |
| `kit-scoop-RANDOMCHARS` (folder) | `%TEMP%` | While scoop is being installed | Deleted automatically when it finishes |
| `devkit_intro_seen` | `%LOCALAPPDATA%` | After you see the black window's first-run notice | Yes (if you delete it, the first-run notice shows again) |
| `DevOneClickKit\devkit.ico` | `%LOCALAPPDATA%` | When you press [아이콘 만들기] (“Make icon”) in the installer window | Yes (delete the shortcut too) |
| `개발 환경 설치 도우미` (“Dev Environment Setup Helper”) (shortcut) | Desktop | When you press [아이콘 만들기] (“Make icon”) in the installer window | Yes (the original `.bat` stays as it is) |
| `scoop.broken-DATE-TIME` (folder) | Next to the scoop folder (usually `%USERPROFILE%`) | Only when, during a scoop install, there was a `scoop` folder left from an earlier install that had stopped | The kit does not delete it. Delete it yourself if you don't need it |
| `develop\flutter` (folder) | `%USERPROFILE%` | Flutter install | Delete it with [7] Remove |

> - The date is **8 digits, year-month-day**, like `20261210`. **If you run the kit again on the same day, that day's files are written anew** (the earlier content is erased). `install-log` is rewritten every time the kit runs again (including the installer window's **[잘 깔렸는지 확인]** (“Check that it installed properly”) · the 8 tiles), and `install-report` is rewritten when an install finishes again. If you want to keep them, **copy them under a different name**.
> - The result files are listed in `.gitignore`, so they are not uploaded to the repository.

---

## 13. Workflow

**Installer window (default) flow**

```
Double-click
  → Black window: "대시보드 창을 여는 중입니다" ("Opening the dashboard window")
  → (ready within about 30 seconds) installer window opens · black window closes
       └ (could not get ready) "대시보드를 열지 못해 예전 방식[검은 창]으로 엽니다" ("Could not open the dashboard, so opening the old way [black window]") → black-window flow below
  → ① Choose: Easiest recommended install / 4 level cards / 8 tiles (→ the matching black-window function)
  → ② Confirm: list to install · what to do with programs already there (leave as is / update to latest) · warnings (admin · space · internet · winget)
  → ③ Install: the same .bat runs in a hidden window (--gui-run) → progress bar · status per program
  → ④ Done: result numbers · fix what failed (retry · get it directly · copy help-request text) · what to do next
  → Close the window → screen server · temporary folder cleaned up automatically
```

**Black-window menu flow**

```
Run with --classic / the installer window does not open
  → First-run welcome notice (first time only)
  → Choose a number/letter in the main menu
  → [Pre-check] Windows version · winget · whether you have administrator rights · package-list update · internet · disk · detect existing installs
  → Install tools (dependency order: Git → Python·Node → pnpm·Bun → Java → Flutter …)
      · Without administrator rights, the 10 tools that show a Windows permission prompt (UAC) are skipped
      · If already present: choose skip/upgrade
      · On failure: one automatic retry after 5 seconds → if it still fails, shown as [실패] ("failed") ([8] Direct download guide)
  → Automatic setup after install (Git line endings, pip upgrade, Claude Code CLI for level installs, etc.)
  → Save 2 reports + print PATH check
  → "새 터미널을 열어 시작하세요" ("Open a new terminal to start") notice → back to the main menu
```

**Mobile ([M]) flow**

```
M → 1 Mobile basic / 2 Basic+scrcpy / 3 Pick items / 4 Guide only
  → [Pre-check] disk about 10GB · virtualization (information only, does not block the install)
  → Install in this order: Git → Flutter → Android Studio (needs administrator rights) → adb → (scrcpy)
  → After-install to-do guide (done by you): first Android Studio launch → accept licenses → flutter doctor → USB debugging on the phone
```

---

## 14. Architecture

**What is inside the single file**

```
dev-one-click-setting-kit.bat   (one file · Korean Windows character set CP949 · line endings CRLF)
├─ Batch command part ..... black-window menu · pre-check · install · report (install engine)
├─ ::PS: lines ............ [D]'s arrow-key selection screen (PowerShell)
├─ ::PG: lines ............ PostgreSQL password entry · install (PowerShell)
├─ ::SC: lines ............ scoop install runner (PowerShell)
├─ ::DB: lines ............ the installer window's screen server (PowerShell)
├─ ::HT: lines ............ the installer window screen (HTML · CSS · JavaScript)
└─ ::IC: lines ............ shortcut icon drawing (.ico turned into text)
```

- Lines that start with `::` are **lines that do not run** in a batch file. When needed, the kit picks out only those lines, then runs them with PowerShell or sends them out as the screen. It **does not create separate files for them.**
- The installer window screen (`::HT:`) is converted and stored **using only English characters (ASCII)** (Korean is written in a form like `&#x...;`, and the browser shows it as Korean again). This is because cmd has a problem: if there is a very long line containing Korean (over 512 bytes), finding `goto` names stops working (confirmed by actual testing).

**Connections at run time**

```
[User] ─double-click→ [.bat] ─hidden PowerShell→ [screen server · 127.0.0.1:random port]
                                                            ▲  │  (key · Host check)
                                   screen · button requests │  ▼
                                   [Edge/Chrome app window · temporary settings folder]
   screen server ─install/check→ [.bat --gui-run (hidden window)] → winget · npm · scoop · git
   screen server ─8 tiles/full menu→ [.bat --menu number (visible black window)]
   screen server ─reopen with administrator rights→ [.bat (administrator rights) → new installer window] · the current window closes
```

**Structure of the install engine (batch part)**

- Menu → `:PRE_CHECK` (pre-check) → `:INSTALL` / `:NPM_INSTALL` (install · retry) → `:POST_*` (setup after install) → `:MAKE_REPORTS` (reports) → `:PATH_CHECK` (verification).
- **Administrator checks**: `:IS_ELEVATED` (whether the window has elevated rights) · `:IS_ADMIN_TOOL` (whether it is one of the 10 tools that show a Windows permission prompt).
- **2 exception install paths**: **scoop**, which is not in winget (`:INSTALL_SCOOP` → `:SCOOP_RUN` → the `::SC:` runner), and **Flutter** (`:INSTALL_FLUTTER`, git from the official repository). If they fail, the kit honestly shows `[실패]` (“failed”).
- **Installer window link**: `:DASH_TRY` (starts the installer window · falls back to the black window on failure) · `:GUI_RUN` (the no-questions run that the installer window calls).
- **Mobile menu**: `:DO_MOBILE` (choice) → pre-check → `:INSTALL_MOBILE` → `:POST_MOBILE` (guide). It is a **separate flow that does not mix with** levels [1]\~[4].
- **Input handling**: every input box clears its value right before the question, so **pressing only Enter never repeats the previous choice**. Numbers in [5]·[M]-3·[7] are used **only after they are checked** (special characters and out-of-range numbers are rejected).
- **winget result check**: the kit treats it as success only when the number winget returns is exactly `0` (`"!errorlevel!"=="0"`). This is because winget reports failures as negative numbers.
- **Portability**: it is based on `%~dp0`, so it works even if you change the file's location or name (but the Desktop shortcut has to be made again).
- **Encoding**: CP949 (for Korean Windows). On English Windows, the black-window menu text may look garbled (known limitation — [§19](#19-troubleshooting)).

---

## 15. Security / data flow

**Administrator rights**

- The kit runs **without administrator rights**. In that case it **skips** the 10 tools that show a Windows permission prompt (UAC) during install (Node.js · Java 8/11/17/21 · Go · Android Studio · Docker Desktop · C++ build tools · PostgreSQL). This is to stop the install from freezing while it waits on a permission prompt that nobody sees.
- If you **run it as administrator** (right-click → “Run as administrator” (“관리자 권한으로 실행”), or the installer window's [관리자 권한으로 다시 열기] (“Reopen with administrator rights”)), it installs **without asking**, including the 10 tools. In this case the installers install programs for the whole PC, so use it **on a PC you trust, after checking that it is the original file**.
- The kit **does not press the Windows permission prompt for you, and it cannot.**

**Security of the installer window (dashboard)**

- **Only inside your PC**: the screen server opens only on the address `127.0.0.1` (it cannot be reached from outside the same PC). The port number is picked at random between 20000 and 60000.
- **A new key every run**: a freshly made random key (16 bytes = 32 hexadecimal digits) is added to the window address every time. If the key is different, or the address's Host is not `127.0.0.1:PORT`, the request is **refused (403)**.
- **Content Security Policy (CSP)**: only scripts inside the screen that carry a freshly made value (nonce) can run, and the screen **does not load fonts · images · scripts from the outside internet** (`default-src 'none'`). The screen is not saved (cached).
- **Does only fixed jobs**: the only requests the screen server accepts are **6 install types** (`1` `2` `3` `4` `easy` `check`), **8 black-window openers** (`5` `6` `7` `8` `V` `S` `M` `D`) plus the full menu, **open** (`https://` addresses · install record folder · most recent report · VS Code), **reopen with administrator rights**, and **make shortcut**. Any other value is refused, and **there is no path for running arbitrary commands.**
- **Separate from your usual browser**: the installer window uses a **temporary browser settings folder** just for the kit, so it does not mix with your usual browser's history · cookies · logins. The folder is deleted when you close the window.
- **Hidden PowerShell**: the screen server runs without a window, using `-ExecutionPolicy Bypass` (applies to this run only — it does not change the PC's execution policy setting). Because of this approach, **antivirus software may show a warning** (Windows Defender on the PC used for testing did not block it, but other antivirus programs could not be checked). If it is blocked, use the black-window menu with `--classic`.

**Install sources**

- **Official source only (winget)**: every winget install uses `--source winget` (the official repository run by Microsoft). winget **checks the installer's hash (fingerprint) against the repository record** (whether each installer's developer signature is checked differs from tool to tool).
- **Remote script exception — scoop (1 case)**: scoop is not in winget, so the kit downloads the official installer (`https://get.scoop.sh`, HTTPS · TLS 1.2) to `%TEMP%\kit-scoop-RANDOMCHARS\install.ps1` and runs it. It runs only when you choose **levels [1]\~[4] · Easiest recommended install · [S]** and confirm the start. Unlike winget, **there is no signature check**; only the official source is used. If it does not finish within 10 minutes, it stops, saves the text the installer printed to `install-log`, and then deletes the temporary file. If the kit is running as administrator, it adds `-RunAsAdmin`.
- **Setting the scoop step changes**: **only when** the current PowerShell execution policy is **`Restricted`**, it changes the current-user scope to **`RemoteSigned`** (the value scoop requires). If it is already another value, the kit leaves it alone. How to undo: [§16](#16-environment-variables).
- **Flutter exception — git repository (1 case)**: Flutter is not in winget, so the kit downloads the official repository (`https://github.com/flutter/flutter.git`, HTTPS, stable) with git. The downloaded Flutter tool **downloads the Dart SDK from Google servers the first time it runs** (no signature check, official source only). It is installed inside your user folder, so administrator rights are not needed.
- **The mobile tools (Android Studio · adb · scrcpy) and [D]'s tools (Obsidian · MarkText · Zettlr · C++ build tools · Docker Desktop · PostgreSQL) all go through winget**. However, the C++ build tools use `--override` to choose the install components, and PostgreSQL uses `--override` to pass the password. **You accept the Android SDK license yourself** (the kit does not accept it for you).
- **What is installed with npm**: the Claude Code CLI (levels [1]\~[4]), the Railway CLI (Advanced · All-in-one), and the npm tools you pick in the black window (Vercel CLI, etc.) come **from the npm registry, not winget** (npm's own package-integrity check applies).

**Passwords · input**

- **PostgreSQL password handling**: the password is taken in a PowerShell input box **without showing it on screen** and passed straight to the installer (winget). **It is not left in the batch file, the kit log, the report, or on screen.** However, the installer may keep it in its own records, and at the moment of installing, other programs on the same PC can see it on the command line. So **do not use a password you use anywhere else.** Only letters and digits are allowed, because special characters break the install command.
- **Hidden test variable — be careful**: if the environment variable `KIT_TEST_PGPW` is set, the kit uses that value without showing the password input screen (for the kit developer's automated tests). **In normal use it should not be set**, and do not put a real password in it. Details and how to check: [§16](#16-environment-variables).
- **Minimal, checked input**: in the black window you type **only menu numbers**. Numbers in [5]·[M] allow only digits · commas · ranges, and any other input is rejected.

**Where does my information go?**

- **The kit sends no data to any server.** The only network actions the kit itself performs are ① a `ping` to check the internet connection (8.8.8.8 — black-window pre-check, the installer window's first screen) ② calling winget · npm ③ downloading the official scoop installer (`get.scoop.sh`) ④ downloading the official Flutter repository (`github.com/flutter/flutter`) ⑤ opening an official download page in your default browser when you press a button. All of them are official sources. Any other connection (Dart SDK · Android SDK, etc.) is made by the installed tools themselves.
- **Installed tools' own traffic**: installed tools (e.g. Flutter · Android Studio · VS Code) may each send **usage statistics or check for updates**. This follows each tool's settings and terms, not the kit.
- **What the report (`install-report`) contains**: only the PC name (COMPUTERNAME) and install results. User names and passwords are not included.
- **What the detailed log (`install-log`) contains**: along with each tool's progress results, it may contain **folder paths that include your user name**, such as text the scoop installer printed or the path of a moved folder. Read it once before sending it to anyone.
- **Help-request text (installer window)**: [도움 요청 글 복사] (“Copy help-request text”) **only copies it to the clipboard**. You decide where to paste it (contents: [§8-1](#8-1-using-the-installer-window-dashboard) ⑥).
- **Privacy**: your Git name/email are **not saved automatically; the kit only shows how to set them**.
- **No secrets**: the code/docs contain no API keys, tokens, or passwords.

---

## 16. Environment variables

**There are no environment variables you need to set.** Just download the file and run it. (It does not use a settings file like `.env` either.)

**Optional (advanced):** on a PC where the arrow selection screen looks wrong, set the environment variable `KIT_NO_ARROW=1` to use **number input only** (if arrows cannot be used, it also switches to number input by itself).

**Optional (advanced):** if your PostgreSQL data folder is not at the default location (`%ProgramFiles%\PostgreSQL\17\data`), write that folder in the environment variable `KIT_PG_DATA_DIR`. When removing, the kit uses this folder for its guidance and deletion. As a safety measure, it deletes the folder **only when the folder name is `data` and it contains a `PG_VERSION` file**.

**Test-only variables (do not use in normal use)** — hidden hooks the kit developer uses for automated tests. **It is normal for them not to be set.**

| Variable | What it does | Caution |
|------|--------|------|
| `KIT_PICK_KEYS` | Replaces [D]'s arrow selection screen with **pre-set key presses** (separated by commas) | While it is set, you cannot choose on screen yourself |
| `KIT_TEST_PGPW` | **Skips the PostgreSQL password input screen** and uses this value (only 8–64 letters/digits are accepted; otherwise it is ignored and the screen asks you) | Other programs on the same account can read environment variables, so **do not put a real password here** |

How to check: in a **newly opened** Command Prompt, type `set KIT_`. **If nothing is shown, that is normal.** If a value shows up, check whether you set it yourself, and if you don't need it, delete it in the environment variable editor.

> While it runs, the kit briefly creates variables that it uses **only inside its own window** (`KIT_SELF` · `KIT_GUI` · `LOG_FILE`, etc.). These disappear when the kit's window closes and are not saved to your PC settings, so they do not show up in `set KIT_` in a new Command Prompt.

**Standard Windows variables the kit only reads**

| Variable | What it is used for |
|------|------------|
| `%USERPROFILE%` | Finding the scoop install (`...\scoop\shims\scoop.cmd`), the **Flutter install location** (`...\develop\flutter`) |
| `%ProgramFiles%` · `%ProgramFiles(x86)%` | Finding where Git · Android Studio are installed (when just installed and not yet on PATH), **finding Edge · Chrome** (installer window), **checking whether the C++ build tools are installed** (the Visual Studio installer helper `vswhere`) |
| `%ProgramFiles%\nodejs` | For [D]'s npm tools (Vercel · Supabase). When Node.js was just installed and is not on PATH yet, it is added to PATH temporarily **in this window only** (not saved) |
| `%SCOOP%` | **If you already use scoop in a different folder**, that location is used first |
| `%LOCALAPPDATA%` | A marker file so the first-run notice shows only once, the **shortcut icon file** (`DevOneClickKit\devkit.ico`), **finding Edge · Chrome** (when installed in the user folder) |
| `%TEMP%` | Installer window temporary folder (`devkit-dash-*`), scoop install temporary folder (`kit-scoop-*`), temporary file for the `flutter doctor` summary — all deleted when finished |
| `%SystemDrive%` | Calculating remaining storage space in the installer window |
| `%ComSpec%` | Opening the black window (Command Prompt) from the installer window |
| `%COMPUTERNAME%` | Recording the PC name in the install report |
| `%DATE%` · `%TIME%` | Report/log file names and elapsed-time calculation |

**Settings the kit changes (all can be undone)**

| What | Value | How to undo |
|------|----|--------------|
| Git line endings | `core.autocrlf=true` | `git config --global --unset core.autocrlf` |
| Turn off npm ads | `fund=false` | `npm config delete fund` |
| Console colors | Registry `HKCU\Console\VirtualTerminalLevel=1` | Delete that registry value |
| PowerShell execution policy (when installing scoop, **only when the current value is `Restricted`**) | Current-user scope `RemoteSigned` | `Set-ExecutionPolicy Undefined -Scope CurrentUser` (but scoop may stop working) |
| User PATH (Flutter only) | **Adds 1 entry**: `%USERPROFILE%\develop\flutter\bin` | Cleaned up automatically when you remove Flutter in [7] Remove · or delete that line in the environment variable editor |
| Desktop shortcut · icon file (only when you press [아이콘 만들기] (“Make icon”)) | `개발 환경 설치 도우미` (“Dev Environment Setup Helper”) shortcut, `%LOCALAPPDATA%\DevOneClickKit\devkit.ico` | Delete the shortcut and the `DevOneClickKit` folder |

> **This kit mostly does not touch PATH.** Each installer (winget · scoop) registers itself. **The one exception is Flutter**: Flutter downloaded with git has no installer that registers PATH, so the kit adds **only the 1 path above to your user PATH** (not added if it is already there; existing entries are kept as they are).
> That is why commands don't work in the current window right after installing; they are recognized once you open **a new terminal**. (To tell Windows about the PATH change, the kit **briefly creates and immediately deletes** a user variable named `KIT_PATH_REFRESH`.)
>
> **The kit does not register Android SDK environment variables (`ANDROID_HOME`, etc.).** If you are told the SDK location cannot be found, run the `flutter config --android-sdk` command from the [M]-[4] guide once (it is Flutter's own setting, so your PC settings do not change).

---

## 17. Build · test · release

### Build — **none** for users

It is a single `.bat` file, so **there is no compile or build step.** Just run the file as you downloaded it, and that is all.
You also do not need to install development tools or package managers (npm, etc.) beforehand.

### When changing the installer window — for the kit's makers

The installer window's screen · server · icon are stored in the `::HT:` · `::DB:` · `::IC:` lines at the very end of the `.bat`. **Do not edit these lines directly**; edit the originals (`tools/dashboard/`) and then put them back in (Python needed — it is included in the kit's level installs).

1. Edit `tools/dashboard/dashboard.html` (screen) or `tools/dashboard/dash_server.ps1` (server). To change the icon, redraw the five PNG images, then run `python -I -X utf8 tools/dashboard/make_ico.py`.
2. From the project's top-level folder, run `python -I -X utf8 tools/dashboard/embed.py`. It puts the originals back at the end of the `.bat`. Running it several times gives the same result, and if nothing changed, it does not rewrite the `.bat`.

### Testing — for users (step by step)

1. Run `dev-one-click-setting-kit.bat`
2. In the installer window, **[잘 깔렸는지 확인]** (“Check that it installed properly”), or in the black-window menu, **`[9] 설치 확인`** (“Check install”) → each tool is shown as installed/not installed (`[O]`/`[X]`) with its version
3. If it says installed but the command does not work → open **a new terminal** and check again
4. If something looks wrong, check the **last line** of `install-log-DATE.txt` in the same folder

### Testing — after changing the code (for developers)

In a batch file, syntax errors show up **only while it runs**. Always actually run the parts you changed.

0. **Check first without installing (recommended):** `check-winget-ids.ps1` in the `tools` folder is a check tool that **only looks up whether** every winget name · download address · npm package used in the `.bat` **still exists**. It installs and changes nothing, and how to use it is written in the description at the top of that file. The last line of the result must be `RESULT: PASS`; if even one item shows `[MISSING]`, the result is `FAIL`. `[warn]` means only upper/lower case differs, which causes no problem for installing.
1. Copy only the modified block into a separate `.bat` and run it in `cmd` → check the branches and the output
2. Run the whole kit → enter the menu numbers one by one and check that no error messages appear
3. Use `[9] 설치 확인` (“Check install”) to check that existing features did not break
4. **Test wrong input too**: empty input (just Enter), numbers that do not exist, special characters (`&` `(` `"` `%`), very long input.
5. If you changed the installer window, open the screen at **widths of 1280 · 375** and check that no text overlaps and there are no browser console errors.

> ⚠️ **Do not just run the install flows on your own PC.** A level install runs the official scoop install file and may change the PowerShell execution policy, and `[A]` opens a browser window. When you test install/remove flows, **put fake `winget`/`npm`/`scoop` executables at the front of PATH**, and isolate them by changing `USERPROFILE` · `LOCALAPPDATA` to temporary folders. Do not push several lines of input at once; to be accurate, send them **one line at a time, after each question appears on screen** (a batch input prompt cannot reliably take many lines at once).
>
> The installer window's automated test tools (tests that run the real `.bat` with a fake winget · a fake Edge) are **not in this repository yet** (they exist only in the maker's work folder).

### Release — for maintainers

1. Run `tools\check-winget-ids.ps1` and confirm **`RESULT: PASS`** (if a winget name has disappeared, fix it before the release)
2. If you changed the installer window originals, run `embed.py` to apply them to the `.bat`
3. In `CHANGELOG.md`, change `[Unreleased]` to the new version number and organize the list of changes
4. Update the version number in the comment at the very top of the `.bat` file
5. In **the 4 guides (README.md · README_EN.md · README.html · README_EN.html)**, change the “다음 버전” (“next version”) labels to the real number, and regenerate the HTML from the md (commands below, [pandoc](https://pandoc.org) needed).
   ```
   pandoc README.md -f gfm -t html5 -s --metadata pagetitle="Dev_One-Click_Setting_Kit — 사용설명서" --metadata lang=ko -H readme-style.html -o README.html
   pandoc README_EN.md -f gfm -t html5 -s --metadata pagetitle="Dev_One-Click_Setting_Kit — User Guide" --metadata lang=en -H readme-style.html -o README_EN.html
   ```
   `readme-style.html` is a file made by copying out, unchanged, the second `<style>` block inside the `<head>` of the current HTML files (fonts · tables · dark-screen look) (it is not added to the repository).
6. Commit the changes → PR → merge into `main`
7. GitHub **Releases → Draft a new release** → set the tag → **attach `dev-one-click-setting-kit.bat` under Assets** (**do not forget this** — v1.8.0 is missing the attachment)
8. Just before attaching, check that the file is **byte-identical to the file in the repository** (CP949 · CRLF kept). **Do not move** an already published tag **to a different commit** (it would no longer match the file people downloaded earlier) — if something needs fixing, release a new version.

**Doing it with commands (GitHub CLI `gh`)** — you can do steps 6 · 7 · 8 above with commands instead of the web pages. Log in once with `gh auth login` first, and replace the `<…>` parts with the real values.

```
git push -u origin <work-branch>
gh pr create --base main --head <work-branch> --title "<title>" --body "<description>"
gh pr merge <PR-number> --merge
git switch main
git pull
gh release create v<version> dev-one-click-setting-kit.bat --target main --title "v<version> — <summary>" --notes-file <release-notes.md>
gh release view v<version>
```

- **Do not push directly to `main`** — always merge through a PR.
- If the tag does not exist yet, `gh release create` makes it from the latest state of `--target` (here `main`) and uploads the `.bat` written after it as the attachment. So run it **in a folder where you pulled the latest `main` with `git pull`**, so the uploaded `.bat` is the same as the file in the repository.
- Check that `dev-one-click-setting-kit.bat` appears on the `asset:` line of the last `gh release view` output. If it does not, attach it with `gh release upload v<version> dev-one-click-setting-kit.bat`.

> ⚠️ **Never delete the `*.bat -text` line in `.gitattributes`.**
> Without this line, when you download the ZIP from GitHub, the `.bat` line endings are changed to LF and **the window closes as soon as you run it.** (This is a problem that was actually fixed in v1.5.1.)

---

## 18. Operational notes

- **Open a new terminal after installing.** Windows that were already open are still in the before-install state and cannot find the commands.
- **Do not close the window during installation.** In the black window, if a download is cut off midway, only that tool fails (if you run it again, what is already done is skipped). If you close the installer window, the install keeps going where you cannot see it, so **do not open it again until it finishes** (the same install could run twice at the same time).
- **Running it many times is safe.** For anything already installed, the default is “건너뜀” (“Skip”) — in the installer window, “그대로 두기” (“Leave as is”).
- **Installing without administrator rights leaves out 10 tools.** In particular, **if Node.js is left out**, Claude Code CLI · npm tools are not installed either. If the result shows “관리자 권한이 필요해서 건너뜀” (“Skipped because administrator rights are needed”), reopen with administrator rights and do the same install.
- **On work · school PCs**, winget · PowerShell may be blocked by security policy → the black window may open instead of the installer window, or the install may fail. Use `[8] 직접 다운로드` (“Direct download”), and if that still does not work, ask your IT staff (it is a permissions problem that the user cannot solve).
- **Antivirus may block the `.bat` or the hidden PowerShell.** After confirming that the file came from the official repository, add it to the allow list, or use the black-window menu with `--classic`.
- **Log · report files** are created next to the `.bat` with date-based names, and **if you run it again on the same day, that day's file is written anew** ([§12](#12-file--document-locations)). You can delete them if you do not need them.
- **When you send a report · log to someone**, be aware that it contains your PC name, and the log may contain folder paths that include your user name. Passwords are not included.
- **Flutter is installed in `%USERPROFILE%\develop\flutter`.** If another folder already exists there, the kit does not overwrite it and reports a failure. Flutter's official docs recommend a location whose path has no **spaces or special characters**, and the first run takes a few minutes because it downloads the Dart SDK (hundreds of MB).
- **The mobile environment ([M]) is large.** It takes about 10GB of disk and 30\~40 minutes to install, and Android Studio **downloads more SDK parts on its first launch**. The Android emulator runs fast only when your PC's virtualization is turned on; if you connect a real phone by USB, it works without virtualization.
- **scoop is installed automatically along with the level installs and the Easiest recommended install** (it is included in the list shown before starting). If you do not want it, use [5] 선택 설치 (“Custom install”).
- **If you move the `.bat` file**, you need to make the Desktop shortcut again ([§5](#5-how-to-install)).
- **On English (non-Korean) Windows**, the black-window menu text may look garbled (known limitation).

---

## 19. Troubleshooting

**Installer window (dashboard)**

| Symptom | Cause (possible) | What to do |
|------|-------------|------|
| Instead of the installer window, you see **“대시보드를 열지 못해 예전 방식[검은 창]으로 엽니다.”** (“Could not open the dashboard, so opening the old way [black window].”) | Edge · Chrome is not installed / it was not ready within about 30 seconds / antivirus · company security policy blocks the hidden PowerShell | **You can simply keep using the black-window menu** (the install features are the same). If you want to use the installer window, check that Edge is installed, and check your antivirus history to see whether it blocked something |
| The installer window shows **“화면을 준비하지 못했어요”** (“Could not get the screen ready”) | A problem while loading the screen | Close the window and double-click the file again. If it keeps failing, use the black-window menu with `dev-one-click-setting-kit.bat --classic` ([§7](#7-how-to-run)) |
| **“연결이 끊겼어요. 창을 닫고 다시 열어 주세요.”** (“The connection was lost. Please close the window and open it again.”) | The screen server running in the background has ended or stopped | Close the window and double-click the file again |
| **“이미 다른 작업이 진행 중이에요.”** (“Another task is already in progress.”) | An install · check you started earlier is still running | Wait until it finishes, then press again |
| The first screen says **“인터넷 연결을 확인해 주세요”** (“Please check your internet connection”), but your internet works | The kit checks by sending a ping to `8.8.8.8`; on networks that block ping, such as company networks, it can look like this even when the internet works | If your internet works, you can go ahead (for the installs, winget connects directly) |
| The Desktop icon notice bar does not appear | A shortcut with the same name, **“개발 환경 설치 도우미”** (“Dev Environment Setup Helper”), already exists on the Desktop | Use that shortcut. If you moved the `.bat`, delete the shortcut and make it again ([§5](#5-how-to-install)) |
| The taskbar · window icon shows the default shape instead of the picture | Whether the icon changes in a real Edge window could not be confirmed (unconfirmed) | It has nothing to do with the install features |

**Install results**

| Symptom | Cause (possible) | What to do |
|------|-------------|------|
| **“관리자 권한 필요 · 건너뜀”** (“Administrator rights needed · skipped”), and `[관리자 권한 필요]` (“administrator rights needed”) in the report | You ran it without administrator rights, so the 10 tools that would show a Windows permission prompt (UAC) were skipped (normal behavior) | In the installer window, **[관리자 권한으로 다시 열기]** (“Reopen with administrator rights”), or right-click the file → **“Run as administrator”** (“관리자 권한으로 실행”), then do **the same install** again → only the skipped ones are installed |
| The `claude` command is not found in a new terminal | ① The Easiest recommended install does not install Claude Code CLI ② Without administrator rights, Node.js was skipped, so there is no npm (files of v1.9.0 or older skip it without any notice on screen) | ① Install a level [1]\~[4] ② Reopen with administrator rights and do the same level install |
| In Advanced · All-in-one, only Railway CLI shows `[실패]` (“failed”) | There is no Node.js (npm) (it was run without administrator rights), or an internet problem | Run it again with administrator rights, or check your internet and run it again |
| scoop `[실패]` (“failed”) — **“설치 파일을 인터넷에서 받지 못했습니다.”** (“Could not download the install file from the internet.”) | The internet connection · a security program blocks access to `get.scoop.sh` | Check your internet · security program, then run it again |
| scoop `[실패]` (“failed”) — **“scoop 설치 파일이 설치 없이 끝났습니다.”** (“The scoop install file ended without installing.”) | The official installer stopped on its own | The `[scoop]` lines in the `install-log` file contain the reason the installer left. Official guide: https://scoop.sh |
| scoop `[실패]` (“failed”) — **“10분 안에 끝나지 않아 멈췄습니다.”** (“Stopped because it did not finish within 10 minutes.”) | The internet is very slow | Check your internet and run it again |
| scoop `[실패]` (“failed”) — **“이전에 멈춘 scoop 폴더를 옮기지 못했습니다.”** (“Could not move the scoop folder left by an earlier stopped install.”) | Another program (an open File Explorer · terminal, etc.) is using that folder | Close the windows that are using that folder and run it again |
| scoop `[건너뜀]` (“skipped”) — **“scoop 폴더가 이미 있어 그대로 두었습니다.”** (“A scoop folder already exists, so it was left as is.”) | scoop itself is there, but the file used to run it (`shims\scoop.cmd`) is missing. The kit does **not delete or move** such a folder | Check with `where scoop` in a new terminal. If that does not work, see the official scoop guide (https://scoop.sh), or, if you do not need the folder, rename it yourself and install again |
| A `scoop.broken-DATE-TIME` folder appears in your user folder | The kit moved the leftovers of an earlier stopped scoop install there **instead of deleting them** | Once the new scoop works well, you do not need this folder. You may delete it yourself |
| Only Python 3 or PHP shows `[실패]` (“failed”) | An old file (v1.8.0 or older) uses names (`Python.Python.3`, `PHP.PHP`) that no longer exist in the winget repository | Get the latest file with **Option A (ZIP)** in [§4](#4-how-to-download) and run it again. If you are in a hurry, in **[V]**, **pick** `1` (3.13) **yourself** for Python, and for PHP use **[8] 직접 다운로드** (“Direct download”) |
| After the install finishes, 2 lines of `연산자 빠짐` (“Missing operator”) appear and the elapsed time shows `0분 0초` (“0 min 0 sec”) | An error in the formula that calculates the elapsed time (v1.8.0 or older) | **You can ignore it.** It does not affect whether installs are judged a success or failure. **It is fixed from v1.8.1**, so if you see this, your file is old — get the latest file from [§4](#4-how-to-download) ([§11](#11-changelog-summary)) |
| The top of the report says `실패: 0개` (“Failed: 0”), but the list below has a `[실패]` (“failed”) line | Failures of tools installed with npm (Railway CLI, etc.) are not counted in the top number — a known issue | **The `[실패]` lines in the list below are accurate.** Fix the cause, then run the kit again (tools that already succeeded are skipped) |
| PHP finished installing, but `php -v` does not work in a new terminal | PHP 8.4 is installed as a compressed file (zip), so registering the command may be late or may not happen (not confirmed with a real install) | Open a new terminal again and check → if it does not work, see the status with **[9] 설치 확인** (“Check install”), and if it still does not work, install it with **[8] 직접 다운로드** (“Direct download”) |
| In a level install you chose “[3] 제거” (“Remove”), but it installed instead | In files of v1.9.0 or older, [3] in the level menu tries to install first (fixed in v1.9.1) | To remove, use main menu **[7] 제거** (“Remove”) (the **“제거”** (“Remove”) tile in the installer window) |
| You ran it again on the same day and the `install-log` contents disappeared | On the same day the file name is the same, so the file is written anew (normal behavior) | Copy any record you want to keep under a different name |

**Black window · installing in general**

| Symptom | Cause (possible) | What to do |
|------|-------------|------|
| A blue warning window (SmartScreen) | A Windows protection feature | **[More info] → [Run anyway]** (on Korean Windows: **[추가 정보] → [실행]**) (normal) |
| `winget을 찾을 수 없습니다` (“winget cannot be found”) / “winget(앱 설치 관리자)을 찾지 못했어요” (“Could not find winget (App Installer)”) | App Installer is missing | Install **“App Installer”** (“앱 설치 관리자”) from Microsoft Store, or https://aka.ms/getwinget. If you are in a hurry, **[8] 직접 다운로드** (“Direct download”) |
| The window suddenly closes during installation | An error occurred | Check the **last line** of `install-log-DATE.txt` in the same folder |
| Only one particular tool fails to install | A temporary network · policy · winget error | It retries automatically once. If it still fails, use **[다시 시도] · [직접 받기]** (“Try again” · “Download directly”) in the installer window, or **[8] 직접 다운로드** (“Direct download”) |
| Only Flutter fails to install | No Git · network · a folder already exists at the install location | Do what the reason on screen says (install Git / rename the folder), then run it again. If it still fails, **[8] 직접 다운로드** (“Direct download”) |
| `flutter doctor` shows Android warnings/errors | Android Studio has not been launched yet · licenses not accepted · SDK location | Follow the order in **[M] → [4]**: run Android Studio once → `flutter doctor --android-licenses` → if needed, `flutter config --android-sdk` |
| In [D], the arrows do not move or the screen looks strange | On some PCs the arrow screen does not suit the type of console | You can also **press a number and then Enter** (it sometimes switches to number mode by itself). If it stays strange, set the environment variable `KIT_NO_ARROW=1` |
| C++ build tools · Docker · PostgreSQL · Android Studio · Node.js · JDK · Go were not installed | It was not run with administrator rights | Right-click the file → **“Run as administrator”** (“관리자 권한으로 실행”), then install again (the skipped tools are shown on screen) |
| `cargo build` with Rust fails (`link.exe` not found) | The C++ build tools are missing | Install them from **[D] → 데스크톱 앱 개발** (“Desktop app development”) (administrator rights needed · the PC may need a restart after installing) |
| After installing, `[확인실패]` (“verification failed”) or "실제로 확인하지 못했습니다" (“could not actually confirm”) appears | It is right after installing, so it is not in the list yet, or it was really not installed | Open **a new terminal** and check again with [9] 설치 확인 (“Check install”). If it keeps showing X, check `install-log-DATE.txt` and use [8] 직접 다운로드 (“Direct download”) |
| You forgot the PostgreSQL password | It requires editing a settings file, which is hard for beginners | If it is only for practice, delete PostgreSQL in Windows Settings → Apps, then install it again with [D] |
| The notice `1부터 30 사이의 숫자만…` (“Only numbers from 1 to 30…”) appears | In [5]·[M] you typed something other than numbers and commas, or a number outside the range | As the notice says, type **only numbers and commas**, like `1,3,6` |
| An `adb server version doesn't match` message | adb is in two places (installed by the kit + built into Android Studio) with different versions | Type `adb kill-server`, then try again |
| It does not install even as administrator | Antivirus blocks the `.bat` | Add it to the antivirus allow list, or turn off real-time protection for a moment and try again |
| **The black-window menu text looks garbled** | **English (non-Korean) Windows** | It is normal on Korean Windows. On English Windows, this is a known limitation |
| A low disk space warning | Not enough free space | Free up space and run it again (Beginner · Easiest recommended 3GB / Intermediate 4GB / Advanced 6GB / All-in-one 7GB, mobile [M] about 10GB) |

> When you report an error or ask for help: sending the installer window's **[도움 요청 글 복사]** (“Copy help-request text”), or `install-log-DATE.txt` along with it, makes the cause easier to find. **Read it once before sending** — it may contain your PC name and folder paths that include your user name (no passwords are included).

---

## 20. FAQ

**Q. I have never coded. Can I use this?**
Yes. Double-click the file and just press the big blue button **[이걸로 시작하기]** (“Start with this”) in the installer window, and a basic environment is set up. In the black-window menu, press **[A]**.

**Q. Is the installer window a website? Does my information go outside?**
No. The installer window is **a screen that opens only inside your PC** (`127.0.0.1`), and it opens only with a new key made each time you run the kit. The kit does not send your information to a server. For details, see [§15](#15-security--data-flow).

**Q. I like the old black-window menu better.**
Press **[검은 창 전체 메뉴 열기]** (“Open the full black-window menu”) at the very bottom of the installer window, or open the kit with `dev-one-click-setting-kit.bat --classic` from the start ([§7](#7-how-to-run)). Not a single item of the black-window menu has been left out.

**Q. How do I update · remove · do a custom install in the installer window?**
On the first screen, press one of the tiles under **“더 하고 싶은 일이 있나요?”** (“Anything else you want to do?”) — such as 업데이트 (“Update”) · 제거 (“Remove”) · 선택 설치 (“Custom install”) — and the black window opens and that feature starts right away.

**Q. Can I run it again?**
Yes. For anything already installed, the default is **건너뜀** (“Skip”) — in the installer window, “그대로 두기” (“Leave as is”) — so it is safe.

**Q. Do I really need administrator rights?**
No. It runs and installs most things without administrator rights. However, the **10 tools** that show a Windows permission prompt (UAC) during installation (Node.js · Java · Go · Android Studio · Docker Desktop · C++ build tools · PostgreSQL) are skipped. To install everything, **run it as administrator** ([§3](#3-programs-installed-tool-list)).

**Q. A “Do you want to allow…?” (“허용하시겠습니까?”) window appears during installation.**
It is a normal window where Windows asks for your permission. Just press **[Yes]** (“예”). This kit cannot press that window for you.

**Q. Does the Easiest recommended install also install Claude Code?**
No. The Easiest recommended install installs only the 5 basic tools and scoop. If you need **Claude Code CLI** for the terminal, install one of the levels [1]\~[4] (Node.js is needed, so running as administrator is recommended). The chat app **Claude Desktop** is downloaded from the official page with **[Claude Desktop 받기]** (“Get Claude Desktop”) on the final screen.

**Q. Can I make an icon on the Desktop?**
Yes. Press **[아이콘 만들기]** (“Make icon”) on the installer window's first screen, and a **“개발 환경 설치 도우미”** (“Dev Environment Setup Helper”) shortcut is created. Windows rules do not allow changing the look of the `.bat` file itself, so the picture is put on the shortcut.

**Q. Can I install a specific version (e.g. Python 3.11)?**
Yes. In the installer window's **“버전 선택 설치”** (“Version-select install”) tile (= black window **[V]**), you can choose stable versions only.

**Q. Can I also make mobile (Android) apps?**
Yes. In the installer window's **“모바일 앱 개발”** (“Mobile app dev”) tile (= black window **[M]**), install Flutter · Android Studio · adb in one go, then follow **설치 후 할 일** (“After-install steps”) on the screen. Android Studio needs administrator rights.

**Q. How do I answer yes/no? (black window)**
Type `1` (yes) or `2` (no). `y`/`n` also works, as before. **If you press only Enter without typing anything, nothing runs.**

**Q. Can I try making apps without a phone?**
Yes. You can test with Android Studio's **virtual phone (emulator)**. However, it is fast only when your PC's **virtualization** is turned on; if it is off, it may be slow or may not work. If you connect a real phone by USB, it works without virtualization.

**Q. I already have Flutter or Android Studio. Can I still use [M]?**
Yes. Anything already there is handled as **건너뜀** (“skipped”). However, for Flutter, **if another folder already exists** at the kit's location (`%USERPROFILE%\develop\flutter`), **the kit does not overwrite it and reports a failure.**

**Q. Can I also make iPhone (iOS) apps?**
No. Building iOS apps **needs a Mac**, so it cannot be done on Windows. This kit prepares things up to Android.

**Q. How do I remove what I installed?**
The installer window's **“제거”** (“Remove”) tile (= black window **[7] 제거** (“Remove”)) → one by one or all.

**Q. Do I really need the internet?**
Yes. winget downloads the tools from the internet.

**Q. Does it work on macOS/Linux?**
No. It is **Windows only**.

**Q. I downloaded it from Releases, but the installer window does not appear.**
The installer window is included **from v1.9.0**. **If you got v1.8.1 or older, it has no installer window** (black-window menu only). Download it again from [§4](#4-how-to-download) with **the latest Release (v1.9.0 or later)** or **Option A (ZIP)**. (The v1.8.0 Release has no `.bat` file attached.) If you have v1.9.0 and still only see the black window, Edge · Chrome could not be opened or startup was slow, so it switched to the black-window menu automatically ([§8-1](#8-1-using-the-installer-window-dashboard)).

**Q. Which versions of Python and PHP are installed?**
Python **3.13** and PHP **8.4**. Choose other Python versions (3.11/3.12) in **[V]**. For details, see [§3](#3-programs-installed-tool-list).

**Q. The install finished, but the text `연산자 빠짐` (“Missing operator”) appears. Did it fail?**
No. It is a display error in the part that calculates the elapsed time, and it has nothing to do with the install result. **It is fixed from v1.8.1**, so if you see it, your file is old. See [§19](#19-troubleshooting).

**Q. Can I trust this file and run it?**
The `.bat` is **a text file that you can open and read in Notepad** (right-click → Notepad). The `::DB:` · `::HT:` lines at the very bottom are the installer window's server and screen, and an easy-to-read original with the same content is in `tools/dashboard/`. Tools are downloaded only from official sources (winget, etc.), and the kit does not send personal information to a server (details in [§15](#15-security--data-flow)). However, this kit comes with **no warranty (AS-IS)**, so on a work or school PC, check with your security staff first.

**Q. Can I use it at work or in class? Do I have to pay?**
The kit itself is **free**, and because it is Apache 2.0, commercial use is also possible within its conditions. However, **each tool it installs has its own terms**, and some (e.g. Docker Desktop for work use at large companies, Typora) may have conditions or costs. Check [§21](#21-legal--copyright--license--commercial-use).

---

## 21. Legal / copyright / license / commercial use

> **Caution (disclaimer):** This section is **general information for reference only**, and **no legal effect is guaranteed.** Final decisions and responsibility for use · modification · redistribution · commercial use are **the user's own**. For important decisions such as commercial distribution or delivery, **consulting a lawyer or other professional is recommended**.

**At a glance (plain words)**

| What you want to do | Allowed? | What you must keep to |
|-------------|:----:|-----------|
| **Just use it** personally, at a company or at school | Allowed | Installed tools follow their own terms |
| **Modify · copy · fork** | Allowed | Put a **note that you changed it** in changed files; keep the copyright and license notices |
| **Redistribute** (including handing it out to students and using it as teaching material) | Allowed | Give a **copy of the LICENSE** with it, and do not delete the copyright/license header at the top of the `.bat` |
| **Sell it · include it in a paid service · deliver it to a company/client** | Allowed within the Apache 2.0 conditions | The installed tools' licenses are separate. **Do not make any new “warranty” promises** (this kit comes with no warranty). For deliveries that involve a contract, **legal review is recommended** |
| **Use the “SoDam AI Studio” name/logo as if it were your own product's name** | **Not allowed** | You may only **state the source truthfully**, e.g. “the original is a kit by SoDam AI Studio” |
| **Tell people** that this kit's license (Apache 2.0) **also applies to the tools it installs** | **Must not** | Each tool has its own license |
| **Present it as having an official partnership, sponsorship or endorsement** with Google, Microsoft, Anthropic, etc. | **Must not** | This kit is an independent tool |

**What you must check yourself**

- The license/terms of each installed tool — especially the **Android SDK license agreement**, **Claude Code (Anthropic terms and pricing)**, the **VS Code distribution terms**, and the **Docker Desktop subscription terms**
- The terms of the programs for which the kit **only opens the official download page** (Cursor · Claude Desktop · GitHub Desktop · LM Studio · Windsurf · Warp · Typora, etc.) — the kit does not install these programs; downloading and installing them is done by the user
- The **pricing plans and model usage policies of the AI services/APIs** you use, **external service terms** (Vercel · Supabase · Stripe, etc.), and the **license of each AI model** you download with Ollama
- The licenses of any **fonts, images, icons, audio or video** you put into your project (this kit's icon drawing follows the conditions in 7) below)
- **Personal data handling** and **app store terms** for the apps you make

**What you must not do**

- Anything marked “Not allowed / Must not” in the table above
- Posting **other people's personal data, non-public material, client information or internal documents** in this repository's documents, screenshots, issues or PRs
- **Posting reports, logs or help-request text in public places as they are** (the report may contain your PC name, and the log and help-request text may contain folder paths that include your user name)

**1) License of this kit (code/docs)**

- **Apache License 2.0** — Copyright © 2026 **SoDam AI Studio**. Full text: [LICENSE](./LICENSE) (the official Apache 2.0 text, with **only the copyright field in the appendix** filled in with “SoDam AI Studio”); copyright and third-party notice: [NOTICE](./NOTICE). The same copyright/license header is also at the top of the `.bat` file, so **the license notice goes along with it even if you distribute just that one file.** The installer window's screen, server and icon are also inside this `.bat` file, so they are under the same license.
- Permits: **free use, modification and distribution, and commercial use**.
- Conditions: when distributing, **include a copy of the license**, **give notice of changes**, and keep the copyright notices.
- Limitation: **trademark rights** are not granted (do not use the “SoDam AI Studio” name/logo without permission).
- Warranty: **no warranty (AS-IS)** — the author is not liable for any damage caused by use (Apache 2.0 §7–8).

**2) Licenses of the “third-party tools” this kit installs (important)**

- This kit **does not distribute the tools itself**. It only **downloads each tool's official installer via winget (or the official repository, official script, or npm) and installs it**.
- Each installed tool follows **its own license and terms of use**. This kit's Apache 2.0 **does not apply to the installed tools.**
- **For commercial use or redistribution**, you must **check and comply with each tool's license individually**.

The table below is **for reference**. The values are **the labels looked up on 2026-11-20 from the winget manifests (`winget show`) and npm (`npm view`)**, copied as they are, together with the version at lookup time. **They were not looked up again on 2026-12-10, when this document was edited.** **Conditions can change, so be sure to check each official license document.**

| Tool | Install method | Version at lookup | License label (as looked up) | Plain explanation · caution |
|------|----------|:----------:|--------------------|------------------|
| Git | winget | 2.56.0.4 | GPL-2.0 |  |
| Git LFS | winget | 3.8.0 | MIT License |  |
| Python 3.13 / 3.12 / 3.11 | winget | 3.13.17 / 3.12.10 / 3.11.9 | PSF-2.0 |  |
| Node.js LTS | winget | 26.13.1 | MIT |  |
| VS Code | winget | 1.146.0 | Microsoft Software License | The source is in a public repository (MIT), but **the distribution that gets installed is under Microsoft's conditions**. Check the distribution's terms |
| Windows Terminal | winget | 1.25.3131.0 | MIT |  |
| GitHub CLI | winget | 2.105.0 | MIT |  |
| PowerShell 7 | winget | 7.7.0.0 | MIT |  |
| pnpm | winget | 12.18.0 | MIT |  |
| Bun | winget | 1.4.5 | MIT |  |
| Ollama | winget | 0.40.16 | MIT | **Each AI model you download has its own separate license** |
| Java (Eclipse Temurin 21 / 17 / 11 / 8) | winget | 21.0.13.9 / 17.0.21.9 / 11.0.33.10 / 8.0.512.9 | GPL-2.0 with Classpath Exception |  |
| Go | winget | 1.27.4 | BSD-3-Clause |  |
| Rust (rustup) | winget | 1.29.3 | Apache-2.0 or MIT |  |
| Stripe CLI | winget | 1.55.13 | Apache-2.0 |  |
| Ruby (RubyInstaller + DevKit 3.3 / 3.2) | winget | 3.3.13-1 / 3.2.11-1 | BSD-3-Clause | The label is for **the installer (RubyInstaller)**. Check the license of Ruby itself separately |
| PHP 8.4 | winget | 8.4.27 | PHP License v3.01 |  |
| uv | winget | 0.13.9 | Apache-2.0 or MIT |  |
| Android Studio | winget | 2026.2.2.9 | Android Software Development Kit License Agreement | **You accept the SDK license yourself** (`flutter doctor --android-licenses`) |
| adb (Android Platform-Tools) | winget | 37.0.3 | Apache-2.0 | That is the winget label, but **also check the Android SDK terms** |
| scrcpy | winget | 5.0.1 | Apache-2.0 |  |
| Obsidian | winget | 1.15.1 | Proprietary | **Proprietary software**. Check the official terms for the conditions of use |
| MarkText | winget | 0.23.0 | MIT |  |
| Zettlr | winget | 4.10.0 | GPL-3.0 |  |
| Docker Desktop | winget | 4.99.0 | Proprietary | **Proprietary (Docker subscription service terms)**. Free for personal and learning use, but **work use at large companies may be paid** |
| PostgreSQL 17 | winget | 17.12-2 | PostgreSQL |  |
| Microsoft C++ build tools (Visual Studio Build Tools) | winget | 17.14.45 | Proprietary | When installing, you **agree to Microsoft's terms** |
| Flutter · Dart | official repository (git) | stable | BSD-3-Clause | Value checked on the official GitHub repository on 2026-11-14 (not part of this lookup) |
| scoop | official script (get.scoop.sh) | - | **Could not confirm** | Check it yourself in the official repository |
| Typora | not installed (only opens the official page) | - | Paid proprietary | **Paid proprietary software**. Check the official terms for the conditions of use (could not be checked automatically) |
| Cursor · Claude Desktop · GitHub Desktop · LM Studio · Windsurf · Warp | not installed (only opens the official download page) | - | **Not checked** | The kit **only opens the official page** and does not install them. Before downloading, check **each official terms** (including pricing and AI usage policies) |
| Claude Code CLI | npm (`@anthropic-ai/claude-code`) | - | SEE LICENSE IN README.md | **Anthropic's commercial terms** apply. When using it, check the service terms and pricing |
| Vercel CLI | npm (`vercel`) | - | Apache-2.0 |  |
| Supabase CLI | npm (`supabase`) | - | MIT |  |
| Stripe SDK | npm (`stripe`) | - | MIT |  |
| Resend SDK | npm (`resend`) | - | MIT |  |
| Railway CLI | npm (`@railway/cli`) | - | ISC |  |
| Clerk | npm (`@clerk/clerk-sdk-node`) | - | MIT |  |
| Prisma | npm (`prisma`) | - | Apache-2.0 |  |
| Uploadthing | npm (`uploadthing`) | - | MIT |  |

> **Check status (looked up 2026-11-20 · not looked up again on 2026-12-10):** In the table, the `winget` rows are **the license labels in the winget manifests**, and the `npm` rows are **the results of `npm view <package> license`**. These labels are **values written by the package publishers**, so they do not replace the full actual terms, and **they may change when the version changes.** **Not looked up** — scoop; Flutter · Dart (the label checked on the official GitHub repository on 2026-11-14 is kept); Typora and the programs for which the kit only opens the official page (not installed); the Claude Code CLI (its npm label is “SEE LICENSE IN README.md”, so check Anthropic's terms directly). Before installing or distributing, **check each official document directly**.

**Browser used by the installer window**

- The installer window only opens Microsoft Edge (or Google Chrome if Edge is not there) that is **already installed** on your PC, as an app-style window. It **does not install or distribute** a browser. Use of the browser follows each browser's terms.

**3) Trademarks and affiliation**

- The **names and logos** of Android · Google · Google Chrome · Flutter · Git · Python · Node.js · Visual Studio Code · Microsoft · Microsoft Edge · Windows · Visual Studio · Docker · PostgreSQL · Obsidian · Typora · Cursor · Rust · Claude (Anthropic), etc. are **trademarks of their respective owners**. This kit is an **independent tool with no affiliation, sponsorship or endorsement relationship** with those companies or projects. These names are used in this document and on screen **only to tell you what is installed or opened**.
- The “SoDam AI Studio” name/logo is not licensed for use under Apache 2.0 (no trademark rights granted).

**4) Checklist for commercial use**

- To **distribute this kit at a company or in a class**: include a copy of the LICENSE · give notice of changes · keep the copyright notices (Apache 2.0).
- To **use tools installed with the kit for commercial product development**: check **each tool's terms** in the table above (especially Android SDK · Claude Code · the VS Code distribution · Docker Desktop).
- The copyright and license of **the apps/results you make** are the maker's responsibility. For **AI-generated code**, check the terms of the AI service you used (ownership, usage restrictions).
- **App store distribution** (Google Play, etc.) follows each store's developer terms. iOS (App Store) requires **a Mac and the Apple developer terms**.
- If you make an app that handles personal data, review the **laws on personal data protection** separately (in Korea: the Personal Information Protection Act).

**5) Notes on use**

- winget installs are downloaded from the **official winget repository**. The exceptions are scoop (official script) · Flutter (official repository) · npm tools (npm registry), described in [§15](#15-security--data-flow). The kit does not send user data outside.
- Responsibility for the final installation and use rests with **the user**.

**6) Notice of AI-assisted authoring**

- Parts of this repository's code, documents and icon drawing were **written or edited with the help of an AI tool (Anthropic Claude)** (many commits carry a co-author mark).
- The **copyright ownership and scope of protection of AI-made output, and the possibility that it resembles existing works**, may be interpreted differently by country and case, so **legal/expert review is needed**.
- The same applies to **your own output** made by AI coding with this kit. **Before publishing, selling or delivering it, check the copyright, sources, whether commercial use is allowed, and the possibility of infringing similar works yourself.**

**7) External material, images and fonts in this repository**

- **Icon drawing**: the icon of the Desktop shortcut and the installer window (`icon_mark.svg` · `icon16~256.png` · `devkit.ico` in `tools/dashboard/`, and the `::IC:` lines inside the `.bat`) was **newly drawn for this project**; no external icon sets or other people's drawings were used. The same **Apache 2.0** as the repository's other files applies.
- **Fonts**: the installer window only calls, by name, fonts **that come built into Windows** (Segoe UI, Malgun Gothic). It **does not include or distribute** font files. It does not download fonts from the internet either.
- Other than that, **no photos, audio, video, sample accounts or customer data are included** (checked 2026-12-10; no dependency files). Email addresses in the docs, such as `your@email.com`, are **fictional examples**.
- When editing the documents, do not add **other people's works, screenshots (that show a PC name, user name or path), personal data, or non-public material**.
- The `PRD/` folder holds **early planning documents**. They were generated with an AI tool and may differ from the current implementation. The same license (Apache 2.0) as the repository's other files applies.

**8) When you send changes or suggestions**

- Changes or suggestions you send to this repository are **treated as provided under the Apache 2.0 terms unless otherwise agreed** (Apache 2.0 §5).

**9) Items needing legal/expert review**

- The scope of liability and the warranty wording when this kit is included in **contract-bound deliveries or paid services**
- Copyright ownership and scope of protection of **AI-assisted output** (code · documents · icon drawing)
- The **commercial-use conditions** of the installed tools (especially Android SDK, Claude Code, the VS Code distribution, Docker Desktop, Ollama models)
- Apps and services that handle **personal data** (in Korea: the Personal Information Protection Act), and each country's laws for **overseas distribution**

---

<sub>Made by: SoDam AI Studio · License: Apache License 2.0 · Windows only</sub>
