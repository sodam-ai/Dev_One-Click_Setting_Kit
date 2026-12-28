# Dev_One-Click_Setting_Kit — One-Click Vibe-Coding Setup Kit

> A tool that automatically installs the developer tools you need to start coding with AI (“vibe coding”) on a Windows PC — with **one double-click of a single file**.
> When you double-click it, **an app-like window called “개발 환경 설치 도우미” (“Dev Environment Setup Helper”)** opens. If this is your first time, you only need to press **one big blue button**.
> **Even people who are new to computers and AI** can just follow along.

### ⬇️ [Download the setup file — click to download it right away](https://github.com/sodam-ai/Dev_One-Click_Setting_Kit/releases/latest/download/dev-one-click-setting-kit.bat)

**About the diagrams:** the flow diagrams here are written in **Mermaid**. Viewers that support Mermaid, such as GitHub, show them as pictures; other programs show them as text (code). If you see text, read the explanation or table under the diagram — it says the same thing. The kit's on-screen text is in Korean; this guide quotes it and adds the English meaning.

**Diagram: the first use**

Download the file, run it, press two buttons, and the installation starts.

```mermaid
flowchart LR
    A["① Download the setup file"] --> B["② Double-click the file"]
    B --> C["③ Press the big blue button"]
    C --> D["④ Check the list, then start the install"]
```

In words: ① **[Download the setup file]** above → ② double-click the downloaded file → ③ the big blue button **[이걸로 시작하기]** (“Start with this”) in the window that opens → ④ check the list of programs and press **[설치 시작]** (“Start install”).

