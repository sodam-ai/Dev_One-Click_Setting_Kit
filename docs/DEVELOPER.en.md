# Developer notes (for people who change the kit)

> **If you only use the kit, you do not need this.** User guide: [README.en.md](../README.en.md) · [한국어](./DEVELOPER.md)

## Build · test · release

### Build — **none** for users

It is a single `.bat` file, so **there is no compile or build step.** Just run the file as you downloaded it, and that is all.
You also do not need to install development tools or package managers (npm, etc.) beforehand.

### When changing the installer window — for the kit's makers

The installer window's screen · server · icon are stored in the `::HT:` · `::DB:` · `::IC:` lines at the very end of the `.bat`. **Do not edit these lines directly**; edit the originals (`tools/dashboard/`) and then put them back in (Python needed — it is included in the kit's level installs).

1. Edit `tools/dashboard/dashboard.html` (screen) or `tools/dashboard/dash_server.ps1` (server). To change the icon, redraw the five PNG images, then run `python -I -X utf8 tools/dashboard/make_ico.py`.
2. From the project's top-level folder, run `python -I -X utf8 tools/dashboard/embed.py`. It puts the originals back at the end of the `.bat`. Running it several times gives the same result, and if nothing changed, it does not rewrite the `.bat`.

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
> The installer window's automated test tools (tests that run the real `.bat` with a fake winget · a fake Edge) are **not in this repository**.

### Release — for maintainers

1. Run `tools\check-winget-ids.ps1` and confirm **`RESULT: PASS`** (if a winget name has disappeared, fix it before the release)
2. If you changed the installer window originals, run `embed.py` to apply them to the `.bat`
3. In `CHANGELOG.md`, change `[Unreleased]` to the new version number and organize the list of changes
4. Update the version number in the comment at the very top of the `.bat` file
5. In **the 2 guides (`README.md` · `README.en.md`)**, change “not yet released” to the real version number and check that both languages match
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

## Files and documents

All documents are in the **project's top-level folder**.

```text
(project top-level folder)
├─ dev-one-click-setting-kit.bat   ← the program (this is all you need; the installer window is inside)
├─ README.md / README.en.md        ← guides (Korean / English)
├─ README_EN.md                    ← note for the old address (moved to README.en.md)
├─ CHANGELOG.md                    ← change history by version
├─ LICENSE · NOTICE                ← license and copyright notice
├─ THIRD_PARTY_NOTICES.md          ← licenses of external drawings (Lucide/Feather)
├─ .gitattributes · .gitignore     ← repository settings (do not delete .gitattributes)
├─ docs/
│  ├─ DEVELOPER.md · DEVELOPER.en.md ← notes for people who change the kit
│  ├─ images/                      ← screen pictures used by the guides
│  └─ archive/                     ← old guides kept for reference (not updated)
├─ tools/
│  ├─ check-winget-ids.ps1         ← check tool for maintainers (looks up only, installs nothing)
│  └─ dashboard/                   ← installer window source (for the kit's makers)
└─ PRD/                            ← early planning documents (may differ from the implementation)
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

---

## Workflow

**Installer window (default) flow**

```
Double-click
  → Black window: "대시보드 창을 여는 중입니다" ("Opening the dashboard window")
  → (ready within about 30 seconds) installer window opens · black window closes
       └ (could not get ready) "대시보드를 열지 못해 예전 방식[검은 창]으로 엽니다" ("Could not open the dashboard, so opening the old way [black window]") → black-window flow below
  → ① Choose: Easiest recommended install / 4 cards and 6 tiles under “Other ways” / buttons under “Manage” (→ the matching black-window function)
  → ② Confirm: list to install · what to do with programs already there (leave as is / update to latest) · warnings (admin · space · internet · winget)
  → ③ Install: the same .bat runs in a hidden window (--gui-run) → progress bar · status per program
  → ④ Done: result numbers · fix what failed (install the rest · get it directly · copy help-request text) · what to do next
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

**Diagram: how one program is handled**

For each program the kit checks in this order. It does not reinstall what is there, and skips installs that would show a permission prompt because you are not running as administrator. Nothing is removed during an install.

```mermaid
flowchart TD
    S["Check one program"] --> Q1{"Already installed?"}
    Q1 -->|"Yes"| K["Do what you chose: leave or upgrade"]
    Q1 -->|"No, and you are installing"| Q2{"Needs administrator rights you do not have?"}
    Q2 -->|"Yes"| N["Skip it and say why"]
    Q2 -->|"No"| I["Install with winget"]
    I --> Q3{"Installed?"}
    Q3 -->|"Yes"| OK["Record as done"]
    Q3 -->|"No"| R["Try once more after 5 seconds"]
    R --> Q4{"Installed?"}
    Q4 -->|"Yes"| OK
    Q4 -->|"No"| X["Record as failed"]
```

| Situation | Result |
|---|---|
| Already there | Leave or upgrade, as you chose |
| Not there + needs administrator rights you lack | Skipped, with the reason |
| Not there | Install with winget → on failure try once more after 5 seconds → if still failing, `[실패]` (“failed”) |

---

## Architecture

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

The diagram shows the parts inside your PC and the official sources on the internet.

```mermaid
flowchart TB
    subgraph PC["My PC"]
        USER["You"]
        WIN["Installer window (Edge or Chrome)"]
        SRV["Screen server (127.0.0.1)"]
        ENG["Install engine (.bat file)"]
        LOG["Install record files"]
    end
    subgraph NET["Official sources on the internet"]
        WG["winget repository"]
        NPM["npm registry"]
        FL["Official Flutter repository"]
        SC["Official scoop installer"]
    end
    USER -->|"clicks buttons"| WIN
    USER -->|"types numbers in the black window"| ENG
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
| You → installer window ↔ screen server | Buttons are received by a server inside your PC (key and Host checked) |
| Screen server → install engine | Install/check run hidden with `--gui-run`; tiles and full menu run visibly with `--menu` |
| You → install engine | In the black window you type numbers yourself |
| Install engine → internet | winget · npm · Flutter repository · scoop installer |
| Install engine → record files | `install-report` · `install-log` |
| Reopen as administrator | The screen server opens the `.bat` again with administrator rights (passing the level to continue with `--resume`) and closes the current window |

**Structure of the install engine (batch part)**

- Menu → `:PRE_CHECK` (pre-check) → `:INSTALL` / `:NPM_INSTALL` (install · retry) → `:POST_*` (setup after install) → `:MAKE_REPORTS` (reports) → `:PATH_CHECK` (verification).
- **Administrator checks**: `:IS_ELEVATED` (whether the window has elevated rights) · `:IS_ADMIN_TOOL` (whether it is one of the 10 tools that show a Windows permission prompt).
- **2 exception install paths**: **scoop**, which is not in winget (`:INSTALL_SCOOP` → `:SCOOP_RUN` → the `::SC:` runner), and **Flutter** (`:INSTALL_FLUTTER`, git from the official repository). If they fail, the kit honestly shows `[실패]` (“failed”).
- **Installer window link**: `:DASH_TRY` (starts the installer window · falls back to the black window on failure) · `:GUI_RUN` (the no-questions run that the installer window calls).
- **Mobile menu**: `:DO_MOBILE` (choice) → pre-check → `:INSTALL_MOBILE` → `:POST_MOBILE` (guide). It is a **separate flow that does not mix with** levels [1]\~[4].
- **Input handling**: every input box clears its value right before the question, so **pressing only Enter never repeats the previous choice**. Numbers in [5]·[M]-3·[7] are used **only after they are checked** (special characters and out-of-range numbers are rejected).
- **winget result check**: `0` means success. A non-zero code also counts as success if the program is found installed or the code means “restart to finish”; C++ build tools are judged with the Visual Studio check tool.
- **Portability**: it is based on `%~dp0`, so it works even if you change the file's location or name (but the Desktop shortcut has to be made again).
- **Encoding**: CP949 (for Korean Windows). On English Windows, the black-window menu text may look garbled (known limitation — [§20](../README.en.md#20-troubleshooting)).