- If a **blue warning box** appears at step ②, press **[More info] → [Run anyway]**.
- If your browser warns about the download, choose “Keep” **only if you got it from this repository** (`github.com/sodam-ai/Dev_One-Click_Setting_Kit`). The file is in your **Downloads** folder (the warning text differs between browsers and was not checked).
- **If this is your first time**, just follow [§7 Quick start](#7-quick-start-3-minute-summary).
- The kit is free. However, the AI coding tool **Claude Code** needs a **paid Claude plan** (or API billing). It is not part of the “Easiest recommended install”.

**Other language:** [한국어 (README.md)](./README.md)

**License:** Apache License 2.0 · Copyright © 2026 SoDam AI Studio · **Commercial use allowed (with conditions)** — some installed programs cost money or are restricted at companies → [§22](#22-legal--copyright--license--commercial-use)

**Document date:** 2026-12-28 · This guide describes **v1.9.4** ([§14](#14-changelog-summary)). **Do not use files of v1.9.2 or older; get v1.9.3 or later.** In v1.9.2 and older, a fake file in the same folder as the setup file could run instead of the real program, and tools are removed **without asking you to type `삭제` and without checking the result afterwards**.

---

## Table of Contents

1. [About this project](#1-about-this-project)
2. [Key features](#2-key-features)
3. [Prerequisites](#3-prerequisites)
4. [Programs installed (tool list)](#4-programs-installed-tool-list)
5. [How to download](#5-how-to-download)
6. [How to install](#6-how-to-install)
7. [Quick start (3-minute summary)](#7-quick-start-3-minute-summary)
8. [How to run](#8-how-to-run)
9. [Settings (including environment variables)](#9-settings-including-environment-variables)
10. [How to use](#10-how-to-use)
    - [10-1. Using the installer window (dashboard)](#10-1-using-the-installer-window-dashboard)
    - [10-2. Using the black-window menu](#10-2-using-the-black-window-menu)
11. [How it works](#11-how-it-works)
12. [Commands](#12-commands)
13. [Build · test · release](#13-build--test--release)
14. [Changelog summary](#14-changelog-summary)
15. [File / document locations](#15-file--document-locations)
16. [Workflow](#16-workflow)
17. [Architecture](#17-architecture)
18. [Security / data flow](#18-security--data-flow)
19. [Operational notes](#19-operational-notes)
20. [Troubleshooting](#20-troubleshooting)
21. [FAQ](#21-faq)
22. [Legal / copyright / license / commercial use](#22-legal--copyright--license--commercial-use)

---

## 1. About this project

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
| `.bat` file | A Windows file that runs commands one after another when you double-click it |
| ZIP · extract | Several files packed into one · taking them out again |
| SmartScreen | The blue warning window Windows shows before running an unfamiliar file |
| Repository · Releases · Assets | Where files are kept on GitHub · a package per version · the files attached to that package |
| npm | The program installer that comes with Node.js |
| API | A channel programs use to talk to each other. It appears here when we mention “pay as you go” billing |
| SDK | A set of materials used to build programs |
| Environment variable | A “name=value” setting that Windows remembers |
| `%USERPROFILE%` · `%LOCALAPPDATA%` | Short names for folders inside your user folder. Paste one into the File Explorer address bar and press Enter to open it |
| Registry | Where Windows stores settings (editing it by hand can be risky) |
| Log · report | A detailed record of what was done · a summary of the result |
| Port · hash · HTTPS | The door number a program communicates through · a fingerprint showing a file was not changed · encrypted communication ([§18](#18-security--data-flow)) |
| 403 · CSP · nonce | A “refused” answer · a rule that lets a page run only what it allows · a one-time value used by that rule ([§18](#18-security--data-flow)) |

---

## 2. Key features

| Feature | What it does | Where |
|------|--------|--------|
| One-click recommended install | Installs 5 basic programs (Git · Python · Node.js · VS Code · Windows Terminal) and scoop | Big blue button in the installer window · `A` in the black window |
| Install by level | AI coding 6 · Intermediate 12 · Advanced 17 · All-in-one 19 | “Other ways to install” in the installer window · `1`~`4` in the black window |
| Pick what you want | Choose by number from a list; choose Python · Java · Ruby versions | Black window `5` · `V` |
| Install by field | Mobile (Android) · web · desktop · data/AI/server · Markdown viewer | Black window `M` · `D` |
| Update · remove | Upgrade installed programs that the kit handles; remove one or all (you see the list and type `삭제` first; only PostgreSQL is confirmed with numbers) | “Manage” in the installer window · black window `6` · `7` |
| Install check | Shows what is installed (O/X) and versions | [잘 깔렸는지 확인] (“Check the install”) in the installer window · black window `9` |
| Result records | Saves a summary file and a detailed log | Same folder as the `.bat` |
| Safety features | Confirms before starting, skips what is already there, skips and reports installs that need administrator rights, retries a failed new install once | Automatic |

**What it does not do:** some AI programs such as Cursor and Claude Desktop are not installed; the kit only opens their official pages. macOS, Linux and iOS app builds are not supported. The kit does not create accounts, sign in, or pay for anything for you.

---

## 3. Prerequisites

| Item | Required? | Details |
|------|:--:|-----------|
| Operating system | Required | **Windows 10 (21H2, build 19044 or later)** or **Windows 11**. Older builds get a warning and may be unstable |
| Internet | Required | winget and others download programs from the internet |
| winget (App Installer) | Required | Usually built into Windows 10/11. If missing: https://aka.ms/getwinget |
| PowerShell | Required | Built into Windows. Used for the installer window, date and disk checks, number validation and installing scoop |
| Free disk space (drive C) | Required | Recommended · Beginner **3GB** / Intermediate **4GB** / Advanced **6GB** / All-in-one **7GB** / Mobile `[M]` **about 10GB** (Flutter only 4GB) / C++ build tools **12GB** / Docker **8GB** / other `[D]`·`[V]` 3GB / Markdown viewer 2GB. If you have less, the black window **asks whether to continue** (`1` = continue, Enter = back to the menu) and installs started from the installer window go on without asking (the same happens if the internet check fails). `[5]` Custom install does not check |
| Computer specs | Not checked | The kit **does not check memory (RAM) or CPU**, so no minimum is stated (the Docker screen recommends 8GB RAM). ARM and 32-bit Windows have not been confirmed |
| Microsoft Edge or Google Chrome | Optional | Needed **only for the installer window**. Without them the black-window menu opens automatically and installs work the same. Get them: [Edge](https://www.microsoft.com/edge) · [Chrome](https://www.google.com/chrome/) |
| Administrator rights | Optional (recommended) | The kit runs without them, but the **10 tools** that show a permission prompt during install (Node.js etc., [§4](#4-programs-installed-tool-list)) are skipped. To install everything, **right-click the file → “Run as administrator”** (“관리자 권한으로 실행”) |
| Android phone + USB cable | Optional | To test on a real phone with mobile `[M]` |
| Virtualization (BIOS setting) | Optional | To run the Android emulator quickly. Not needed with a real phone |
| Time | — | Recommended about 6 min · Beginner about 7 min \~ All-in-one about 45 min · Mobile `[M]` about 30\~40 min (depends on internet speed) |

**You do not need to install any other program first.** Cost: the kit is free. Some installed programs cost money or have conditions at companies — see [§22](#22-legal--copyright--license--commercial-use).

> On older versions of Windows 10 (21H1 or below), winget is unstable. In this case, in the black-window menu the kit warns you and asks whether to continue, and an install started from the installer window continues without asking.

---

## 4. Programs installed (tool list)

Installation is split into **4 levels (cumulative)**. Each higher level includes all of the lower levels. The 4 cards under **“다른 방법으로 설치하기”** (“Other ways to install”) in the installer window and **[1]–[4]** in the black-window menu install the same lists.

| Level | Cumulative count | Tools added | Est. time |
|------|:--------:|--------------|:--------:|
| **AI coding** (“Beginner” in the black window; the card in the installer window says “AI 코딩”) | 6 | Git · Python 3 · Node.js LTS · VS Code · Windows Terminal · scoop | \~7 min |
| **Intermediate** | 12 | + Git LFS · GitHub CLI · PowerShell 7 · pnpm · Bun · Ollama | \~15 min |
| **Advanced** | 17 | + Java 21 LTS · Go · Rust · Flutter+Dart · Stripe CLI | \~35 min |
| **All-in-one** | 19 | + Ruby · PHP | \~45 min |

> Advanced and All-in-one also install **Railway CLI (npm)** in addition to the count in the table.

**Easiest recommended install (the big blue button in the installer window · black-window menu [A])**

| Count | Tools installed | Est. time |
|:----:|--------------|:--------:|
| 6 | Git · Python 3 · Node.js LTS · VS Code · Windows Terminal · scoop | \~6 min |

**What the 6 recommended tools are for**

| Tool | In plain words | How to check it installed (in a new terminal) |
|------|----------------|-----------------------------------------------|
| Git | Saves your work and lets you go back | `git --version` |
| Python 3 | A programming language much used for AI and data | `python --version` |
| Node.js LTS | The basic engine needed for web development | `node --version` |
| VS Code | A notepad for code (editor) | “Visual Studio Code” in the Start menu |
| Windows Terminal | The window where you type commands | “Terminal” in the Start menu |
| scoop | A tool that helps install programs | `scoop --version` |

> **Needed and optional:** if this is your first time, **these 6 are enough.** Intermediate · Advanced · All-in-one · field tools are **optional**; run the same file again when you need them (what you already have is skipped).

<details>
<summary><b>What the other tools are for (click to open)</b></summary>

| Tool | In plain words |
|------|----------------|
| Git LFS | Helps Git handle large files |
| GitHub CLI | Lets you use GitHub with typed commands |
| PowerShell 7 | A newer command tool |
| pnpm | A manager that fetches web development tools quickly |
| Bun | An engine that runs web development tools quickly |
| Ollama | Runs AI on your own computer |
| Java 21 LTS | A programming tool for apps and servers |
| Go | A programming language for server programs |
| Rust | A language for fast and safe programs |
| Flutter+Dart | A tool for making phone apps |
| Stripe CLI | A tool for trying out payment features |
| Ruby | A programming language for scripts and the web |
| PHP | A programming language for web servers |
| Claude Code CLI | A coding tool you direct in plain language (a paid plan is needed) |

</details>

- **AI coding** (black window [1], Beginner) has the same tool list as the Easiest recommended install, but **it also installs Claude Code CLI after installation is finished** (so do Intermediate · Advanced · All-in-one). Claude Code needs a **paid plan** (or API billing).
- The AI programs **Cursor** (an AI code editor) and **Claude Desktop** (an AI chat app) are not installed automatically. Black-window menu [A] **opens the official download pages** of these two programs when installation is finished. The installer window does not open the pages automatically; instead, its final screen shows the buttons **[Claude 받기]** (“Get Claude”) · **[Cursor 받기]** (“Get Cursor”).

> **Versions that get installed:** In levels [1]–[4] · the recommended install · item 2 of [5], **Python is 3.13**, and in item 16 of [5] and All-in-one, **PHP is 8.4**. The winget repository no longer has the names without a version number (`Python.Python.3`, `PHP.PHP`), so they are set to the current stable versions. For other Python versions, choose from 3.11 / 3.12 / 3.13 in **[V]**. PHP 8.4 is installed as a compressed file (zip), and whether `php -v` works after installation **could not be confirmed with a real install** — check in a new terminal, and if it does not work, see [§20](#20-troubleshooting).

**10 tools that need administrator rights — automatically skipped if you run without administrator rights**

The tools below are the kind that make Windows show a **Windows permission prompt (UAC)** when they are installed (the ones whose official install information says “supports machine-wide install only” or “raises its own rights”, checked 2026-12).

| Tool | Notes |
|------|------|
| Node.js LTS | Included in Beginner–All-in-one · Easiest recommended install |
| Java (JDK) 8 · 11 · 17 · 21 | Advanced · All-in-one (21), [V] Version-select install, etc. |
| Go | Advanced · All-in-one, etc. |
| Android Studio | [M] Mobile, etc. |
| Docker Desktop · C++ build tools · PostgreSQL | [D] Dev environments by field |

- **Without administrator rights**, these 10 are **skipped** so that no permission prompt appears. The screen shows `[관리자 권한이 필요해서 건너뜀 - 확인 창을 누르지 않기 위해]` (“Skipped because administrator rights are needed — so you do not have to click the permission prompt”), and the report shows `[관리자 권한 필요]` (“Administrator rights needed”). **If a tool is already installed, it is left untouched.** The C++ build tools · Docker · PostgreSQL left out in `[D]` are **announced on screen only, not written to the report.**
- **If you run with administrator rights**, everything, including these 10, is installed **without asking**. In the installer window, you can switch with the **[관리자 권한으로 다시 열기]** (“Reopen with administrator rights”) button ([§10-1](#10-1-using-the-installer-window-dashboard)).

> **Note:** v1.9.2 and v1.9.1 had a bug: choosing [5] · [6] · [D] directly in the black window did not check administrator rights, so tools were skipped. **It was fixed in v1.9.3**, so there is nothing you need to do.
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
- If there is a `scoop` folder left behind by an earlier install that stopped, the kit **does not delete it**; it moves it to the name `scoop.broken-DATE-TIME` and then installs fresh. However, if that folder contains scoop itself or other files, the kit **leaves it alone and skips** the step. Security details: [§18](#18-security--data-flow).

**Flutter — not in winget, so it is installed from the official repository (git)**

- **Flutter+Dart**: winget has no Flutter package, so the kit downloads **stable** from Flutter's official repository (`github.com/flutter/flutter`) with git and installs it in `%USERPROFILE%\develop\flutter` (the location recommended by Flutter's official docs). **Git is required** (it is included in the AI coding / black-window Beginner level), and **Java is not needed** to install Flutter. If Flutter is already there, it is skipped, and if a folder already exists at the install location, the kit **does not overwrite it** and reports a failure. After installation, it is **automatically added to your user PATH**, so you can use `flutter` in a new terminal. Security: [§18](#18-security--data-flow); settings changes: [§9](#9-settings-including-environment-variables).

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
- **What you do yourself after installing (not automatic)**
  1. Run Android Studio once and press **Next** as guided to download the SDK (the screens are in English).
  2. In a new terminal type `flutter doctor --android-licenses`, read the text and answer `y` (**you** accept the licenses).
  3. Type `flutter doctor` and check the mark on each item.
  4. On the phone: Settings → About phone → tap **Build number 7 times** to turn on developer mode, then turn on **USB debugging** in Developer options (menu names differ by maker).
  5. Connect by USB, press **Allow** in the phone's prompt → if your device appears in `adb devices` in a new terminal, it worked.
  - The kit does not register Android environment variables; it only guides you (it does add one Flutter PATH entry).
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
- **PostgreSQL**: you **type the password for the administrator (`postgres`) yourself, on screen, during install** (no characters appear as you type · 8\~64 characters of English upper/lowercase letters and numbers · entered twice to confirm). The prompts are in English (`Password` · `Password again`); after 3 failed tries only PostgreSQL is skipped. After installing, the kit shows **cautions and troubleshooting** on screen (checking the connection · a forgotten password · how to turn off the service). The password is not saved in the kit's logs or reports (see [§18](#18-security--data-flow)).
- **Rust note**: if you installed only Rust with Advanced · All-in-one · item 14 of [5] and the C++ build tools are missing, the note **“[D] 데스크톱 앱 개발에서 설치하세요”** (“Install them from [D] Desktop app development”) appears at the end of the install (it does not appear if they are already there).
- **Install success check**: for [D] and the Markdown viewers, even when the installer (winget) says “success”, the kit **checks once more that it was really installed** (program list · the executable file for Rust and Docker · the service for PostgreSQL · the component for the C++ build tools). If it cannot confirm, it **does not count it as a success and reports `[확인실패]`** (“Verification failed”). It may simply not be visible yet right after installation, so **check again with [9] Check install in a new terminal**.
- **Remove · update · direct download**: the [D] tools are also in [6] · [7] · [8]. Single removal in [7] covers **23 Obsidian · 24 MarkText · 25 Zettlr · 26 Docker Desktop · 27 PostgreSQL · 28 C++ build tools**.
  - **When removing PostgreSQL, you choose yourself between “프로그램만” (“Program only”: keeps the data, recommended) and “데이터까지” (“Data too”: cannot be undone, asks once more).** If the data folder is not in the default location, you can tell the kit with an environment variable ([§9](#9-settings-including-environment-variables)).
  - **Remove-all does not include PostgreSQL or the C++ build tools** (they affect DB data and other development tools). If you need to, use items 27 · 28 of single removal in [7] Remove.
  - [6] Update upgrades Obsidian · MarkText · Zettlr · uv. Docker Desktop updates itself; for PostgreSQL, to protect your data, the kit tells you to upgrade it **after backing it up yourself**; and the C++ build tools are updated in the Visual Studio Installer.

**Markdown viewer — the last item in [D]**

Choose and install a program that opens `.md` (Markdown) documents nicely, **one at a time**. Before you choose, the features of each program are explained on screen.

| Viewer | Method | Description |
|------|------|------|
| Obsidian | winget | The most popular note app. You can open a whole folder to gather and view your documents. At first it may look complicated because it has many features |
| MarkText | winget | One of the simplest. Free and open source (MIT) |
| Zettlr | winget | Good for writing papers and long texts. Free and open source (GPL-3.0) |
| Typora | **Only opens the official page** | It is paid, so it is not installed automatically (winget has it, but this kit does not use it) |
| VS Code | Nothing to install | Only explains how to preview with `Ctrl+Shift+V` in the editor you already installed |

**What happens automatically after install (levels [1]–[4] · Easiest recommended install)**

- Git line-ending setting (`core.autocrlf true`), automatically
- Git name and email are **not saved automatically; only guidance is shown** (to protect your personal information)
- Updates Python `pip` to the latest (when Python was newly installed or you chose “최신 버전으로 올리기” (“Update to the latest version”)), turns off Node's ad messages (`npm config set fund false`)
- **Claude Code CLI is installed automatically — levels [1]–[4] only** (success/failure is shown honestly). **It is not installed in the Easiest recommended install.** If Node.js (npm) is missing, this step is skipped (see the ⚠️ above)
- Ollama local AI models: **guidance only** (no automatic download — they are large). This guide appears from Intermediate up
- Prints a **PATH check** to show whether the installed tools are recognized properly

> AI editors (Cursor, Claude Desktop, etc.) are **programs**, so they are not installed automatically. You can also open their official pages from black-window menu **[8] Direct download**.

---

## 5. How to download

**If this is your first time — direct download (simplest)**
Press **[Download the setup file]** at the top of this document and `dev-one-click-setting-kit.bat` from the latest Release is saved to your **Downloads** folder. This one file is all you need. If Windows hides file extensions, you see the name `dev-one-click-setting-kit` with the type “Windows Batch File”.

**Option A — Download as a ZIP (recommended: the files from the same point in time as this guide)**
On the repository page, click the green `< > Code` button → **Download ZIP** → **right-click** the downloaded file **→ “Extract All”** (“압축 풀기”) → use `dev-one-click-setting-kit.bat` inside the extracted folder (`Dev_One-Click_Setting_Kit-main`).

**Option B — Download from Releases (only versions that have the file attached)**
On the right side of the repository page, **Releases** → the version you want → click and save `dev-one-click-setting-kit.bat` **only if it is** in the **Assets** list.

> ⚠️ **What we checked (2026-12-28):** The latest Release is **v1.9.4**, and it has the `.bat` file attached. This guide's installer window (dashboard) · automatic handling of administrator rights · the scoop install fix are included **from v1.9.0**, so when you use Option B, choose **v1.9.3 or later** (in v1.9.2 and older, a fake file in the same folder as the setup file could run). **Files of v1.8.1 or older do not have the installer window**; when you double-click them, the black-window menu opens right away. Also, **the v1.8.0 Release has no `.bat` file attached**, and the code at the v1.8.0 point still has the problem where installing Python 3 · PHP fails. If you get v1.7.1 or older with Option B, there is no [D] menu.

> You only need one file (`.bat`). The other files are guides · development records · source files for the people who make the kit.
>
> **How to check that your file is the safe, new version:** right-click the `.bat` → open it with Notepad; if the version written **near the top, like `DEV-KIT.bat v1.9.4`**, is **v1.9.3 or later**, it is the file we recommend now. If it is lower, download it again. The installer window exists from v1.9.0, but v1.9.2 and older have the security problem above. (A file with the installer window briefly shows **“대시보드 창을 여는 중입니다”** (“Opening the dashboard window”) when double-clicked, and has lines starting with `::DB:` · `::HT:` near the very bottom in Notepad.)
>
> **Which version each feature arrived in:** the **[M] mobile menu** is in v1.7.0 or later; **number (1/2) choices · number validation · prevention of repeated Enter** are in v1.7.1 or later; **[D] Dev environments by field · Markdown viewer · arrow-key selection** are in v1.8.0 or later; **the Python 3 · PHP install fix and the elapsed-time display fix** are in v1.8.1 or later; and **the installer window · automatic handling of administrator rights · the scoop install fix · scoop included in the Easiest recommended install** are in **v1.9.0 or later**; and **the fixes for the npm step · “keep as is” · level [3] remove · the upgrade result display** are in **v1.9.1 or later**; and **the fixes for the final-screen guide · special-character folders · installer-window states · remove menu, plus the icon license notice** are in **v1.9.2 or later**; and **blocking fake files, the `삭제` confirmation before removing, no removal during installs and the false-success fixes** are in **v1.9.3 or later**.

**Official addresses** (if the kit does not work, you can download directly)

| What | Address |
|------|------|
| This kit | [Repository](https://github.com/sodam-ai/Dev_One-Click_Setting_Kit) · [Latest Release](https://github.com/sodam-ai/Dev_One-Click_Setting_Kit/releases/latest) |
| winget (App Installer) | https://aka.ms/getwinget · [About](https://learn.microsoft.com/en-us/windows/package-manager/winget/) |
| Git | https://git-scm.com/downloads/win |
| Node.js | https://nodejs.org/en/download |
| Python | https://www.python.org/downloads/windows/ |
| VS Code | https://code.visualstudio.com/Download |
| Claude Desktop · Cursor | https://claude.com/download · https://cursor.com/download |
| GitHub Desktop · LM Studio · Warp · Typora · Devin Desktop (was Windsurf) | https://desktop.github.com/download/ · https://lmstudio.ai/download · https://www.warp.dev/download · https://typora.io/#download · https://devin.ai/download |

---

## 6. How to install

This kit is **not a program that you install separately.** When you run the `.bat` file you downloaded, that file installs the developer tools for you.

**Step 1 — Decide where to put the kit file**

1. Download the ZIP with Option A in [§5](#5-how-to-download).
2. **Right-click** the ZIP file → press **“Extract All”** (“압축 풀기” or “모두 압축 풀기”) and **be sure to extract it.** If you run the file directly inside the ZIP without extracting it, the install result files may be created in some unexpected temporary folder.
3. Put the extracted folder **somewhere you can create files, such as Documents or the Desktop**. This is because the install result files (`install-report-DATE.txt`, `install-log-DATE.txt`) are created **in the same folder as the `.bat` file**.
   - It is fine if the folder name contains **spaces · Korean characters · `(1)`** (we tested 14 paths like these to confirm).
   - However, if the folder name contains an **exclamation mark (`!`)**, the kit explains and stops (from v1.9.2). Move it to another folder.

**Step 2 — (Optional) Make a Desktop icon**

1. Double-click the `.bat` file to open the installer window.
2. In the guide bar on the first screen, **“바탕화면에 아이콘을 만들어 두세요”** (“Make an icon on your Desktop”), press **[아이콘 만들기]** (“Make icon”).
3. A **“개발 환경 설치 도우미”** (“Dev Environment Setup Helper”) icon (shortcut) appears on your Desktop. From then on, just double-click this icon.
   - Because of Windows rules, a picture cannot be attached to the `.bat` file itself, so the picture is attached **to the shortcut**.
   - The shortcut points to where the `.bat` file was when the shortcut was made. **If you move the `.bat` file to another folder**, the old shortcut will not open it. In that case, ① delete the old shortcut on the Desktop, ② double-click the moved `.bat`, and ③ press **[아이콘 만들기]** (“Make icon”) again. The guide bar appears **only when there is no shortcut with the same name on the Desktop**.

**Step 3 — Install the developer tools**

- If this is your first time, the installer window's **[이걸로 시작하기]** (“Start with this”) (Easiest recommended install) is all you need → [§7](#7-quick-start-3-minute-summary).
- If you have used these tools a bit before, choose from the table below. Everything other than the recommended install appears when you open **“다른 방법으로 설치하기”** (“Other ways to install”) on the first screen.

| If this sounds like you | What to choose |
|--------------|---------|
| Coding on a computer for the first time | **Easiest recommended install** (6 tools) |
| New to this, but also want to try an AI tool in the terminal (Claude Code CLI) | **AI coding** (6 tools + Claude Code, **paid plan required**) |
| Have made websites or simple services | **Intermediate** (12 tools) |
| Have made apps or servers | **Advanced** (17 tools) |
| Want every tool at once | **All-in-one** (19 tools) |
| Phone apps (Android) | The **“모바일 앱 개발”** (“Mobile app dev”) tile under “Other ways to install” (= black window [M]) |
| Only one field among web · desktop · data/AI/server | The **“분야별 개발 환경”** (“Dev environments by field”) tile under “Other ways to install” (= black window [D]) |

**Step 4 — To install everything, use administrator rights**

Without administrator rights, the 10 tools that show a Windows permission prompt (Node.js etc.) are skipped ([§4](#4-programs-installed-tool-list)). To install everything, do one of these two things.

- In the guide bar on the installer window's first screen (**“Node.js·Java·Go 같은 프로그램은 윈도우의 허락 창이 꼭 떠야 해서, 지금 상태로는 건너뛰어요.”** (“Programs like Node.js · Java · Go must show a Windows permission prompt, so in the current state they will be skipped.”)), press **[관리자 권한으로 다시 열기]** (“Reopen with administrator rights”) → press **[Yes]** ([예]) in the Windows permission prompt → a new installer window opens.
- Or close the window and **right-click** the `.bat` file → **“Run as administrator”** (“관리자 권한으로 실행”) → **[Yes]** ([예]).

**When you want to delete the kit itself**

- The **developer tools** installed by the kit are removed with the **[제거]** (“Remove”) button at the bottom of the installer window (= black-window menu **[7] Remove**). It shows the list first and removes only after you type **`삭제`** (only PostgreSQL is confirmed with numbers — [§10-2](#10-2-using-the-black-window-menu)). **scoop and Claude Code CLI are not removed by [7].** To remove them yourself, open a new PowerShell window and run `npm uninstall -g @anthropic-ai/claude-code` (Claude Code CLI) or `scoop uninstall scoop` (scoop). ⚠️ `scoop uninstall scoop` **also removes every program installed with scoop**; type `y` when it asks. npm tools are removed by numbers 29–36 of single removal, or by remove-all.
- **The kit itself** is gone once you delete the extracted folder. The kit's own files elsewhere are listed below and may be deleted. Installed programs and changed settings ([§9](#9-settings-including-environment-variables)) remain.
  - The **“개발 환경 설치 도우미”** (“Dev Environment Setup Helper”) shortcut on the Desktop (if you made one)
  - The `%LOCALAPPDATA%\DevOneClickKit` folder (the shortcut picture file `devkit.ico`)
  - The `%LOCALAPPDATA%\devkit_intro_seen` file (a marker so that the black window's first-time guide is shown only once)

---

## 7. Quick start (3-minute summary)

1. If you used **[Download the setup file]** at the top, open your **Downloads** folder; if you downloaded the ZIP, **extract it first**. Then **double-click** `dev-one-click-setting-kit.bat`.
2. If a blue warning window (SmartScreen) appears: **[More info] → [Run anyway]** (**[추가 정보] → [실행]**).
3. After “대시보드 창을 여는 중입니다” (“Opening the dashboard window”) appears in the black window, the **“개발 환경 설치 도우미”** (“Dev Environment Setup Helper”) **window** opens (the black window closes by itself).
4. On the **“무엇부터 설치할까요?”** (“What should we install first?”) screen, press the big blue button **[이걸로 시작하기]** (“Start with this”).
5. On the confirmation screen, look at the list of programs that will be installed, and with **“그대로 두기 (추천)”** (“Leave as is (recommended)”) selected, press **[설치 시작]** (“Start install”) at the bottom right.
6. **All you have to do is wait.** Do not turn off the computer. If Windows asks **“Do you want to allow this app to make changes to your device?”** (“이 앱이 디바이스를 변경하도록 허용하시겠습니까?”), press **[Yes]** ([예]) (this helper cannot press it for you).
7. Check the final screen. **If you just double-clicked and the PC had no Node.js, “1개가 남았어요” (“1 left”) is normal** (Node.js must show a Windows permission prompt, so it was skipped) → **[마저 설치하기]** (“Install the rest”) → **[Yes]** in the prompt → **[설치 시작]** (“Start install”) in the new window. (You can also press **[관리자 권한으로 다시 열기]** (“Reopen with administrator rights”) on screen 5 first.) When everything is done, **“설치가 끝났어요!”** (“Installation is done!”) appears. Begin with **[VS Code 열어 보기]** (“Try opening VS Code”) or **[처음 쓰는 방법 보기]** (“See how to get started”). You must **open a new terminal** before the tools you just installed show up in it.

> **If, at step 3, you see “대시보드를 열지 못해 예전 방식[검은 창]으로 엽니다” (“Could not open the dashboard, so opening the old way [black window]”) instead of the installer window:** just keep using the black-window menu. If this is your first time, press any key once at the “처음 오셨나요?” (“First time here?”) notice, then type **`A`** (Easiest recommended install) and press **Enter** → at “1=설치 시작” (“1=Start install”), type **`1`**. In a level install, if it asks “이미 설치된 도구 처리 방법” (“How to handle tools that are already installed”), just press **Enter** (skip). For details, see [§10-2](#10-2-using-the-black-window-menu).

**Diagram: first-time flow**

The order from downloading the file to checking the result. Even if the installer window does not open, the black window can do the same install.

```mermaid
flowchart TD
    A["Download the setup file"] --> B["Double-click the .bat file"]
    B --> C{"Did the installer window open?"}
    C -->|"Yes"| D["Press [이걸로 시작하기] (Start with this)"]
    D --> E["Check the list, then [설치 시작] (Start install)"]
    E --> G["Check the result"]
    C -->|"No"| F["In the black window type A, then 1"]
    F --> G
```

In words: ① download the setup file (unzip it if you took the ZIP) → ② double-click the `.bat` → ③ if the installer window opens, press [이걸로 시작하기] (“Start with this”) → [설치 시작] (“Start install”) → check the result. If it does not open: ③ type `A`, then `1` in the black window → check the result.

**What to try after installing (first 5 minutes)**

1. **Open a new terminal:** press the Start button, type “Terminal” (or “PowerShell”) and press Enter. A black window that was open before the install does not see the new programs.
2. Type `git --version` and press Enter → a version such as `git version 2.…` means it worked.
3. Open **Visual Studio Code** from the Start menu (the same as [VS Code 열어 보기] in the installer window).
4. **If you want to ask an AI to do things:** the “Easiest recommended install” **does not include Claude Code.** Run the same file again and install the **AI coding** level (what you already have is skipped). Claude Code needs a **paid Claude plan** (or API billing).
5. Type `claude` in a new terminal → sign in as the screen says → write what you want (for example, “Make me a web page that introduces me”). **Check the result yourself** before using it.

---

## 8. How to run

**① The usual way — double-click (the installer window opens)**

1. **Get the file** → [§5](#5-how-to-download).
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

- You can also open the black-window menu by pressing the **[검은 창 전체 메뉴 열기]** (“Open the full black-window menu”) button, **[업데이트]** (“Update”) or **[제거]** (“Remove”) under **“관리”** (“Manage”) in the installer window, or a tile under **“다른 방법으로 설치하기”** (“Other ways to install”) ([§10-1](#10-1-using-the-installer-window-dashboard)).

**Common notes**

- It downloads from the internet, so it may take a while. **Do not close the window during installation.**
- When you close the installer window, it **cleans up and exits by itself** (it removes the screen server (the small local server behind the window) it briefly ran inside your PC, and its temporary folder). If you try to close it during installation, a warning appears.
- Answer the yes/no questions in the black-window menu with **`1`=예 / `2`=아니오** (“1=yes / 2=no”). **If you press only Enter without typing anything, nothing runs** (for questions that have a default, the default is used).

---

## 9. Settings (including environment variables)

**There is no settings file.** Most choices are made on screen.

| What you want to change | How |
|---|---|
| What to install | Recommended · by level · `5` custom · `V` version · `M` · `D` |
| What to do with programs already there | Installer window confirm screen: **leave as is / update to the latest**; black window: **1 skip / 2 upgrade** (removing is only in [7]) |
| Text size | **[글자 크게]** (“Bigger text”) at the top of the installer window |
| Black window instead of installer window | `dev-one-click-setting-kit.bat --classic` |
| Install with administrator rights | Right-click the file → **“Run as administrator”**, or **[관리자 권한으로 다시 열기]** (“Reopen as administrator”) in the installer window |

**There are no environment variables you need to set.** Just download the file and run it. (It does not use a settings file like `.env` either.)

**Optional (advanced):** on a PC where the arrow selection screen looks wrong, set the environment variable `KIT_NO_ARROW=1` to use **number input only** (if arrows cannot be used, it also switches to number input by itself).

**How to set `KIT_NO_ARROW=1`:** in a command window opened in the `.bat` folder ([§8](#8-how-to-run) ③), type `set KIT_NO_ARROW=1`, then run `dev-one-click-setting-kit.bat --classic` **in the same window**. It is forgotten when you close the window. To keep it: Start button → type “Edit environment variables for your account” (“계정의 환경 변수 편집”) → Enter → [New] under **User variables** → name `KIT_NO_ARROW`, value `1` → [OK] → check with `set KIT_` in a **new** Command Prompt.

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
| `%USERPROFILE%` | Finding the scoop install (`...\scoop\shims\scoop.cmd`), the **Flutter install location** (`...\develop\flutter`), checking the Rust install (`...\.cargo\bin\rustc.exe`) |
| `%ProgramFiles%` · `%ProgramFiles(x86)%` | Finding where Git · Android Studio are installed (when just installed and not yet on PATH), **finding Edge · Chrome** (installer window), **checking whether the C++ build tools are installed** (the Visual Studio installer helper `vswhere`) |
| `%ProgramFiles%\nodejs` | For [D]'s npm tools (Vercel · Supabase). When Node.js was just installed and is not on PATH yet, it is added to PATH temporarily **in this window only** (not saved) |
| `%SCOOP%` | **If you already use scoop in a different folder**, that location is used first |
| `%LOCALAPPDATA%` | A marker file so the first-run notice shows only once, the **shortcut icon file** (`DevOneClickKit\devkit.ico`), **finding Edge · Chrome** (when installed in the user folder) |
| `%TEMP%` | Installer window temporary folder (`devkit-dash-*`), scoop install temporary folder (`kit-scoop-*`), temporary file for the `flutter doctor` summary — all deleted when finished |
| `%SystemDrive%` | Calculating remaining storage space in the installer window |
| `%ComSpec%` | Opening the black window (Command Prompt) from the installer window |
| `%SystemRoot%` | Location of Windows' own tools (System32) |
| `%APPDATA%` | Checking the npm global install folder |
| `%COMPUTERNAME%` | Recording the PC name in the install report |
| `%DATE%` · `%TIME%` | Report/log file names and elapsed-time calculation |

**Settings the kit changes (most can be undone)**

| What | Value | How to undo |
|------|----|--------------|
| Git line endings | `core.autocrlf=true` | `git config --global --unset core.autocrlf` |
| Turn off npm ads | `fund=false` | `npm config delete fund` |
| Console colors | Registry `HKCU\Console\VirtualTerminalLevel=1` | `Remove-ItemProperty -Path HKCU:\Console -Name VirtualTerminalLevel` |
| PowerShell execution policy (when installing scoop, **only when the current value is `Restricted`**) | Current-user scope `RemoteSigned` | `Set-ExecutionPolicy Undefined -Scope CurrentUser` (but scoop may stop working) |
| User PATH (Flutter only) | **Adds 1 entry**: `%USERPROFILE%\develop\flutter\bin` | Cleaned up automatically when you remove Flutter in [7] Remove · or delete that line in the environment variable editor |
| Desktop shortcut · icon file (only when you press [아이콘 만들기] (“Make icon”)) | `개발 환경 설치 도우미` (“Dev Environment Setup Helper”) shortcut, `%LOCALAPPDATA%\DevOneClickKit\devkit.ico` | Delete the shortcut and the `DevOneClickKit` folder |

> Paste the undo commands into a window opened with **Start button → “PowerShell” → Enter**. The kit **does not save the previous values** of the Git line-ending and npm ad settings, so if you had set your own, set them again.

> **This kit mostly does not touch PATH.** Each installer (winget · scoop) registers itself. **The one exception is Flutter**: Flutter downloaded with git has no installer that registers PATH, so the kit adds **only the 1 path above to your user PATH** (not added if it is already there; existing entries are kept as they are).
> That is why commands don't work in the current window right after installing; they are recognized once you open **a new terminal**. (To tell Windows about the PATH change, the kit **briefly creates and immediately deletes** a user variable named `KIT_PATH_REFRESH`.)
>
> **The kit does not register Android SDK environment variables (`ANDROID_HOME`, etc.).** If you are told the SDK location cannot be found, run the `flutter config --android-sdk` command from the [M]-[4] guide once **in a new terminal** (it is Flutter's own setting, so your PC settings do not change).

---

## 10. How to use

You can use this kit from two kinds of screens. **The install features they offer are the same.**

| Screen | When to use it | How to choose |
|------|----------|------------|
| **Installer window (dashboard)** | Opens by default when you double-click. Recommended for first-time users | Click buttons with the mouse |
| **Black-window menu** | When you want Update · Remove · Custom install · Version select · Direct download · scoop · Mobile · install by field, or when the installer window does not open | Type a number/letter, then press Enter |

### 10-1. Using the installer window (dashboard)

**Screen preview** (taken with made-up sample data; numbers and lists differ on your PC. The screens are in Korean)

| ① Choose | ② Confirm |
|---|---|
| ![First screen: the big blue start button and the state of this computer](docs/images/01-home.png) | ![Confirm screen: list of programs to install and the start button](docs/images/02-confirm.png) |

| ③ Installing | ④ Done |
|---|---|
| ![Installing screen: 42% overall progress and the state of each program](docs/images/03-installing.png) | ![Done screen: 5 newly installed, 1 skipped, 0 failed](docs/images/04-done.png) |

The installer window is called **“개발 환경 설치 도우미”** (“Dev Environment Setup Helper”). The screens move in this order: **choose → confirm → install → done**.

**Top row (same on every screen)**

| Button | What it does |
|------|--------|
| **[글자 크게]** (“Bigger text”) / **[글자 원래대로]** (“Normal text”) | Makes the text on the screen bigger, or sets it back to normal |
| **[도움말]** (“Help”) | Opens the “도움이 필요하세요?” (“Need help?”) screen (common places where people get stuck · plain explanations of hard words) |

**① First screen — “무엇부터 설치할까요?” (“What should we install first?”)**

| Part of the screen | Description |
|-------------|------|
| Status display | Next to **“설치할 준비가 됐어요”** (“Ready to install”; **“설치 전에 확인이 필요해요”**, “Something to check first”, if winget is missing, the internet check failed, or less than 3GB is free) you see Windows 10/11, **인터넷 연결됨** (“Connected to the internet”) / **인터넷 연결을 확인해 주세요** (“Please check your internet connection”), **저장 공간 N GB 남음** (“N GB of storage left”; a warning mark if under 3GB), and **이미 설치된 프로그램 N개** (“N programs already installed”) |
| Notice bar | Appears depending on the situation. If winget is missing: **“winget(앱 설치 관리자)을 찾지 못했어요”** (“Could not find winget (App Installer)”) + [도움말 보기] (“See help”) · If not running with administrator rights: **“Node.js·Java·Go 같은 프로그램은 윈도우의 허락 창이 꼭 떠야 해서, 지금 상태로는 건너뛰어요.”** (“Programs like Node.js, Java and Go must show a Windows permission prompt, so they will be skipped as things are now.”) + **[관리자 권한으로 다시 열기]** (“Reopen with administrator rights”) · If running with administrator rights: **“관리자 권한으로 열려 있어요.”** (“Opened with administrator rights.”) · If there is no Desktop icon: **“바탕화면에 아이콘을 만들어 두세요.”** (“Make an icon on your Desktop.”) + **[아이콘 만들기]** (“Make icon”) |
| **가장 쉬운 추천 설치** (“Easiest recommended install”) (dark area) | “처음이라면 여기예요” (“If this is your first time, start here”). Installs the 5 basic programs you really need (Git · Python · Node.js · VS Code · Windows Terminal) plus the install helper (scoop), 6 in total, in one go. Big blue button **[이걸로 시작하기]** (“Start with this”) |
| **다른 방법으로 설치하기** (“Other ways to install”, folded) | Press to open. Four cards under “더 많이 설치하기” (“Install more”): “AI 코딩” (“AI coding”) · 중급 (Intermediate) · 고급 (Advanced) · 올인원 (All-in-one), and six tiles under “골라서 하기” (“Pick and choose”, table below). Each card shows who it is for · number of programs · time needed · space needed · **“이미 N개 설치됨”** (“N already installed”); **[어떤 프로그램인지 보기]** (“See which programs”) opens the list, and **[설치하기]** (“Install”) starts |
| **관리** (“Manage”, for after installing) | **[잘 깔렸는지 확인]** (“Check that it installed properly”) · **[업데이트]** (“Update”) · **[설치 기록 폴더 열기]** (“Open install record folder”; opens the folder containing the `.bat` in File Explorer) · **[검은 창 전체 메뉴 열기]** (“Open the full black-window menu”), and, set apart, **[제거]** (“Remove”) |

**Tiles and buttons that open a black window** — pressing one opens a black window and that task starts right away. Choose a number in that window.

| Tile · button | Black-window menu | What it does |
|----|:-----------:|--------|
| 직접 다운로드 (Direct download) | [8] | Get programs from their official sites when automatic install does not work |
| 선택 설치 (Pick and install) | [5] | Install only what you choose from a list |
| 모바일 앱 개발 (Mobile app dev) | [M] | Tools for phone apps (Flutter, Android Studio) |
| 분야별 개발 환경 (Environments by field) | [D] | Web · desktop · server · Markdown viewers |
| scoop 설치 (Install scoop) | [S] | A helper tool for installing programs |
| 버전 선택 설치 (Choose a version) | [V] | Python · Java · Ruby in the version you want |
| 업데이트 (Update, under Manage) | [6] | Updates installed programs that the kit handles |
| 제거 (Remove, under Manage) | [7] | Shows the list first; removes only after you type `삭제` (PostgreSQL is confirmed with numbers) |

- **A new black window opens without going through the main menu** and shows the first screen of that feature. Update · Remove · Install **ask once more before starting** (except [V], which installs as soon as you pick a version).
- When that feature is finished, the main menu appears in the same black window. Press **`0`** (Exit), press any key once, then close the window with the **X** at its top right.

**② Confirm screen — “○○ 설치를 시작할게요” (“Starting the ○○ install”)**

- In the **“설치할 프로그램 N개”** (“N programs to install”) list, each program gets a tag: **새로 설치** (“New install”) · **이미 있어서 건너뜀** (“Already there, skipped”) · **최신 버전으로 올려요** (“Will update to the latest version”) · **관리자 권한이 필요해요** (“Needs administrator rights”) · **설치 예정** (“Will be installed”).
- For level installs a **Claude Code CLI** row also appears. Without administrator rights and without Node.js it says “Node.js가 있어야 설치돼요” (“Needs Node.js to install”; from v1.9.2).
- **“이미 설치된 프로그램은 어떻게 할까요?”** (“What should we do with programs that are already installed?”) — **그대로 두기 (추천)** (“Leave as is (recommended)”; keeps the current version) or **최신 버전으로 올리기** (“Update to the latest version”; takes a little longer).
- Warnings appear when needed: how many will be skipped because you are not running with administrator rights (+ [관리자 권한으로 다시 열기] (“Reopen with administrator rights”)) · not enough storage · no internet connection · no winget. You can still start even with warnings.
- For levels that also install Claude Code, a notice says that **a paid Claude plan is required**.
- It shows **걸리는 시간 · 저장 공간 · 인터넷 · 설치하는 동안 컴퓨터를 켜 두세요** (“Time needed · Storage · Internet · Keep your computer on while installing”), and tells you to press **[Yes]** (Korean: **[예]**) when the Windows permission prompt (UAC) (“Do you want to allow this app to make changes to your device?” — Korean: “이 앱이 디바이스를 변경하도록 허용하시겠습니까?”) appears.
- **[뒤로]** (“Back”) takes you to the first screen; **[설치 시작]** (“Start install”) starts the install.

**③ Install screen — “설치하고 있어요” (“Installing”)**

- You see the **overall progress %** with a progress bar, and **남은 시간 약 N분** (“About N min left”). Until the final clean-up step it may look stuck at 95% (**“마무리하는 중이에요”** (“Finishing up”)).
- The status of each program changes: **기다리는 중 → 지금 설치 중 → 설치 완료** (“Waiting → Installing now → Installed”) / **이미 있어서 건너뜀** (“Already there, skipped”) / **관리자 권한 필요 · 건너뜀** (“Needs administrator rights · skipped”) / **설치하지 못함** (“Could not install”).
- Other states: **최신 버전으로 맞춤 · 이미 최신 버전 · 새 버전으로 올리지 못함 · 설치 안 함 · 확인 못 함** (updated to the latest · already latest · could not update · not installed · could not check).
- **[자세한 기록 보기]** (“See detailed log”) opens up the install log text.
- **[그만하기]** (“Stop”) → “정말 그만할까요? 이미 설치된 것은 그대로 남아요.” (“Really stop? Anything already installed stays as it is.”) → **[네, 그만할게요]** (“Yes, stop”) stops it.
- There is **nothing for you to do** on this screen. Even if the screen seems frozen for a moment, it is still working as long as the progress bar is there.

**④ Finish screen**

| Title | Meaning |
|------|----|
| **설치가 끝났어요!** (“Install finished!”) | Everything went fine (new installs · skipped) |
| **설치가 끝났지만 못 한 것이 있어요** (“Install finished, but some things could not be done”) | A rare case: the run ended with an error and no program left a result (if a program failed, you see “N개가 남았어요”) |
| **설치를 시작하지 못했어요** (“Could not start the install”) | winget (App Installer) could not be run |
| **N개가 남았어요** (“N left”) | Something failed to install, or was skipped for lack of administrator rights |
| **설치를 중간에 멈췄어요** (“Stopped partway”) | You pressed [그만하기]; the rest show “설치 안 함” (“not installed”) (from v1.9.2) |

If the only omissions are due to administrator rights, the title is **“N개가 남았어요”** (“N left”).

- Number boxes: **새로 설치 · 이미 있어서 건너뜀 · 설치하지 못함** (“New install · Already there, skipped · Could not install”) are always shown; **관리자 권한이 필요해서 건너뜀** (“Skipped, needs administrator rights”) only when it applies.
- If anything was updated, one more box, **“최신 버전으로 맞춤”** (“updated to the latest”), appears.
- When something is left, **[마저 설치하기]** (“Install the rest”) appears right below (**[다시 시도]**, “Try again”, if only upgrades failed; **[이어서 설치하기]**, “Continue installing”, if you stopped). If administrator rights are needed, Windows asks once, and in the new window’s confirm screen you press **[설치 시작]** (“Start install”). Programs already there are skipped.
- If something could not be installed, **[도움 요청 글 복사]** (“Copy help text”) appears, and each program gets its own **[○○ 직접 받기]** (“Get ○○ directly”) button (official site; none for Claude Code CLI · Railway CLI).
- When winget is missing, you get **[앱 설치 관리자 받기]** (“Get App Installer”; Microsoft's official address https://aka.ms/getwinget) · **[직접 받기 메뉴 열기]** (“Open the direct download menu”; black window [8]).
- **“이제 이렇게 해보세요”** (“Now try this”), 3 steps: ① get an AI app and open it — **[Claude 받기]** · **[Cursor 받기]** (official download pages) ② log in (if a screen asks you to pay, check the price first) ③ **[문장 복사]** (“Copy the sentence”) and paste the example. Not shown if you stopped or winget is missing.
- Below that: **[VS Code 열어 보기]** (“Open VS Code”, when VS Code is installed) · **[잘 깔렸는지 확인]** (“Check that it installed properly”) · **[처음 쓰는 방법 보기]** (“See how to get started”) · **[설치 기록 파일 열기]** (“Open install record file”; opens the latest `install-report` in Notepad).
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

### 10-2. Using the black-window menu

The black-window menu appears **automatically when the installer window does not open**, from **a button in the installer window**, or when you **run it with `--classic`** ([§8](#8-how-to-run)). The real screen is in Korean; the block below shows each line in English.

```
===========================================================
  Vibe-Coding Environment Kit | One-click AI dev setup
===========================================================

  [1] Beginner install      same 6 as [A] + Claude Code [paid account]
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
| **[1]–[4]** | Installs everything for a level. Before installing, it shows the list · time needed and asks **1=설치 시작 / 2=메인 메뉴로** (“1=Start install / 2=Back to main menu”). Next you choose “이미 설치된 도구 처리 방법” (“How to handle tools already installed”): **[1] 건너뜀 / [2] 업그레이드** (“[1] Skip / [2] Upgrade”) (Enter = 1 Skip). **Nothing is removed during an install**; removing is only in [7]. (Up to v1.9.2 there was also [3] Remove here.) |
| **[A]** | Installs the 5 basics + scoop (6 tools). When done, it **opens the official download pages** for Cursor · Claude Desktop. It does not install Claude Code CLI. Black-window [A] always keeps what you already have (only the installer window offers upgrading) |
| **[5]** | Type numbers separated by commas (e.g. `1,3,8`). **Pressing just Enter = recommended basic pack (1–5)**. It **shows the names of the tools you picked first**, then installs |
| **[V]** | Choose a **specific stable version** of Python/Java/Ruby. If you are not sure, just press Enter (recommended value) |
| **[S]** | Installs **scoop**. Skipped if it is already there. Before installing, it asks for your consent with **1=예 / 2=아니오** (“1=Yes / 2=No”). Security details: [§18](#18-security--data-flow) |
| **[M]** | Installs the **mobile app development environment** (Git · Flutter · Android Studio · adb · scrcpy) and gives an **after-install to-do guide**. Details: [§4](#4-programs-installed-tool-list) |
| **[D]** | **Dev environments by field**: Web / Desktop apps / Mobile (→[M]) / Data·AI·Server / Markdown viewer. After picking a field, choose **[기본] / [전부]** (“[Basic] / [Everything]”). Details: [§4](#4-programs-installed-tool-list) |
| **[6]** | Upgrades whichever of the 30 winget programs the kit handles are **installed on the PC (including ones you installed yourself).** For reference it first shows **every** upgradable program on the PC (only the 30 the kit handles are actually updated) and asks **1=예 / 2=아니오** (“yes / no”), and at the end reports **how many were updated and how many were not**. It does not upgrade npm tools · Claude Code CLI · scoop · Flutter · Docker Desktop · PostgreSQL · C++ build tools. Without administrator rights Node.js · JDK · Go · Android Studio are skipped. |
| **[7]** | Remove one (numbers 1–36) or all. **It first shows the names of what is actually installed and removes only after you type `삭제`** (number 27, PostgreSQL, is the exception — see below). Afterwards it checks each one again and reports **removed / still there / could not check**. ⚠️ **Remove-all also deletes the same programs you installed yourself** (Git · Python · VS Code · Windows Terminal, etc.). Removing Docker also deletes its images · containers · data. The Java · Python · Ruby entries remove the versions the kit handles (Java 8 · 11 · 17 · 21, Python 3.11 · 3.12 · 3.13, Ruby 3.2 · 3.3). ⚠️ **PostgreSQL (number 27) has its own screen: pressing `1` (program only) removes it at once**, and `2` (data too) followed by one more `1` **deletes the database contents for good**. The Android SDK folder is not deleted |
| **[8]** | Opens the official download page in your browser when winget does not work (type the number, or **Ctrl+click** the URL) |
| **[9]** | Checks whether each tool is installed (O/X) and its version |
| **[0]** | Exit |

**Removing is the exception:** you must type the two characters `삭제` (only PostgreSQL is confirmed with numbers, as described for [7] above). Other **yes/no questions** take `1` (yes) / `2` (no); `y`/`n` also work. Pressing only Enter goes back **without running**. But **at the [V] version question, Enter installs the recommended version right away with no confirmation**, and in [5] it picks 1\~5. Wrong numbers are asked again ([5] accepts 1\~30, “pick” in [M] 1\~5, [7] single removal 1\~36).

**Selection screens inside [D]**: move with the **Up/Down arrows and press Enter**, or **press a number and then Enter** (`0` or `Esc` goes back at once). If the arrow screen cannot be used in your environment, it **switches to number input automatically**. The other menus ([1]–[9], [M], etc.) use number input as before.

**One-time first-run guide screen**: when you open it with `--classic`, or when it switched to the black window because the installer window could not open, the first time you see the guide **“처음 오셨나요? 30초만 읽어주세요.”** (“First time here? Please read for just 30 seconds.”) (press any key to go to the menu). It does not appear in a black window opened from a button in the installer window.

**Numbers in [5] Custom install** (pressing only Enter = 1\~5)

| Group | Numbers and names |
|---|---|
| Basic tools | 1 Git · 2 Python 3 · 3 Node.js LTS · 4 VS Code · 5 Windows Terminal · 6 GitHub CLI · 7 PowerShell 7 · 8 pnpm · 9 Ollama · 10 Bun |
| Languages | 11 Java 21 LTS · 12 Flutter · 13 Go · 14 Rust |
| Extra tools | 15 Ruby · 16 PHP · 17 Git LFS · 18 Stripe CLI · 27 uv |
| Mobile | 28 Android Studio · 29 adb · 30 scrcpy |
| npm tools | 19 Vercel CLI · 20 Supabase CLI · 21 Stripe SDK · 22 Resend SDK · 23 Railway CLI · 24 Clerk · 25 Prisma · 26 Uploadthing |

[5] asks whether to **skip / upgrade** what is already there (removing is in [7]), and when needed also installs Node.js for pnpm · Bun · npm tools, and Git for Flutter. Flutter is the exception: [5] does not upgrade it, only skips it.

---

## 11. How it works

The kit takes care of the hard parts by itself. Here is what happens inside, in plain words.

**① How the installer window opens**

1. When you double-click the `.bat` file, the kit makes a temporary folder (`%TEMP%\devkit-dash-RANDOMNUMBER`).
2. A **hidden PowerShell** reads and runs the **screen server code (the `::DB:` lines)** stored at the very bottom of the `.bat` file. This server sends the screen to **an address that can only be reached from inside your own PC (`127.0.0.1`, on a port whose number changes every time)**. It is not an internet site.
3. The server opens **Edge** (or **Chrome** if Edge is missing) as **an app-style window without an address bar** (size 1200×900). This window uses a temporary settings folder only for the kit, so it does not mix with the history · login info of the browser you normally use.
4. When it is ready, the black window closes. If it is not ready within about 30 seconds, the server stops and **it continues in the black-window menu.**

**② When you press a button in the installer window**

1. **[설치하기]·[이걸로 시작하기]·[설치 시작]** (“Install” · “Start with this” · “Start install”): the server runs the same `.bat` file **in a hidden window, in `--gui-run` mode**. This mode goes through **the same install process** as the level installs in the black-window menu, without asking questions (“그대로 두기” (“Leave as is”) = skip, “최신 버전으로 올리기” (“Update to the latest version”) = upgrade, the 4 optional npm tools are skipped, `flutter doctor` is not run).
2. The server reads the progress record that this run leaves behind and turns it into the progress bar and per-program status on the screen. Only **one install at a time** is possible.
3. **Tiles and buttons that open a black window, and [검은 창 전체 메뉴 열기]** (“Open the full black-window menu”): the server opens a new **visible black window** and runs the `.bat` file with `--menu <number>` (the server only accepts 5 · 6 · 7 · 8 · V · S · M · D).
4. **[잘 깔렸는지 확인]** (“Check that it installed properly”): runs, out of sight, the same check as black window [9], and shows the results in a tidy form.
5. On the first screen, the **number of programs already installed** is checked with `winget export` (exports the install list to a file — it only reads), and the **internet connection** with 1 ping to `8.8.8.8` (2.5-second limit).

**③ The install process (same for the installer window and the black window)**

1. **Pre-check** (for level and recommended installs, [V], [M], [D]; not for [5] · [6] · [S]): Windows version → winget → whether you have administrator rights → refresh the package list → internet → free disk space → detect existing Node.js · Python.
2. **Tool install**: each tool is installed from the official winget repository (`--source winget --silent`).
   - If you do not have administrator rights and it is one of the 10 tools that show a permission prompt → **skipped** (left as is if already there).
   - If it is already installed → **skip / upgrade**, as you chose.
   - If a new install fails (winget · npm · Flutter only; not upgrades, scoop, C++ build tools or PostgreSQL) → **1 automatic retry after 5 seconds** → if it still fails, it is marked **`[실패]`** (“failed”) and you are pointed to [8] Direct download. The Claude Code CLI install is not retried automatically.
   - scoop is installed with its official installer, Flutter from its official repository (git), and npm tools with npm.
3. **After-install settings**: Git line endings · pip upgrade (new Python, or update chosen) · turn off npm ads · (levels [1]–[4]) Claude Code CLI · (Intermediate and up) Ollama model guide · (Advanced and up) Rust update (when you chose “최신 버전으로 올리기” (“Update to the latest version”), or Rust does not work yet) and Railway CLI.
   - The Git line-ending and npm ads settings **overwrite existing values.** Claude Code CLI is skipped if a `claude` installed some other way than npm is already there.
4. **Result record**: in the same folder as the `.bat`, it leaves `install-report-DATE.txt` (summary) and `install-log-DATE.txt` (details), and shows a **PATH check** of whether the installed tools are recognized.

**④ How administrator rights are judged**

- The kit treats it as administrator rights only when the result of the Windows command `whoami /groups` has the **“running with elevated rights” mark (`S-1-16-12288`)**. Even if your account is in the Administrators group, if you **just double-clicked**, it is treated as not having administrator rights (because in that state a permission prompt appears during the install).
- **[관리자 권한으로 다시 열기]** (“Reopen with administrator rights”) in the installer window (and [마저 설치하기] on the final screen) reopens the same `.bat` file with “Run as administrator” (Korean: “관리자 권한으로 실행”) and closes the current window. An install in progress keeps its level and upgrade choice and opens straight to the **confirm screen** (it never starts by itself).

---

## 12. Commands

### Commands that open the kit (in a black command window, from the folder with the `.bat`)

| Command | What it does |
|------|--------|
| `dev-one-click-setting-kit.bat` | Opens the **installer window** (same as double-clicking). If it cannot open, it continues in the black-window menu |
| `dev-one-click-setting-kit.bat --classic` | Opens the **black-window menu** without the installer window (one-time first-run guide screen → main menu) |
| `dev-one-click-setting-kit.bat --menu` | Opens the **main menu** directly, without the guide screen |
| `dev-one-click-setting-kit.bat --menu 6` | Goes **straight to that feature** without going through the main menu. Add a main-menu number·letter after it (`1`–`9`, `0`, `A`, `V`, `S`, `M`, `D`). With any other letter, the main menu appears |
| `dev-one-click-setting-kit.bat --gui-run <step> <1/2>` | **This is a command the installer window uses internally. Do not use it yourself.** The install starts right away without any questions (`<step>` = `1` `2` `3` `4` `easy` `check`; the last number `2` = upgrade) |

- With no arguments, the installer window opens. `--resume <step> <1/2>` (an internal value the installer window uses to reopen with administrator rights) also opens the window. With **any other text that is not `--gui-run` · `--menu` · `--resume`**, the black-window menu opens, **the same as `--classic`**.
- How to open a black command window: in File Explorer, open the folder with the `.bat`, type `cmd` in the **address bar** at the top → **Enter**.

### Commands to check after installing (in a new terminal)

With this kit you only use **buttons or menu numbers**, so there are no commands to memorize. After installing, you can check in **a new terminal** that things installed well with the commands below.

```
git --version
python --version
node --version
scoop --version
claude --version
```

- `claude --version` shows a result **only if you installed with levels [1]–[4]** (the Easiest recommended install does not install Claude Code CLI).
- `scoop --version` shows the scoop version.
- A normal result shows versions such as `git version 2.…`, `Python 3.13.…`, and a Node.js number starting with `v`. If you see **`is not recognized`** (or in Korean **`내부 또는 외부 명령`**), open a new terminal; if it is the same, see [§20](#20-troubleshooting).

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

When it succeeds, nothing is printed. Typing `git config --global user.name` alone shows the saved name.

---

## 13. Build · test · release

**If you only use the kit, there is nothing to build.** Get the single `.bat` file and double-click it.

**Summary for maintainers:** there is no build step; the `.bat` file is the release. Only when the installer window screen (`tools/dashboard/`) is changed, re-embed it into the `.bat` with `python tools/dashboard/embed.py`. Releasing goes: check the change → Pull Request → merge into `main` → attach the `.bat` to a GitHub Release. Tests and details are in [docs/DEVELOPER.en.md](./docs/DEVELOPER.en.md).

### Testing — for users (step by step)

1. Run `dev-one-click-setting-kit.bat`
2. In the installer window, **[잘 깔렸는지 확인]** (“Check that it installed properly”), or in the black-window menu, **`[9] 설치 확인`** (“Check install”) → each tool is shown as installed/not installed (`[O]`/`[X]`) with its version
3. If it says installed but the command does not work → open **a new terminal** and check again
4. If something looks wrong, check the **last line** of `install-log-DATE.txt` in the same folder

---

## 14. Changelog summary

Click each line to open it.

<details open>
<summary><b>v1.9.4 (2026-12-28) — current latest Release</b></summary>

- **Changed — the guides were expanded for first-time users.** Added a glossary, what each installed tool is for, your first 5 minutes after installing, and workflow · architecture diagrams; corrected statements that did not match the actual behavior, and the license · terms notes.
- **Fixed — help text in the installer window:** “나중에 지우고 싶어요” (“I want to remove things later”) now says that PostgreSQL is confirmed by number instead of typing `삭제`.
- **Installing and removing work the same as in v1.9.3.** The only changes in the `.bat` are that help sentence and the version line at the top.
</details>

<details>
<summary><b>v1.9.3 (2026-12-28)</b></summary>

- **Security — fake files in the same folder as the setup file no longer run (affects v1.9.2 and older).** A file such as `winget.bat` in your Downloads folder could run instead of the real program. The kit now works from the Windows system folder (seeing `System32` as the path in the black window is normal).
- **Fixed — failures reported as success** (pip · Rust update, the PATH cleanup of Flutter, PostgreSQL data removal), **your own `scoop` folder being renamed**, and in the installer window: sideways scrolling on narrow screens, a wrong “winget missing” message and buttons that did nothing.
- **Changed — nothing is removed during an install.** The “3. Remove” choice in the install questions is gone; removing is only in [7] Remove.
- **Changed — you see the list and type `삭제` before anything is removed** (PostgreSQL has its own numbered confirmation screen). Each item is checked again afterwards: removed / still there / could not check. npm tools can be removed one by one with numbers 29–36 of single removal.
- **Changed — first screen of the installer window** is now built around one big button, with the other ways folded. Removing sits apart under “Manage”. The card “왕초보” (Beginner) is now “AI coding” (black window [1] keeps its name).
- **Added — “N개가 남았어요” (“N left”) with [마저 설치하기] (“Install the rest”)** when something is missing, and a 3-step first use on the final screen (AI app → log in → example sentence).
- **Fixed — update results** are reported as updated / not updated counts and the on-screen wording matches what is really updated. The `install-log` file is appended to instead of overwritten. npm and Claude Code install failures are now counted as failures. Items that could not be checked are reported separately.
- **Fixed — administrator check.** [5] · [6] · [D] chosen directly in the black window now detect administrator rights.
- **Not tested:** a real install and removal on a new PC, the Windows permission prompt (UAC) · SmartScreen, and the Edge app window were not run. The install and removal flows were tested only with fake `winget` · `npm`.
</details>

<details>
<summary><b>v1.9.2 (2026-12-25)</b></summary>

- **Fixed — the guide line on the final screen disappearing and an empty file named `Windows` appearing.**
- **Fixed — no log file when the folder name contains `&` · `^`.** In a folder whose name contains `!`, the kit now explains and stops.
- **Fixed — the Easiest recommended install skipping although you chose “update to the latest”**, and a PC without Python showing it as “installed”.
- **Fixed — installer window**: showing “Install finished” after [그만하기] (“Stop”), buttons not responding after a refused start, staying on “installing” after the helper closed, and the installed list not refreshing. The confirm screen now also shows Claude Code CLI.
- **Fixed — remove menu**: removes only programs whose name matches exactly, removes npm packages before Node.js, keeps the data folder if PostgreSQL removal fails, warns that Docker data is deleted, and more (fixed by code review; **no real removal was run**).
- **Docs** — added the Lucide/Feather icon notice (`THIRD_PARTY_NOTICES.md`) and reorganized the guides.

</details>

<details>
<summary><b>v1.9.1 (2026-12-25)</b></summary>

- **Fixed — the npm step stopping partway**: the Claude Code CLI · Railway CLI installs might not run. A failed npm command could also be shown as success.
- **Fixed — programs just installed on a new PC not being found**: new PATH entries are used in the same run. Windows’ own tools (System32) always run first.
- **Fixed — versions going up although you chose “keep as is”**, and **[3] 제거** (“Remove”) in a level install installing things.
- **Fixed — upgrade result display**: updated · already latest · failed (current version kept) are shown apart. [다시 시도] (“Try again”) in the installer window repeats the run the way you chose it.
- **Fixed — stopping before the final screen when the folder name has `)`**, and the installed check treating a similarly named program as “installed”.
- **Known issues · not checked**: a real install on a new PC, an end-to-end run of [5] select install · [7] remove all in the black window, and a visual check of the changed installer window were not done. npm failures are not counted in the report’s `실패 N개`, and a failed removal is still shown as `[제거]`.

</details>

<details>
<summary><b>v1.9.0 (2026-12-10)</b></summary>

- **Added — installer window (dashboard, stage 1)**: double-clicking the file opens **an app-style window, “개발 환경 설치 도우미” (“Dev Environment Setup Helper”)**, in Edge (or Chrome if Edge is missing). With big buttons you can do the Easiest recommended install · Beginner · Intermediate · Advanced · All-in-one installs, Check install and Help, and it shows in advance how many programs are already installed. It is still a single `.bat` file (the screen · screen server · icon are stored at the end of the file). It opens only inside your PC (`127.0.0.1`), can only be reached with a key newly made for each run, and cleans up automatically when you close the window. If neither Edge nor Chrome can open it, or starting takes more than about 30 seconds, it **switches to the black-window menu automatically** ([§10-1](#10-1-using-the-installer-window-dashboard)).
- **Added — 8 tiles on the first screen**: Direct download · Custom install · Update · Remove · Mobile app dev · Dev environments by field · Install scoop · Version-select install. Pressing one opens a black window and goes **straight** into the first screen of that feature. **[검은 창 전체 메뉴 열기]** (“Open the full black-window menu”) at the very bottom opens the black-window main menu. **Not a single item of the old black-window menu was left out.**
- **Added — ways to run**: `--classic` (black-window menu) · `--menu [number]` (main menu, or straight to that feature) · `--gui-run` (for the installer window only) ([§12](#12-commands)).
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

- **Fixed (important)**: replaced 2 winget names that no longer exist — `Python.Python.3` → `Python.Python.3.13`, `PHP.PHP` → `PHP.PHP.8.4`. These two names are no longer in the winget repository (looked up 2026-11-20), so **Python 3 (levels [1]–[4] · [A] · item 2 of [5] · the default of [V] · [D] Data/AI) and PHP (item 16 of [5] · All-in-one) ended as `[실패]` (“failed”)**. The remove and update lists were fixed too. **With a v1.8.0 or older file, these items may fail** (get the file with Option A in [§5](#5-how-to-download)).
- **Added**: `tools/check-winget-ids.ps1` — a check tool that installs nothing and only **looks up whether** every winget name · download address · npm package used in the `.bat` **still exists** (for maintainers · [§13](#13-build--test--release)).
- **Fixed**: fixed a display error where, after an install finished, the screen showed 2 lines of `연산자 빠짐` (“operator missing”) and the time taken always showed `0분 0초` (“0 min 0 sec”) (the time calculation formula was fixed). This error was unrelated to the install result, and **files from v1.8.0 or older still show it** ([§20](#20-troubleshooting)).
- **Docs**: the Korean/English README was fully checked against the code and real lookup results — corrected download instructions, a per-tool license table (based on the looked-up values), notes on hidden test-only variables, and a cleaned-up list of known issues.
- **Not confirmed**: a **real full install on a new PC** (especially `php -v` for PHP 8.4, and Docker · PostgreSQL · C++ build tools · Android Studio) could not be confirmed. The install call shape and screen flow were tested on 12 paths with a fake winget.
- **Known issue (at the time of v1.8.1 — fixed in v1.9.3)**: the `실패 N개` (“N failed”) number at the top of the install result report **does not include failures of tools installed with npm (Railway CLI, etc.).** A failed tool is shown correctly as `[실패]` (“failed”) in the list further down the report, so **use the list to check** ([§20](#20-troubleshooting)).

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

## 15. File / document locations

You only need **one file**, `dev-one-click-setting-kit.bat` (the installer window is inside it). The folder layout of the repository is in [docs/DEVELOPER.en.md](./docs/DEVELOPER.en.md#files-and-documents).

**Main files and folders of the repository**

```text
Dev_One-Click_Setting_Kit/
├─ dev-one-click-setting-kit.bat   the installer (all a user needs)
├─ README.md · README.en.md        guides (Korean · English)
├─ README_EN.md                    note for the old address (moved to README.en.md)
├─ CHANGELOG.md                    change history by version
├─ LICENSE · NOTICE                license and copyright
├─ THIRD_PARTY_NOTICES.md          notices for outside icons (Lucide · Feather)
├─ docs/                           developer notes · screenshots · archived old guides
├─ tools/                          sources and check tools for maintainers
└─ PRD/                            early planning documents (may differ from today)
```

| Who | What to read |
|-----|--------------|
| First-time users | `dev-one-click-setting-kit.bat`, this guide |
| People checking the terms | `LICENSE`, `NOTICE`, `THIRD_PARTY_NOTICES.md` |
| Maintainers | `docs/DEVELOPER.en.md`, `tools/`, `CHANGELOG.md` |

**Files · folders the kit creates while running**

| Name | Location | When it appears | OK to delete? |
|------|------|------------|------------|
| `install-report-DATE.txt` (summary) | Same folder as the `.bat` | When an install finishes | Yes |
| `install-log-DATE.txt` (detail) | Same folder as the `.bat` | When the kit runs from the black-window menu · the installer window's install/check · the tiles and buttons that open a black window | Yes |
| `devkit-dash-RANDOMNUMBER` (folder) | `%TEMP%` | When the installer window opens | Deleted automatically when you close the window |
| `kit-scoop-RANDOMCHARS` (folder) | `%TEMP%` | While scoop is being installed | Deleted automatically when it finishes |
| `devkit_intro_seen` | `%LOCALAPPDATA%` | After you see the black window's first-run notice | Yes (if you delete it, the first-run notice shows again) |
| `DevOneClickKit\devkit.ico` | `%LOCALAPPDATA%` | When you press [아이콘 만들기] (“Make icon”) in the installer window | Yes (delete the shortcut too) |
| `개발 환경 설치 도우미` (“Dev Environment Setup Helper”) (shortcut) | Desktop | When you press [아이콘 만들기] (“Make icon”) in the installer window | Yes (the original `.bat` stays as it is) |
| `scoop.broken-DATE-TIME` (folder) | Next to the scoop folder (usually `%USERPROFILE%`) | Only when, during a scoop install, there was a `scoop` folder left from an earlier install that had stopped | The kit does not delete it. Delete it yourself if you don't need it |
| `develop\flutter` (folder) | `%USERPROFILE%` | Flutter install | Delete it with [7] Remove |

> - The date is **8 digits, year-month-day**, like `20261210`. `install-log` is **appended to** on the same day (v1.9.2 and earlier write it anew). `install-report` is rewritten when an install finishes again, so if you want to keep it, **copy it under a different name**.
> - The result files are listed in `.gitignore`, so they are not uploaded to the repository.

---

## 16. Workflow

Whether you start from the setup window or from the black window, **the part that actually installs is the same file in the same order**. Think of the setup window as a screen that asks the black window to do the work, out of sight.

**Figure 16-1: The order of one installation**

When an installation starts, the kit first looks at your PC, then installs the programs one by one, and finally records the result.

```mermaid
flowchart TD
    P1["① Pre-check"] --> P2["② Install programs one by one"]
    P2 --> P3["③ Automatic settings"]
    P3 --> P4["④ Save two result files"]
    P4 --> P5["⑤ Check installed commands"]
    P5 --> P6["⑥ Open a new terminal and start"]
```

| Step | What happens |
|---|---|
| ① Pre-check | Windows version, winget, administrator rights, package list refresh, internet, free disk space, existing Node.js and Python |
| ② Install | One by one in a fixed order. The screen shows `[성공]` (success), `[건너뜀]` (skipped), `[업그레이드]` (upgraded), `[재시도]` (retry), `[실패]` (failed) |
| ③ Settings | Git line endings, pip update, Claude Code CLI for the level installs, and so on (conditions in [§11](#11-how-it-works)) |
| ④ Result files | `install-report-date.txt` (summary) and `install-log-date.txt` (details) in the same folder as the installer |
| ⑤ Command check | Tools the current window can find are marked `[O]` |
| ⑥ Start | Open a **new** terminal so the newly installed commands are found |

**Figure 16-2: The decision for one program**

For each program the kit checks in this order. It does not install something you already have, and it skips a program that needs a confirmation window when it lacks the rights. Nothing is removed during installation.

```mermaid
flowchart TD
    S["Check one program"] --> Q1{"Already installed?"}
    Q1 -->|"Yes"| K["As you chose: keep or upgrade"]
    Q1 -->|"No"| Q2{"Needs administrator rights you lack?"}
    Q2 -->|"Yes"| N["Skip and say why"]
    Q2 -->|"No"| I["Install with winget"]
    I --> Q3{"Installed?"}
    Q3 -->|"Yes"| OK["Record success"]
    Q3 -->|"No"| R["Try once more after 5 seconds"]
    R --> Q4{"Installed?"}
    Q4 -->|"Yes"| OK
    Q4 -->|"No"| X["Record failure"]
```

| Situation | Result |
|---|---|
| Already installed | "Keep" skips it, "Latest" upgrades it (an upgrade that needs a confirmation window is also skipped without the rights) |
| Not installed, needs administrator rights you lack | Skipped, with the reason |
| Not installed | winget install, one retry after 5 seconds, then `[실패]` (failed) |

scoop (official install script) and Flutter (official repository, downloaded with git) are not on winget and are handled separately. C++ build tools · PostgreSQL · Claude Code CLI are not retried automatically when they fail. A more detailed flow for maintainers is in [docs/DEVELOPER.en.md](./docs/DEVELOPER.en.md#workflow).

---

## 17. Architecture

"Architecture" means **what the thing is made of and how the parts connect**. Everything this kit needs is inside **one** file.

**Figure 17-1: What is inside the one file**

`dev-one-click-setting-kit.bat` contains both the part that installs and the part that draws the window. That is why the setup window opens without downloading another program.

```mermaid
flowchart TB
    subgraph FILE["One installer file (dev-one-click-setting-kit.bat)"]
        ENG["Install engine"]
        SRV["Screen server"]
        UI["Setup window screen"]
        HELP["Helpers: selection screen, password input, scoop setup"]
        ICO["Shortcut icon"]
    end
    ENG -->|"extracts and runs it to open the window"| SRV
    ENG -->|"extracts and runs when needed"| HELP
    SRV -->|"sends the screen"| UI
    SRV -->|"used when making a shortcut"| ICO
```

| Part | Where in the file | What it does |
|---|---|---|
| Install engine | the batch commands | black window menu, pre-check, installation, records |
| Screen server | `::DB:` lines | receives requests from the setup window and runs the engine (only on `127.0.0.1` inside your PC) |
| Setup window screen | `::HT:` lines | the screen with buttons and the progress bar |
| Helpers | `::PS:` `::PG:` `::SC:` lines | selection screen of [D], PostgreSQL password input, scoop setup runner |
| Shortcut icon | `::IC:` lines | the picture of the desktop shortcut |

**Figure 17-2: What connects while it runs**

When you press a button or type a number, the install engine does the work, and programs are downloaded from official sources on the internet.

```mermaid
flowchart TB
    subgraph PC["My PC"]
        USER["User"]
        WIN["Setup window (Edge or Chrome)"]
        SRV["Screen server (127.0.0.1)"]
        ENG["Install engine (.bat file)"]
        LOG["Install record files"]
    end
    subgraph NET["Official sources on the internet"]
        WG["winget repository"]
        NPM["npm registry"]
        FL["Official Flutter repository"]
        SC["Official scoop install script"]
    end
    USER -->|"clicks a button"| WIN
    USER -->|"types a number in the black window"| ENG
    WIN <--> SRV
    SRV --> ENG
    ENG --> LOG
    ENG --> WG
    ENG --> NPM
    ENG --> FL
    ENG --> SC
```

| Connection | Meaning |
|---|---|
| User → setup window ↔ screen server | A button press is received by the server inside your PC (it checks a key and the address) |
| Screen server → install engine | Install and check run hidden; buttons that open a black window run it visibly |
| User → install engine | In the black window you type the number yourself |
| Install engine → official sources | Downloading programs |
| Install engine → record files | `install-report`, `install-log` |

---

## 18. Security / data flow

**Diagram: how information moves during an install from the installer window**

The window's requests stay inside your PC. During an install, programs are downloaded from official sources on the internet (for other connections see “Where does my information go?” below).

```mermaid
sequenceDiagram
    participant U as You
    participant W as Installer window
    participant S as Screen server
    participant E as Install engine
    participant N as Official internet sources
    U->>W: Press the start install button
    W->>S: Install request (with a new key for each run)
    S->>E: Run the .bat in a hidden window
    E->>N: Ask to download programs
    N-->>E: Send installer files
    loop Until the install ends
        W->>S: Ask for progress
        S-->>W: Send new log lines
    end
    E->>E: Apply settings and save records
    W-->>U: Show the result screen
```

In words: you press start → the window sends the request with a key to the server inside your PC → the server runs the `.bat` hidden → it downloads from official sources and installs → the window keeps asking the server for progress and shows the result.

**Administrator rights**

- The kit runs **without administrator rights**. In that case it **skips** the 10 tools that show a Windows permission prompt (UAC) during install (Node.js · Java 8/11/17/21 · Go · Android Studio · Docker Desktop · C++ build tools · PostgreSQL). This is to stop the install from freezing while it waits on a permission prompt that nobody sees.
- If you **run it as administrator** (right-click → “Run as administrator” (“관리자 권한으로 실행”), or the installer window's [관리자 권한으로 다시 열기] (“Reopen with administrator rights”)), it installs **without asking**, including the 10 tools. In this case the installers install programs for the whole PC, so use it **on a PC you trust, after checking that it is the original file**.
- The kit **does not press the Windows permission prompt for you, and it cannot.**

**Security of the installer window (dashboard)**

- **Only inside your PC**: the screen server opens only on the address `127.0.0.1` (it cannot be reached from outside the same PC). The port number is picked at random between 20000 and 60000.
- **A new key every run**: a freshly made random key (16 bytes = 32 hexadecimal digits) is added to the window address every time. If the key is different, or the address's Host is not `127.0.0.1:PORT`, the request is **refused (403)**.
- **Content Security Policy (CSP)**: only scripts inside the screen that carry a freshly made value (nonce) can run, and the screen **does not load fonts · images · scripts from the outside internet** (`default-src 'none'`). The screen is not saved (cached).
- **Does only fixed jobs**: the main requests the screen server accepts are **5 install types** (`1` `2` `3` `4` `easy`) and **the install check** (`check`), **8 black-window openers** (`5` `6` `7` `8` `V` `S` `M` `D`) plus the full menu, **open** (`https://` addresses · install record folder · most recent report · VS Code), **reopen with administrator rights** (only the level to continue and the upgrade choice are passed along; anything else is dropped), and **make shortcut**. Any other value is refused, and **there is no path for running arbitrary commands.**
- **Separate from your usual browser**: the installer window uses a **temporary browser settings folder** just for the kit, so it does not mix with your usual browser's history · cookies · logins. The folder is deleted when you close the window.
- **Hidden PowerShell**: the screen server runs without a window, using `-ExecutionPolicy Bypass` (applies to this run only — it does not change the PC's execution policy setting). Because of this approach, **antivirus software may show a warning** (Windows Defender on the PC used for testing did not block it, but other antivirus programs could not be checked). If it is blocked, use the black-window menu with `--classic`.

**Install sources**

- **Official source only (winget)**: every winget install uses `--source winget` (the official repository run by Microsoft). winget **checks the installer's hash (fingerprint) against the repository record** (whether each installer's developer signature is checked differs from tool to tool).
- **Remote script exception — scoop (1 case)**: scoop is not in winget, so the kit downloads the official installer (`https://get.scoop.sh`, HTTPS · TLS 1.2) to `%TEMP%\kit-scoop-RANDOMCHARS\install.ps1` and runs it. It runs only when you choose **levels [1]\~[4] · Easiest recommended install · [S]** and confirm the start. Unlike winget, **there is no signature check**; only the official source is used. The text the installer prints is saved to `install-log` and the temporary file is deleted. If it does not finish within 10 minutes it stops, and **in that case the printed text is not saved.** If the kit is running as administrator, it adds `-RunAsAdmin`.
- **Setting the scoop step changes**: **only when** the current PowerShell execution policy is **`Restricted`**, it changes the current-user scope to **`RemoteSigned`** (the value scoop requires). If it is already another value, the kit leaves it alone. How to undo: [§9](#9-settings-including-environment-variables).
- **Flutter exception — git repository (1 case)**: Flutter is not in winget, so the kit downloads the official repository (`https://github.com/flutter/flutter.git`, HTTPS, stable) with git. The downloaded Flutter tool **downloads the Dart SDK from Google servers the first time it runs** (no signature check, official source only). It is installed inside your user folder, so administrator rights are not needed.
- **The mobile tools (Android Studio · adb · scrcpy) and [D]'s tools (Obsidian · MarkText · Zettlr · C++ build tools · Docker Desktop · PostgreSQL) all go through winget**. However, the C++ build tools use `--override` to choose the install components, and PostgreSQL uses `--override` to pass the password. **You accept the Android SDK license yourself** (the kit does not accept it for you).
- **What is installed with npm**: the Claude Code CLI (levels [1]\~[4]), the Railway CLI (Advanced · All-in-one), and the npm tools you pick in the black window (Vercel CLI, etc.) come **from the npm registry, not winget** (npm's own package-integrity check applies).

**Passwords · input**

- **PostgreSQL password handling**: the password is taken in a PowerShell input box **without showing it on screen** and passed straight to the installer (winget). **It is not left in the batch file, the kit log, the report, or on screen.** However, the installer may keep it in its own records, and at the moment of installing, other programs on the same PC can see it on the command line. So **do not use a password you use anywhere else.** Only letters and digits are allowed, because special characters break the install command.
- **Hidden test variable — be careful**: if the environment variable `KIT_TEST_PGPW` is set, the kit uses that value without showing the password input screen (for the kit developer's automated tests). **In normal use it should not be set**, and do not put a real password in it. Details and how to check: [§9](#9-settings-including-environment-variables).
- **Minimal, checked input**: what you type in the black window is **menu numbers**, the word `삭제` to confirm removal, and the PostgreSQL password (8\~64 letters and digits). Numbers in [5]·[M] allow only digits · commas · ranges, and any other input is rejected.

**Where does my information go?**

- **The kit sends no data to any server.** The main network actions the kit itself performs are ① a `ping` to check the internet connection (8.8.8.8 — black-window pre-check, the installer window's first screen) ② calling winget · npm ③ downloading the official scoop installer (`get.scoop.sh`) ④ downloading the official Flutter repository (`github.com/flutter/flutter`) ⑤ opening an official download page in your default browser when you press a button. All of them are official sources (other actions are listed under “Also good to know” at the end of this section). Any other connection (Dart SDK · Android SDK, etc.) is made by the installed tools themselves.
- **Installed tools' own traffic**: installed tools (e.g. Flutter · Android Studio · VS Code) may each send **usage statistics or check for updates**. This follows each tool's settings and terms, not the kit.
- **What the report (`install-report`) contains**: only the PC name (COMPUTERNAME) and install results. User names and passwords are not included.
- **What the detailed log (`install-log`) contains**: along with each tool's progress results, it may contain **folder paths that include your user name**, such as text the scoop installer printed or the path of a moved folder. Read it once before sending it to anyone.
- **Help-request text (installer window)**: [도움 요청 글 복사] (“Copy help-request text”) **only copies it to the clipboard**. You decide where to paste it (contents: [§10-1](#10-1-using-the-installer-window-dashboard) ⑥).
- **Privacy**: your Git name/email are **not saved automatically; the kit only shows how to set them**.
- **No secrets**: the code/docs contain no API keys, tokens, or passwords.

**Also good to know**

- Skipping tools that show a permission prompt applies **only to install and update**. **A prompt may appear during removal.**
- The kit **automatically accepts winget's license and terms questions** ([§22](#22-legal--copyright--license--commercial-use)).
- Besides the install and open requests above, the screen server also handles **stop · quit · connection check · status** requests.
- Besides the network actions listed above, the kit runs `pip` upgrade (PyPI), `rustup update`, `flutter --version` / `doctor`, and `winget source update` / `export`; some of these use the internet. Black-window `[A]` opens the Cursor and Claude Desktop pages automatically after installing.

---

## 19. Operational notes

- **Open a new terminal after installing.** Windows that were already open are still in the before-install state and cannot find the commands.
- **Do not close the window during installation.** In the black window, if a download is cut off midway, only that tool fails (if you run it again, what is already done is skipped). If you close the installer window, the install keeps going where you cannot see it, so **do not open it again until it finishes** (the same install could run twice at the same time).
- **Running it many times is safe.** For anything already installed, the default is “건너뜀” (“Skip”) — in the installer window, “그대로 두기” (“Leave as is”).
- **Installing without administrator rights leaves out 10 tools.** In particular, **if Node.js is left out**, Claude Code CLI · npm tools are not installed either. If the result shows “관리자 권한이 필요해서 건너뜀” (“Skipped because administrator rights are needed”), press **[마저 설치하기]** (“Install the rest”) or reopen with administrator rights and do the same install.
- **On work · school PCs**, winget · PowerShell may be blocked by security policy → the black window may open instead of the installer window, or the install may fail. Use `[8] 직접 다운로드` (“Direct download”), and if that still does not work, ask your IT staff (it is a permissions problem that the user cannot solve).
- **Antivirus may block the `.bat` or the hidden PowerShell.** After confirming that the file came from the official repository, add it to the allow list, or use the black-window menu with `--classic`.
- **Log · report files** are created next to the `.bat` with date-based names, and **if you run it again on the same day, `install-log` is appended to and `install-report` is written anew** ([§15](#15-file--document-locations)). You can delete them if you do not need them.
- **When you send a report · log to someone**, be aware that it contains your PC name, and the log may contain folder paths that include your user name. Passwords are not included.
- **Flutter is installed in `%USERPROFILE%\develop\flutter`.** If another folder already exists there, the kit does not overwrite it and reports a failure. Flutter's official docs recommend a location whose path has no **spaces or special characters**, and the first run takes a few minutes because it downloads the Dart SDK (hundreds of MB).
- **The mobile environment ([M]) is large.** It takes about 10GB of disk and 30\~40 minutes to install, and Android Studio **downloads more SDK parts on its first launch**. The Android emulator runs fast only when your PC's virtualization is turned on; if you connect a real phone by USB, it works without virtualization.
- **scoop is installed automatically along with the level installs and the Easiest recommended install** (it is included in the list shown before starting). If you do not want it, use [5] 선택 설치 (“Custom install”).
- **If you move the `.bat` file**, you need to make the Desktop shortcut again ([§6](#6-how-to-install)).
- **On English (non-Korean) Windows**, the black-window menu text may look garbled (known limitation).

- **[7] remove-all also deletes programs you installed yourself.** If the list contains something you were already using, do not type `삭제` — cancel.

---

## 20. Troubleshooting

**Installer window (dashboard)**

| Symptom | Cause (possible) | What to do |
|------|-------------|------|
| Instead of the installer window, you see **“대시보드를 열지 못해 예전 방식[검은 창]으로 엽니다.”** (“Could not open the dashboard, so opening the old way [black window].”) | Edge · Chrome is not installed / it was not ready within about 30 seconds / antivirus · company security policy blocks the hidden PowerShell | **You can simply keep using the black-window menu** (the install features are the same). If you want to use the installer window, check that Edge is installed, and check your antivirus history to see whether it blocked something |
| The installer window shows **“화면을 준비하지 못했어요”** (“Could not get the screen ready”) | A problem while loading the screen | Close the window and double-click the file again. If it keeps failing, use the black-window menu with `dev-one-click-setting-kit.bat --classic` ([§8](#8-how-to-run)) |
| **“연결이 끊겼어요. 창을 닫고 다시 열어 주세요.”** (“The connection was lost. Please close the window and open it again.”) | The screen server running in the background has ended or stopped | Close the window and double-click the file again |
| **“설치 도우미와 연결이 끊겼어요”** (“Lost the connection to the helper”; from v1.9.2) | The screen server is off and did not answer 3 times | Close the window and double-click again. The install may not have finished, so run the install check |
| Stops right away with a notice about the exclamation mark (from v1.9.2) | The folder name contains `!` | Move to another folder and run again |
| **“이미 다른 작업이 진행 중이에요.”** (“Another task is already in progress.”) | An install · check you started earlier is still running | Wait until it finishes, then press again |
| The first screen says **“인터넷 연결을 확인해 주세요”** (“Please check your internet connection”), but your internet works | The kit checks by sending a ping to `8.8.8.8`; on networks that block ping, such as company networks, it can look like this even when the internet works | If your internet works, you can go ahead (for the installs, winget connects directly) |
| The Desktop icon notice bar does not appear | A shortcut with the same name, **“개발 환경 설치 도우미”** (“Dev Environment Setup Helper”), already exists on the Desktop | Use that shortcut. If you moved the `.bat`, delete the shortcut and make it again ([§6](#6-how-to-install)) |
| The taskbar · window icon shows the default shape instead of the picture | Whether the icon changes in a real Edge window could not be confirmed (unconfirmed) | It has nothing to do with the install features |

**Install results**

| Symptom | Cause (possible) | What to do |
|------|-------------|------|
| **“관리자 권한 필요 · 건너뜀”** (“Administrator rights needed · skipped”), and `[관리자 권한 필요]` (“administrator rights needed”) in the report | You ran it without administrator rights, so the 10 tools that would show a Windows permission prompt (UAC) were skipped (normal behavior) | Press **[마저 설치하기]** (“Install the rest”) on the final screen, or right-click the file → **“Run as administrator”** (“관리자 권한으로 실행”), then do **the same install** again → only the skipped ones are installed |
| The `claude` command is not found in a new terminal | ① The Easiest recommended install does not install Claude Code CLI ② Without administrator rights, Node.js was skipped, so there is no npm (files of v1.9.0 or older skip it without any notice on screen) | ① Install AI coding (black window [1]) or higher ② Reopen with administrator rights and do the same level install |
| In Advanced · All-in-one, only Railway CLI shows `[실패]` (“failed”) | There is no Node.js (npm) (it was run without administrator rights), or an internet problem | Run it again with administrator rights, or check your internet and run it again |
| scoop `[실패]` (“failed”) — **“설치 파일을 인터넷에서 받지 못했습니다.”** (“Could not download the install file from the internet.”) | The internet connection · a security program blocks access to `get.scoop.sh` | Check your internet · security program, then run it again |
| scoop `[실패]` (“failed”) — **“scoop 설치 파일이 설치 없이 끝났습니다.”** (“The scoop install file ended without installing.”) | The official installer stopped on its own | The `[scoop]` lines in the `install-log` file contain the reason the installer left. Official guide: https://scoop.sh |
| scoop `[실패]` (“failed”) — **“10분 안에 끝나지 않아 멈췄습니다.”** (“Stopped because it did not finish within 10 minutes.”) | The internet is very slow | Check your internet and run it again |
| scoop `[실패]` (“failed”) — **“이전에 멈춘 scoop 폴더를 옮기지 못했습니다.”** (“Could not move the scoop folder left by an earlier stopped install.”) | Another program (an open File Explorer · terminal, etc.) is using that folder | Close the windows that are using that folder and run it again |
| scoop `[건너뜀]` (“skipped”) — **“scoop 폴더가 이미 있어 그대로 두었습니다.”** (“A scoop folder already exists, so it was left as is.”) | scoop itself is there, but the file used to run it (`shims\scoop.cmd`) is missing, or the folder holds other files you put there. The kit does **not delete or move** such a folder | Check with `scoop --version` in a new terminal. If that does not work, see the official scoop guide (https://scoop.sh), or, if you do not need the folder, rename it yourself and install again |
| A `scoop.broken-DATE-TIME` folder appears in your user folder | The kit moved the leftovers of an earlier stopped scoop install there **instead of deleting them** | Once the new scoop works well, you do not need this folder. You may delete it yourself |
| Only Python 3 or PHP shows `[실패]` (“failed”) | An old file (v1.8.0 or older) uses names (`Python.Python.3`, `PHP.PHP`) that no longer exist in the winget repository | Get the latest file with **Option A (ZIP)** in [§5](#5-how-to-download) and run it again. If you are in a hurry, in **[V]**, **pick** `1` (3.13) **yourself** for Python, and for PHP use **[8] 직접 다운로드** (“Direct download”) |
| After the install finishes, 2 lines of `연산자 빠짐` (“Missing operator”) appear and the elapsed time shows `0분 0초` (“0 min 0 sec”) | An error in the formula that calculates the elapsed time (v1.8.0 or older) | **You can ignore it.** It does not affect whether installs are judged a success or failure. **It is fixed from v1.8.1**, so if you see this, your file is old — get the latest file from [§5](#5-how-to-download) ([§14](#14-changelog-summary)) |
| The top of the report says `실패: 0개` (“Failed: 0”), but the list below has a `[실패]` (“failed”) line | Known issue up to v1.9.2: npm tool failures are not counted in the top number (fixed in v1.9.3) | **The `[실패]` lines in the list below are accurate.** Fix the cause, then run the kit again (tools that already succeeded are skipped) |
| PHP finished installing, but `php -v` does not work in a new terminal | PHP 8.4 is installed as a compressed file (zip), so registering the command may be late or may not happen (not confirmed with a real install) | Open a new terminal again and check → if it does not work, see the status with **[9] 설치 확인** (“Check install”), and if it still does not work, install it with **[8] 직접 다운로드** (“Direct download”) |
| In a level install you chose “[3] 제거” (“Remove”), but it installed instead | In files of v1.9.0 or older, [3] in the level menu tries to install first (fixed in v1.9.1) | To remove, use main menu **[7] 제거** (“Remove”) (**[제거]** at the bottom of the installer window). From v1.9.3 there is no [3] Remove during an install |
| You ran it again on the same day and the `install-log` contents disappeared | Up to v1.9.2 the file for the same day is written anew (v1.9.3 and later append) | Copy any record you want to keep under a different name |
| An empty file named `Windows` appears and one guide line is missing on the last screen | A bug in v1.9.1 and older (fixed in v1.9.2) | You may delete that file |

**Black window · installing in general**

| Symptom | Cause (possible) | What to do |
|------|-------------|------|
| A blue warning window (SmartScreen) | A Windows protection feature | **[More info] → [Run anyway]** (on Korean Windows: **[추가 정보] → [실행]**) (normal) |
| `[오류] winget[앱 설치 관리자]을 실행할 수 없습니다.` (“winget (App Installer) cannot be run”) / “winget(앱 설치 관리자)을 찾지 못했어요” (“Could not find winget (App Installer)”) | App Installer is missing | Install **“App Installer”** (“앱 설치 관리자”) from Microsoft Store, or https://aka.ms/getwinget. Also check in Windows Settings, **App execution aliases**, that winget (App Installer) is turned on. If you are in a hurry, **[8] 직접 다운로드** (“Direct download”) |
| The window suddenly closes during installation | An error occurred | Check the **last line** of `install-log-DATE.txt` in the same folder |
| Only one particular tool fails to install | A temporary network · policy · winget error | It retries automatically once. If it still fails, use **[마저 설치하기] · [직접 받기]** (“Install the rest” · “Download directly”) in the installer window, or **[8] 직접 다운로드** (“Direct download”) |
| Only Flutter fails to install | No Git · network · a folder already exists at the install location | Do what the reason on screen says (install Git / rename the folder), then run it again. If it was the “first run check failed” message, running again skips it as “already installed”, so run `flutter --version` in a new terminal to check. If it still fails, **[8] 직접 다운로드** (“Direct download”) |
| `flutter doctor` shows Android warnings/errors | Android Studio has not been launched yet · licenses not accepted · SDK location | Follow the order in **[M] → [4]**: run Android Studio once → `flutter doctor --android-licenses` → if needed, `flutter config --android-sdk` |
| In [D], the arrows do not move or the screen looks strange | On some PCs the arrow screen does not suit the type of console | You can also **press a number and then Enter** (it sometimes switches to number mode by itself). If it stays strange, set the environment variable `KIT_NO_ARROW=1` |
| C++ build tools · Docker · PostgreSQL · Android Studio · Node.js · JDK · Go were not installed | It was not run with administrator rights | Right-click the file → **“Run as administrator”** (“관리자 권한으로 실행”), then install again |
| `cargo build` with Rust fails (`link.exe` not found) | The C++ build tools are missing | Install them from **[D] → 데스크톱 앱 개발** (“Desktop app development”) (administrator rights needed · the PC may need a restart after installing) |
| After installing, `[확인실패]` (“verification failed”) or "실제로 확인하지 못했습니다" (“could not actually confirm”) appears | It is right after installing, so it is not in the list yet, or it was really not installed | Open **a new terminal** and check again with [9] 설치 확인 (“Check install”). If it keeps showing X, check `install-log-DATE.txt` and use [8] 직접 다운로드 (“Direct download”) |
| You forgot the PostgreSQL password | It requires editing a settings file, which is hard for beginners | **Only if it is for practice and the database contents can be thrown away:** black window [7] → remove one → `27` → `2` (data too) → `1` once more → install again with [D] and enter a new password. **Deleted database contents cannot be recovered** |
| A notice like `1부터 30 사이의 숫자만…` (“only numbers from 1 to 30”) | You typed something other than numbers and commas, or a number out of range | Type like `1,3,6` ([5] 1\~30, “pick” in [M] 1\~5, [7] single 1\~36) |
| An `adb server version doesn't match` message | adb is in two places (installed by the kit + built into Android Studio) with different versions | Type `adb kill-server`, then try again |
| It does not install even as administrator | Antivirus blocks the `.bat` or the install | **Do not turn off your antivirus or real-time protection.** Take a screenshot (including the antivirus notice), check that the file came from the official repository, and ask someone who knows computers or your IT staff for help. You can also get programs one by one from their official sites with **[8] 직접 다운로드** (“Direct download”) |
| **The black-window menu text looks garbled** | **English (non-Korean) Windows** | It is normal on Korean Windows. On English Windows, this is a known limitation |
| A low disk space warning | Not enough free space | Free up space and run again (thresholds in the [§3](#3-prerequisites) table) |

> When you report an error or ask for help: sending the installer window's **[도움 요청 글 복사]** (“Copy help-request text”), or `install-log-DATE.txt` along with it, makes the cause easier to find. **Read it once before sending** — it may contain your PC name and folder paths that include your user name (no passwords are included).

---

## 21. FAQ

**Q. I have never coded. Can I use this?**
Yes. Double-click the file and just press the big blue button **[이걸로 시작하기]** (“Start with this”) in the installer window, then press **[설치 시작]** (“Start install”) and a basic environment is set up. If the PC had no Node.js, also press **[마저 설치하기]** (“Install the rest”) on the final screen ([§7](#7-quick-start-3-minute-summary)). In the black-window menu, press **[A]**.

**Q. Is the installer window a website? Does my information go outside?**
No. The installer window is **a screen that opens only inside your PC** (`127.0.0.1`), and it opens only with a new key made each time you run the kit. The kit does not send your information to a server. For details, see [§18](#18-security--data-flow).

**Q. I like the old black-window menu better.**
Press **[검은 창 전체 메뉴 열기]** (“Open the full black-window menu”) at the very bottom of the installer window, or open the kit with `dev-one-click-setting-kit.bat --classic` from the start ([§8](#8-how-to-run)). Not a single item of the black-window menu has been left out.

**Q. How do I update · remove · do a custom install in the installer window?**
Press **[업데이트]** (“Update”) or **[제거]** (“Remove”) under **“관리”** (“Manage”) at the bottom of the first screen; for picking tools, open **“다른 방법으로 설치하기”** (“Other ways to install”) and press **[선택 설치]**. A black window opens and that feature starts right away.

**Q. Can I run it again?**
Yes. For anything already installed, the default is **건너뜀** (“Skip”) — in the installer window, “그대로 두기” (“Leave as is”) — so it is safe.

**Q. Do I really need administrator rights?**
No. It runs and installs most things without administrator rights. However, the **10 tools** that show a Windows permission prompt (UAC) during installation (Node.js · Java · Go · Android Studio · Docker Desktop · C++ build tools · PostgreSQL) are skipped. To install everything, **run it as administrator** ([§4](#4-programs-installed-tool-list)).

**Q. A “Do you want to allow…?” (“허용하시겠습니까?”) window appears during installation.**
It is a normal window where Windows asks for your permission. Just press **[Yes]** (“예”). This kit cannot press that window for you.

**Q. Does the Easiest recommended install also install Claude Code?**
No. The Easiest recommended install installs only the 5 basic tools and scoop. If you need **Claude Code CLI** for the terminal, install **AI coding** (black window [1]) or higher. Claude Code needs a paid plan (or API billing) (Node.js is needed, so running as administrator is recommended). The chat app **Claude Desktop** is downloaded from the official page with **[Claude 받기]** (“Get Claude”) on the final screen.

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
The **[제거]** (“Remove”) button at the bottom of the installer window (= black window **[7]**) → one or all. You see the list and type `삭제` before anything is removed (PostgreSQL is confirmed with numbers). **Remove-all also deletes the same programs you installed yourself**, and it does not remove scoop · Claude Code CLI · PostgreSQL · C++ build tools (to remove them yourself see [§6](#6-how-to-install)).

**Q. Do I really need the internet?**
Yes. winget downloads the tools from the internet.

**Q. Does it work on macOS/Linux?**
No. It is **Windows only**.

**Q. I downloaded it from Releases, but the installer window does not appear.**
The installer window is included **from v1.9.0**. **If you got v1.8.1 or older, it has no installer window** (black-window menu only). Download it again from [§5](#5-how-to-download) with **the latest Release (v1.9.3 or later)** or **Option A (ZIP)**. (The v1.8.0 Release has no `.bat` file attached.) If you have v1.9.3 or later and still only see the black window, Edge · Chrome could not be opened or startup was slow, so it switched to the black-window menu automatically ([§10-1](#10-1-using-the-installer-window-dashboard)).

**Q. Which versions of Python and PHP are installed?**
Python **3.13** and PHP **8.4**. Choose other Python versions (3.11/3.12) in **[V]**. For details, see [§4](#4-programs-installed-tool-list).

**Q. The install finished, but the text `연산자 빠짐` (“Missing operator”) appears. Did it fail?**
No. It is a display error in the part that calculates the elapsed time, and it has nothing to do with the install result. **It is fixed from v1.8.1**, so if you see it, your file is old. See [§20](#20-troubleshooting).

**Q. Can I trust this file and run it?**
The `.bat` is **a text file that you can open and read in Notepad** (right-click → Notepad). The `::DB:` · `::HT:` lines at the very bottom are the installer window's server and screen, and an easy-to-read original with the same content is in `tools/dashboard/`. Tools are downloaded only from official sources (winget, etc.), and the kit does not send personal information to a server (details in [§18](#18-security--data-flow)). However, this kit comes with **no warranty (AS-IS)**, so on a work or school PC, check with your security staff first.

**Q. Can I use it at work or in class? Do I have to pay?**
The kit itself is **free**, and because it is Apache 2.0, commercial use is also possible within its conditions. However, **each tool it installs has its own terms**, and some (e.g. Docker Desktop for work use at large companies, Typora) may have conditions or costs. Check [§22](#22-legal--copyright--license--commercial-use).

**Q. Does update ([6]) also upgrade programs I installed myself?**
Yes. If a program the kit handles is on your PC, it is upgraded no matter who installed it. Choose `2` (no) if you do not want that.

**Q. The diagrams show as text, not pictures.**
The program you opened the file with does not support Mermaid. View it on GitHub, or read the table and explanation under each diagram.

---

## 22. Legal / copyright / license / commercial use

> **Caution (disclaimer):** This section is **general information for reference only**, and **no legal effect is guaranteed.** Final decisions and responsibility for use · modification · redistribution · commercial use are **the user's own**. For important decisions such as commercial distribution or delivery, **consulting a lawyer or other professional is recommended**.

**At a glance (plain words)**

| What you want to do | Allowed? | What you must keep to |
|-------------|:----:|-----------|
| **Just use this kit** personally, at a company or at school | Allowed | Installed programs follow their own terms, and **some cost money or are restricted at companies** (see 3 below) |
| **Modify · copy · fork** | Allowed | Put a **note that you changed it** in changed files; keep the copyright and license notices |
| **Redistribute** (including handing it out to students and using it as teaching material) | Allowed | Give **LICENSE · NOTICE · THIRD_PARTY_NOTICES.md** with it, and do not delete the copyright/license text inside the `.bat` |
| **Sell it · include it in a paid service · deliver it to a company/client** | Allowed within the Apache 2.0 conditions | The installed programs' licenses are separate. If you promise warranty or support, do it **only in your own name and at your own responsibility** (Apache 2.0 §9; it must not look as if the original author guarantees it). For deliveries that involve a contract, **legal review is recommended** |
| **Use the “SoDam AI Studio” name/logo as if it were your own product's name** | **Not allowed** | You may only **state the source truthfully**, e.g. “the original is a kit by SoDam AI Studio” |
| **Tell people** that this kit's license **also applies to the programs it installs** | **Must not** | Each program has its own license |
| **Present it as having an official partnership, sponsorship or endorsement** with Google, Microsoft, Anthropic, etc. | **Must not** | This kit is an independent tool |

### 1) License of this kit

- **Apache License 2.0** — Copyright © 2026 **SoDam AI Studio**. Full text: [LICENSE](./LICENSE) (the official Apache 2.0 text, with **only the copyright field in the appendix** filled in with “SoDam AI Studio”); copyright and third-party notices: [NOTICE](./NOTICE) · [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md).
- **What it covers**: the **code · documents · icon drawing** made in this repository. **What it does not cover**: the programs the kit installs (see 3), and those small button icons in the installer window that **come from Lucide/Feather** (see 2), and the **default Pandoc styling** inside the old HTML guides in `docs/archive/`.
- Permits: **free use, modification and distribution, and commercial use**. Conditions: when distributing, **include a copy of the license**, **give notice of changes**, and keep the copyright notices (including the NOTICE content). Limitation: **trademark rights** are not granted. Warranty: **no warranty (AS-IS)** — except where the law says otherwise (such as deliberate or grossly negligent acts) or something was agreed in writing, the author and contributors are not liable for damage caused by use (Apache 2.0 §7–8).
- **Older versions**: **v1.0.0 \~ v1.2.1** were published under the **MIT** license; from the **v1.5.0 Release** it is Apache 2.0 (there is no v1.3.0 or v1.4.0 Release). Rights you received under MIT for those older files remain.
- The `.bat` file carries the copyright/license header near its top, so **the header goes along with the file.** When you redistribute, **also give a copy of LICENSE and NOTICE** (Apache 2.0 §4). The installer window's screen, server and icon are inside this file too.

### 2) Third-party drawings inside the installer window (Lucide / Feather)

- Some of the small icons in the installer window (shield · folder · Wi-Fi · power · drive · question mark · terminal, etc.) are [Lucide](https://lucide.dev) icons (some originally from Feather). **Lucide is under ISC and the Feather-derived parts under MIT**; the copyright notices and full texts are in [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md) and near the top of the `.bat`.
- The **app icon** of the Desktop shortcut and the installer window (`icon_mark.svg` · `icon16~256.png` · `devkit.ico` in `tools/dashboard/`, and the `::IC:` lines inside the `.bat`) was newly drawn for this project.
- ⚠️ This notice is included **from v1.9.2**. The **v1.9.0 · v1.9.1** Release files, which have the installer window icons, lack the Lucide/Feather notice.

### 3) Licenses and costs of the installed programs (important)

- This kit **does not distribute the programs itself**. It downloads each program's official installer via winget (or the official repository, official install script, or npm) and installs it.
- ⚠️ The kit **automatically agrees to winget's license and terms questions** (`--accept-package-agreements` · `--accept-source-agreements`). **Check the conditions below before you install.**
- Looked up on **2026-12-25 to 12-28** (versions and license names from `winget show`, conditions from each official document). Conditions can change at any time.

**Must check for company or work use**

| Program | Personal | Conditions for companies / work | Official document |
|---|---|---|---|
| Docker Desktop (`[D]`) | Free | Free for companies with **fewer than 250 employees AND less than USD 10 million** annual revenue, for education and non-commercial open source. **Other companies and government bodies need a paid subscription** | [Docker](https://docs.docker.com/subscription/desktop-license/) |
| C++ build tools (Visual Studio Build Tools, `[D]`) | An individual developer can use the free Community license (including apps to sell) | **A Visual Studio license is required** (without one you may only compile the open-source C++ parts your app needs). An organization may use the free Community edition for **at most 5 people at the same time**. Organizations with more than 250 PCs/users or more than USD 1 million annual revenue cannot use it, except for open source · VS extensions · Windows drivers · SQL Server development · education | [Build Tools](https://visualstudio.microsoft.com/license-terms/vs2022-ga-diagnosticbuildtools/) · [Community](https://visualstudio.microsoft.com/license-terms/vs2022-ga-community/) |
| Typora | **Paid** (15-day trial) | USD 14.99 plus tax (up to 3 devices per person). **The trial may not be used for work (commercial use).** The kit does not install it; it only opens the official page | [Typora](https://support.typora.io/License-Agreement/) |
| Claude Code CLI | **Not usable on the free plan** | Needs a Pro · Max · Ultra · Team · Enterprise subscription, a Console (API) account, or billing through a third-party provider such as Amazon Bedrock · Google Cloud · Microsoft Foundry. Anthropic's terms apply | [Legal](https://code.claude.com/docs/en/legal-and-compliance) · [Pricing](https://claude.com/pricing) |
| Android Studio · adb | Free | You must accept the Android SDK license (yourself); the SDK is only for developing Android apps and may not be redistributed. For adb, check the SDK terms as well as the winget label (Apache-2.0) | [SDK terms](https://developer.android.com/studio/terms) |
| VS Code (Microsoft build) | Free | No limit on staff or revenue. No renting or offering it as a stand-alone service. Extensions have their own licenses | [VS Code](https://code.visualstudio.com/license) |
| Ollama | Free (running on your PC) | Cloud features are paid. The terms require you to be **18 or older**. **Each AI model has its own license** (the kit mentions llama3.2, under the Llama 3.2 Community License, and gemma3, under the [Gemma Terms of Use](https://ai.google.dev/gemma/terms), which has use restrictions) | [Terms](https://ollama.com/terms) · [Pricing](https://ollama.com/pricing) |
| Obsidian | Free | Free at work too (the commercial license is optional) | [Obsidian](https://obsidian.md/license) |

**Other winget programs** (license names as labelled in winget · version looked up)

| Program | Version | License |
|---|---|---|
| Git | 2.56.1.2 | GPL-2.0 |
| Git LFS · GitHub CLI · PowerShell · Windows Terminal | 3.8.1 · 2.108.0 · 7.7.1.0 · 1.25.3551.0 | MIT |
| Node.js LTS · Bun · MarkText | 26.15.1 · 1.5.0 · 0.24.0 | MIT |
| pnpm | — | MIT ([repository](https://github.com/pnpm/pnpm/blob/main/LICENSE)) |
| Python 3.11 / 3.12 / 3.13 | 3.11.9 / 3.12.10 / 3.13.17 | PSF-2.0 |
| Java (Eclipse Temurin 8 · 11 · 17 · 21) | 8.0.514.1 · 11.0.33.101 · 17.0.21.102 · 21.0.13.102 | GPL-2.0 with Classpath Exception |
| Go · Ruby (RubyInstaller + DevKit) | 1.27.5 · 3.3.14-1 / 3.2.11-1 | BSD-3-Clause (Ruby itself is under the Ruby License or BSD-2-Clause; DevKit (MSYS2) components have their own licenses) |
| Rust (rustup) · uv | 1.29.3 · 0.14.0 | Apache-2.0 or MIT |
| scrcpy · Stripe CLI | 5.1 · 1.57.0 | Apache-2.0 |
| PHP | 8.4.29 | PHP License 3.01 |
| PostgreSQL | 17.12-4 | PostgreSQL License |
| Zettlr | 4.11.1 | GPL-3.0 |

**Things downloaded from outside winget**

| Item | Source | License |
|---|---|---|
| Flutter · Dart | Official Flutter repository (git) | [BSD-3-Clause](https://github.com/flutter/flutter/blob/master/LICENSE) |
| scoop | Official install script (`get.scoop.sh`) | [Unlicense or MIT](https://github.com/ScoopInstaller/Scoop/blob/master/LICENSE) |
| Vercel CLI · Supabase CLI · Stripe SDK · Resend SDK · Railway CLI · Clerk · Prisma · Uploadthing | npm | In order: Apache-2.0 · MIT · MIT · MIT · ISC · MIT · Apache-2.0 · MIT |

> ⚠️ The **Clerk** package in the list (`@clerk/clerk-sdk-node`) has **reached end of support** (2025-01-10, per npm). For new work use the current package in the [Clerk docs](https://clerk.com/docs).

**Programs for which the kit only opens the official page** (the kit does not install them)

| Program | Conditions checked on 2026-12-25 to 12-28 |
|---|---|
| Claude Desktop | A free plan exists. Anthropic terms |
| GitHub Desktop | The app is MIT. A GitHub account follows GitHub's terms |
| LM Studio | Free for personal and internal business use. No resale or service-bureau use |
| Warp | A free plan exists. Using your own AI keys is limited to organizations of up to 10 people; larger ones pay |
| Cursor | The official pricing page redirects to `grok.com` (the site shows “Cursor is now Grok Build”, so the service name, pricing and terms may be changing). Check the [terms](https://cursor.com/terms-of-service) before downloading |
| Windsurf | Renamed to **Devin Desktop** on the official site. The [terms](https://cognition.com/terms-of-service) speak of use for “internal business purposes”; whether personal use is covered **could not be confirmed** |
| Typora | See the table above (paid) |

### 4) Terms of internet services

- Even when an npm tool (the command program) is free open source, **the service you connect to** has its own terms and prices.
- **Vercel's free (Hobby) plan allows only “personal or non-commercial use”** ([terms](https://vercel.com/legal/terms)). For commercial projects, check the paid (Pro) plan. Content on Hobby or trial Pro **may be used for AI training** (you can turn this off in settings), and the terms require you to be **16 or older**.
- Pricing pages: [Supabase](https://supabase.com/pricing) · [Stripe](https://stripe.com/pricing) · [Resend](https://resend.com/pricing) · [Railway](https://railway.com/pricing) · [Clerk](https://clerk.com/pricing) · [Uploadthing](https://uploadthing.com/pricing)

### 5) Trademarks and affiliation

- The **names and logos** of Android · Google · Google Chrome · Flutter · Git · Python · Node.js · Visual Studio Code · Microsoft · Microsoft Edge · Windows · Visual Studio · Docker · PostgreSQL · Obsidian · Typora · Cursor · Rust · Claude (Anthropic), etc. are **trademarks of their respective owners**. This kit is an **independent tool with no affiliation, sponsorship or endorsement relationship** with them; the names are used **only to tell you what is installed or opened**.
- The “SoDam AI Studio” name/logo is not licensed for use under Apache 2.0. This document did not check whether it is a registered trademark.

### 6) Checklist before commercial use

1. When handing out the kit: include LICENSE · NOTICE · THIRD_PARTY_NOTICES.md and mark your changes.
2. When installing on company PCs: the **“Must check for company or work use”** table above (especially Docker Desktop · C++ build tools · Claude Code · Android SDK).
3. When putting your service online: the hosting service's terms (for example, Vercel Hobby is non-commercial).
4. Apps you make: the terms for AI-generated code (ownership, restrictions), licenses of fonts · images · audio, app store terms.
5. If you handle personal data: the [Personal Information Protection Act (Korea)](https://www.law.go.kr/%EB%B2%95%EB%A0%B9/%EA%B0%9C%EC%9D%B8%EC%A0%95%EB%B3%B4%EB%B3%B4%ED%98%B8%EB%B2%95) and other applicable laws.

**What you must not do**

- Anything marked “Not allowed / Must not” in the “At a glance” table above
- Posting **other people's personal data, non-public material, client information or internal documents** in this repository's documents, screenshots, issues or PRs
- **Posting reports, logs or help-request text in public places as they are** (they may contain your PC name and folder paths with your user name)

### 7) AI-assisted authoring · external material

- Parts of this repository's code, documents and app icon were **written or edited with the help of an AI tool (Anthropic Claude)**. Copyright ownership and scope of protection of AI output, and possible resemblance to existing works, differ by country and case, so **legal/expert review is needed**.
- **Fonts**: the installer window only calls, by name, fonts built into Windows (Segoe UI, Malgun Gothic). It includes no font files and downloads none.
- **Screen pictures in this guide** (`docs/images/`) were taken with **made-up sample data** (no real PC information). Email addresses in the docs are fictional examples.
- The `PRD/` folder holds **early planning documents** generated with an AI tool; they may differ from the current implementation.
- The installer window only opens Edge (or Chrome) **already installed** on your PC; it does not install or distribute a browser.

### 8) When you send changes or suggestions

- Changes or suggestions you send to this repository are **treated as provided under the Apache 2.0 terms unless the sender clearly states otherwise** (a separate agreement, if any, comes first — Apache 2.0 §5).

### 9) Items needing legal/expert review

- Scope of liability and warranty wording when this kit is included in contract-bound deliveries or paid services
- Copyright ownership and scope of protection of AI-assisted output (code · documents · icon)
- Whether this kit installing Claude Code CLI falls under Anthropic’s “preinstalling in your products” condition (agreeing to the Commercial Terms and more, [legal page](https://code.claude.com/docs/en/legal-and-compliance)). The kit installs the official npm package unchanged, and sign-in and billing are the user’s own
- The effect of automatically accepting winget agreements during install, and of the disclaimer wording under Korean laws on standard terms
- Commercial-use conditions of installed programs (especially Docker Desktop, C++ build tools, Claude Code, Android SDK, Ollama models)
- How to handle the **already published v1.9.0 · v1.9.1** files that lack the Lucide/Feather notice (v1.9.2 has been published, but the files attached to old Releases remain as they are)
- Apps and services that handle personal data, and each country's laws for overseas distribution

---

<sub>Made by: SoDam AI Studio · License: Apache License 2.0 · Windows only</sub>
