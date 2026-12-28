@echo off
setlocal disabledelayedexpansion
set "KIT_SELF=%~f0"
set "KIT_HOME=%~dp0"
cd /d "%SystemRoot%\System32"
chcp 949 >nul
:: À§ cd ÁÙ: ÀÌ ÆÄÀÏ°ú °°Àº Æú´õÀÇ winget.bat °°Àº °¡Â¥ ÆÄÀÏÀÌ ´ë½Å ½ÇÇàµÇÁö ¾Ê°Ô, °ü¸®ÀÚ¸¸ ¹Ù²Ü ¼ö ÀÖ´Â Æú´õ¿¡¼­ ÀÏÇÔ [Áö¿ìÁö ¸» °Í]
setlocal disabledelayedexpansion
set "KIT_HERE=%KIT_HOME%"
if "%KIT_HERE:!=%"=="%KIT_HERE%" goto FOLDER_OK
echo.
echo  [¾È³»] ÀÌ ÆÄÀÏÀÌ ÀÖ´Â Æú´õ ÀÌ¸§¿¡ ´À³¦Ç¥[!]°¡ ÀÖ¾î ½ÇÇàÇÒ ¼ö ¾ø½À´Ï´Ù.
echo         Æú´õ ÀÌ¸§¿¡¼­ ´À³¦Ç¥¸¦ »©°Å³ª, ÆÄÀÏÀ» ´Ù¸¥ Æú´õ·Î ¿Å±ä µÚ ´Ù½Ã ½ÇÇàÇØ ÁÖ¼¼¿ä.
echo.
pause
exit /b 1
:FOLDER_OK
endlocal
setlocal enabledelayedexpansion

:: ============================================================
:: ¹ÙÀÌºêÄÚµù È¯°æ Å°Æ® -- DEV-KIT.bat v1.9.4
:: AI ¹ÙÀÌºêÄÚµù ÀÔ¹®ÀÚ¸¦ À§ÇÑ ¿øÅ¬¸¯ °³¹ß È¯°æ ¼¼ÆÃ µµ±¸
:: ============================================================

:: ============================================================
:: Dev_One-Click_Setting_Kit - dev-one-click-setting-kit.bat
:: Copyright 2026 SoDam AI Studio
:: SPDX-License-Identifier: Apache-2.0
:: Licensed under the Apache License, Version 2.0 (the "License");
:: you may not use this file except in compliance with the License.
:: You may obtain a copy of the License at
::     https://www.apache.org/licenses/LICENSE-2.0
:: Provided on an "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND.
:: This kit does not include third-party software. It only installs tools from
:: their official sources; each installed tool is under its own license and terms.
:: ÀÌ Å°Æ®°¡ ¼³Ä¡ÇÏ´Â µµ±¸´Â °¢ÀÚÀÇ ¶óÀÌ¼±½º¿Í ¾à°üÀ» µû¸¨´Ï´Ù.
:: LICENSE / NOTICE / README: https://github.com/sodam-ai/Dev_One-Click_Setting_Kit
::
:: Third-party notice: some line icons in the installer window are based on
:: Lucide (https://lucide.dev), parts of which derive from Feather.
::
:: ISC License
::
:: Copyright (c) 2026 Lucide Icons and Contributors
::
:: Permission to use, copy, modify, and/or distribute this software for any
:: purpose with or without fee is hereby granted, provided that the above
:: copyright notice and this permission notice appear in all copies.
::
:: THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES
:: WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF
:: MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR
:: ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
:: WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN
:: ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF
:: OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
::
::
:: The MIT License (MIT) (for the icons listed above)
::
:: Copyright (c) 2013-present Cole Bemis
::
:: Permission is hereby granted, free of charge, to any person obtaining a copy
:: of this software and associated documentation files (the "Software"), to deal
:: in the Software without restriction, including without limitation the rights
:: to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
:: copies of the Software, and to permit persons to whom the Software is
:: furnished to do so, subject to the following conditions:
::
:: The above copyright notice and this permission notice shall be included in all
:: copies or substantial portions of the Software.
::
:: THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
:: IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
:: FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
:: AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
:: LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
:: OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
:: SOFTWARE.
:: ============================================================

:: ³¯Â¥ º¯¼ö (PowerShell·Î ·ÎÄÉÀÏ µ¶¸³Àû Ã³¸®)
for /f %%d in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd" 2^>nul') do set REPORT_DATE=%%d
if not defined REPORT_DATE set REPORT_DATE=%DATE:~0,4%%DATE:~5,2%%DATE:~8,2%

set "REPORT_FILE=%KIT_HOME%install-report-%REPORT_DATE%.txt"
set "LOG_FILE=%KIT_HOME%install-log-%REPORT_DATE%.txt"
set START_TIME=%TIME%
set UPGRADE_MODE=skip
set "KIT_GUI="
set "GUI_RC="
:: ÀÎÀÚ ¾øÀÌ ¿­¸é ´ë½Ãº¸µå È­¸éÀ» ¸ÕÀú ½ÃµµÇÕ´Ï´Ù. ¾È µÇ¸é ¾Æ·¡ ¿¹Àü °ËÀº Ã¢ ¸Þ´º·Î ±×´ë·Î ÀÌ¾îÁý´Ï´Ù.
:: [--classic ¶Ç´Â --menu ¸¦ ºÙ¿© ¿­¸é Ã³À½ºÎÅÍ ¿¹Àü ¹æ½ÄÀÔ´Ï´Ù]
set "KIT_RESUME="
set "KIT_RESUME_UPG="
if "%~1"=="" goto DASH_TRY
:: ¼³Ä¡ Ã¢ÀÇ [¸¶Àú ¼³Ä¡] °¡ °ü¸®ÀÚ ±ÇÇÑÀ¸·Î ´Ù½Ã ¿­ ¶§: ¾î¶² ¼³Ä¡¿´´ÂÁö ÀÌ¾î¹Þ½À´Ï´Ù
if /i "%~1"=="--resume" set "KIT_RESUME=%~2"
if /i "%~1"=="--resume" set "KIT_RESUME_UPG=%~3"
if /i "%~1"=="--resume" goto DASH_TRY
:DASH_BACK
set "VSWHERE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"

:: Enable ANSI color sequences (Windows 10+)
reg add HKCU\Console /v VirtualTerminalLevel /t REG_DWORD /d 1 /f >nul 2>&1

:: ·Î±× ÆÄÀÏ ÃÊ±âÈ­
>> "%LOG_FILE%" echo === ¹ÙÀÌºêÄÚµù È¯°æ Å°Æ® ¼³Ä¡ »ó¼¼ ·Î±× ===
>> "%LOG_FILE%" echo ½ÃÀÛ: %DATE% %TIME%
>> "%LOG_FILE%" echo.

:: [5] ¼±ÅÃ ¼³Ä¡ ¡¤ [6] ¾÷µ¥ÀÌÆ® ¡¤ [D] ·Î ¹Ù·Î µé¾î°¡µµ °ü¸®ÀÚ ±ÇÇÑÀ» ¾Ë°í ½ÃÀÛÇÕ´Ï´Ù
call :IS_ELEVATED

:: ´ë½Ãº¸µå°¡ ºÎ¸£´Â ÀÚµ¿ ½ÇÇà [--gui-run] °ú °í±Þ ¸Þ´º [--menu] ´Â Ã¹ ¾È³» È­¸é ¾øÀÌ ¹Ù·Î ÀÌ¾îÁý´Ï´Ù
if /i "%~1"=="--gui-run" goto GUI_RUN
if /i "%~1"=="--menu" (
    set "MENU_JUMP=%~2"
    goto MAIN_MENU
)
:: Welcome screen: show only on first run (skip to menu afterwards)
if exist "%LOCALAPPDATA%\devkit_intro_seen" goto MAIN_MENU
cls
echo.
echo  ===========================================================
echo    Ã³À½ ¿À¼Ì³ª¿ä? 30ÃÊ¸¸ ÀÐ¾îÁÖ¼¼¿ä.
echo  ===========================================================
echo.
echo   - ÀÌ ÇÁ·Î±×·¥Àº ÄÚµù¿¡ ÇÊ¿äÇÑ µµ±¸µéÀ» ÀÚµ¿À¸·Î ¼³Ä¡ÇØ ÁÝ´Ï´Ù.
echo   - ¹øÈ£¸¦ °í¸£±â Àü¿¡´Â ¾Æ¹«°Íµµ ¼³Ä¡µÇÁö ¾ÊÀ¸´Ï ¾È½ÉÇÏ¼¼¿ä.
echo   - ¼³Ä¡ Áß ÆÄ¶õ °æ°íÃ¢[Windows°¡ PC¸¦ º¸È£Çß½À´Ï´Ù]ÀÌ ¶°µµ Á¤»óÀÔ´Ï´Ù.
echo     ±×·² ¶© [Ãß°¡ Á¤º¸] ¸¦ ´©¸¥ µÚ [½ÇÇà] À» ´©¸£¸é µË´Ï´Ù.
echo   - ÀÎÅÍ³ÝÀ¸·Î ¹Þ±â ¶§¹®¿¡ ½Ã°£ÀÌ Á» °É·Áµµ Ã¢À» ´ÝÁö ¸¶¼¼¿ä.
echo   - Ã³À½ÀÌ¶ó¸é ¸Þ´º¿¡¼­ [A] °¡Àå ½¬¿î ÃßÃµ ¼³Ä¡ ¸¦ ´©¸£¼¼¿ä.
echo   - Æù ¾ÛÀ» ¸¸µé°í ½Í´Ù¸é [M] ¸ð¹ÙÀÏ ¾Û °³¹ß À» ´©¸£¼¼¿ä.
echo   - À¥ / µ¥½ºÅ©Åé / ¼­¹ö °³¹ß È¯°æ°ú ¸¶Å©´Ù¿î ºä¾î´Â [D] ¸¦ ´©¸£¼¼¿ä.
echo   - ¿¹/¾Æ´Ï¿À Áú¹®Àº ¼ýÀÚ 1 [¿¹] ¶Ç´Â 2 [¾Æ´Ï¿À] ·Î ´äÇÏ¸é µË´Ï´Ù.
echo.
echo   - ¸ðµç µµ±¸´Â º£Å¸°¡ ¾Æ´Ñ '¾ÈÁ¤ ¹öÀü', Node¿Í Java´Â 'LTS(¿À·¡ Áö¿øµÇ´Â ¾ÈÀüÆÇ)'·Î ¼³Ä¡µË´Ï´Ù.
pause
>"%LOCALAPPDATA%\devkit_intro_seen" echo seen 2>nul
:MAIN_MENU
if defined KIT_GUI exit /b !GUI_RC!
if defined MENU_JUMP (
    set "MENU_CHOICE=!MENU_JUMP!"
    set "MENU_JUMP="
    goto MENU_DISPATCH
)
cls
echo.
echo  ===========================================================
echo    [96m¹ÙÀÌºêÄÚµù È¯°æ Å°Æ® ^| AI °³¹ß È¯°æ ¿øÅ¬¸¯ ¼¼ÆÃ[0m
echo  ===========================================================
echo.
echo    [1] ¿ÕÃÊº¸ ¼³Ä¡    [A] ¿Í °°Àº 6°³ + Claude Code [À¯·á °èÁ¤ ÇÊ¿ä]
echo    [2] Áß±Þ ¼³Ä¡      ¾î´À Á¤µµ ½áº» ºÐ (12°³, ~15ºÐ)
echo    [3] °í±Þ ¼³Ä¡      ¾Û/¼­¹ö °³¹ßÇÏ´Â ºÐ(17°³, ~35ºÐ)
echo    [4] ¿ÃÀÎ¿ø ¼³Ä¡    ¸ðµç µµ±¸ ¼³Ä¡    (19°³, ~45ºÐ)
echo    ---------------------------------------------------
echo    [5] ¼±ÅÃ ¼³Ä¡      ¿øÇÏ´Â °Í¸¸ °ñ¶ó¼­
echo    [6] ¾÷µ¥ÀÌÆ®       ¼³Ä¡µÈ µµ±¸ ÀüÃ¼ ÃÖ½ÅÀ¸·Î
echo    [7] Á¦°Å           µµ±¸ »èÁ¦ (°³º°/ÀüÃ¼)
echo    [8] Á÷Á¢ ´Ù¿î·Îµå  ÀÚµ¿ ¼³Ä¡°¡ ¾È µÉ ¶§ °ø½Ä »çÀÌÆ®¿¡¼­ Á÷Á¢ ¹Þ±â
echo    [9] ¼³Ä¡ È®ÀÎ      Àß ±ò·È´ÂÁö O/X ·Î È®ÀÎ + ¹öÀü Ç¥½Ã
echo    [0] Á¾·á
echo.
echo  ===========================================================
echo    [A] °¡Àå ½¬¿î ÃßÃµ ¼³Ä¡   Ã³À½ÀÌ¸é ÀÌ°Å [±âº» 5Á¾ + scoop + AI ¾È³»]
echo    [V] ¹öÀü ¼±ÅÃ ¼³Ä¡        ¿øÇÏ´Â ¹öÀüÀ¸·Î ¼³Ä¡ [Python/Java/Ruby]
echo    [S] scoop ¼³Ä¡            ÇÁ·Î±×·¥ ¼³Ä¡¸¦ µµ¿ÍÁÖ´Â µµ±¸ [³ªÁß¿¡ ÇÊ¿äÇÒ ¶§]
echo    [M] ¸ð¹ÙÀÏ ¾Û °³¹ß        Æù ¾Û ¸¸µé±â È¯°æ [Flutter, Android Studio]
echo    [D] ºÐ¾ßº° °³¹ß È¯°æ      À¥ / µ¥½ºÅ©Åé / ¼­¹ö / ¸¶Å©´Ù¿î ºä¾î
set MENU_CHOICE=
set /p MENU_CHOICE="  ¹øÈ£¸¦ ÀÔ·ÂÇÏ¼¼¿ä: "
:MENU_DISPATCH
if /i "!MENU_CHOICE!"=="A" goto DO_EASY
if /i "!MENU_CHOICE!"=="V" goto DO_VERSION
if /i "!MENU_CHOICE!"=="S" goto DO_SCOOP
if /i "!MENU_CHOICE!"=="M" goto DO_MOBILE
if /i "!MENU_CHOICE!"=="D" goto DO_DEV
if "!MENU_CHOICE!"=="1" goto DO_LEVEL_1
if "!MENU_CHOICE!"=="2" goto DO_LEVEL_2
if "!MENU_CHOICE!"=="3" goto DO_LEVEL_3
if "!MENU_CHOICE!"=="4" goto DO_LEVEL_4
if "!MENU_CHOICE!"=="5" goto DO_SELECT
if "!MENU_CHOICE!"=="6" goto DO_UPDATE
if "!MENU_CHOICE!"=="7" goto DO_REMOVE
if "!MENU_CHOICE!"=="8" goto DO_MANUAL
if "!MENU_CHOICE!"=="9" goto DO_CHECK
if "!MENU_CHOICE!"=="0" goto DO_EXIT
goto MAIN_MENU

:: ============================================================
:: ÀÌ¹Ì ¼³Ä¡µÈ µµ±¸¸¦ ¾î¶»°Ô ÇÒÁö ¹¯±â. ¼³Ä¡ Èå¸§¿¡¼­´Â Àý´ë Áö¿ìÁö ¾Ê½À´Ï´Ù [Áö¿ì±â´Â ¸ÞÀÎ ¸Þ´º 7]
:: ============================================================
:ASK_EXISTING
echo  ÀÌ¹Ì ¼³Ä¡µÈ µµ±¸ Ã³¸® ¹æ¹ý:
echo    [1] °Ç³Ê¶Ü     - Áö±Ý ¹öÀüÀ» ±×´ë·Î µÓ´Ï´Ù
echo    [2] ¾÷±×·¹ÀÌµå - ÃÖ½Å ¹öÀüÀ¸·Î ¿Ã¸³´Ï´Ù
echo    * Áö¿ì±â´Â ¿©±â¼­ ÇÏÁö ¾Ê¾Æ¿ä. ¸ÞÀÎ ¸Þ´º [7] Á¦°Å¿¡¼­ ÇÒ ¼ö ÀÖ¾î¿ä.
set UPGRADE_CHOICE=
if defined KIT_GUI (set UPGRADE_CHOICE=!GUI_UPG!) else set /p UPGRADE_CHOICE="  ¼±ÅÃ (±âº»°ª=1): "
set UPGRADE_MODE=skip
if "!UPGRADE_CHOICE!"=="2" set UPGRADE_MODE=upgrade
if "!UPGRADE_CHOICE!"=="3" echo  [¾È³»] ¿©±â¼­´Â Áö¿ìÁö ¾Ê¾Æ¿ä. Áö±Ý ¹öÀüÀ» ±×´ë·Î µÎ°í ÁøÇàÇÕ´Ï´Ù.
goto :eof

:: ============================================================
:: »çÀü Ã¼Å© (°øÅë)
:: È£Ãâ Àü PRE_CHECK_RETURN º¯¼ö¿¡ º¹±Í ·¹ÀÌºí ¼³Á¤
:: ============================================================
:PRE_CHECK
echo.
echo  [»çÀü Ã¼Å©] ¼³Ä¡ È¯°æÀ» È®ÀÎÇÕ´Ï´Ù...
echo.
>> "%LOG_FILE%" echo.
>> "%LOG_FILE%" echo === »çÀü Ã¼Å©: %TIME% ===

:: 1. Windows ¹öÀü È®ÀÎ (ºôµå 19044 = Win10 21H2)
:: delims=. À¸·Î "10.0.22631.xxx" ÀÇ ¼¼ ¹øÂ° ÅäÅ«(ºôµå¹øÈ£)¸¸ ÃßÃâ
for /f "tokens=3 delims=." %%a in ('ver') do set WIN_BUILD=%%a
if defined WIN_BUILD (
    if !WIN_BUILD! LSS 19044 (
        echo  [ÁÖÀÇ] Windows 10 ¿À·¡µÈ ¹öÀü °¨Áö [ºôµå: !WIN_BUILD!]
        echo         winget ¼öµ¿ ¼³Ä¡: https://aka.ms/getwinget
        echo.
        >> "%LOG_FILE%" echo ÁÖÀÇ: Windows ºôµå !WIN_BUILD! - winget ºÒ¾ÈÁ¤ °¡´É
        set CONT_WIN=
        if defined KIT_GUI (set CONT_WIN=1) else set /p CONT_WIN="  °è¼Ó ÁøÇàÇÏ½Ã°Ú½À´Ï±î? 1=¿¹ / 2=¾Æ´Ï¿À: "
        if "!CONT_WIN!"=="1" set CONT_WIN=y
        if /i "!CONT_WIN!" NEQ "y" goto MAIN_MENU
    ) else (
        echo  [OK] Windows ºôµå !WIN_BUILD!
        >> "%LOG_FILE%" echo OK: Windows ºôµå !WIN_BUILD!
    )
)

:: 2. winget È®ÀÎ
:: 2. winget È®ÀÎ (¿©·¯ °æ·Î·Î °ß°íÇÏ°Ô °¨Áö)
set "WINGET_OK="
winget --version >nul 2>&1 && set "WINGET_OK=1"
:: PATH ¿¡¼­ WindowsApps °¡ ºüÁ³À» ¼ö ÀÖÀ¸´Ï ¼¼¼Ç PATH ¿¡ Ãß°¡ ÈÄ Àç½Ãµµ
if not defined WINGET_OK if exist "%LOCALAPPDATA%\Microsoft\WindowsApps\winget.exe" (
    set "PATH=%LOCALAPPDATA%\Microsoft\WindowsApps;%PATH%"
    winget --version >nul 2>&1 && set "WINGET_OK=1"
)
if not defined WINGET_OK (
    echo.
    echo  [¿À·ù] winget[¾Û ¼³Ä¡ °ü¸®ÀÚ]À» ½ÇÇàÇÒ ¼ö ¾ø½À´Ï´Ù.
    echo.
    echo   [ÇØ°á ¹æ¹ý - ¾Æ·¡ Áß ÇÏ³ª¸¸ ÇÏ¸é µË´Ï´Ù]
    echo.
    echo   ¹æ¹ý 1. ÀÌ Ã¢À» ´Ý°í, ¸ÞÀÎ ¸Þ´º¿¡¼­ [8] Á÷Á¢ ´Ù¿î·Îµå ·Î
    echo           ÇÊ¿äÇÑ µµ±¸¸¦ °ø½Ä »çÀÌÆ®¿¡¼­ ¹Ù·Î ¹ÞÀ¸½Ç ¼ö ÀÖ½À´Ï´Ù.
    echo.
    echo   ¹æ¹ý 2. Microsoft Store ¿¡¼­ "¾Û ¼³Ä¡ °ü¸®ÀÚ" ¸¦ ¼³Ä¡/¾÷µ¥ÀÌÆ®ÇÑ µÚ
    echo           ÀÌ ÇÁ·Î±×·¥À» ´Ù½Ã ½ÇÇàÇÏ¼¼¿ä.
    echo           [½ºÅä¾î ¸µÅ©] https://aka.ms/getwinget
    echo.
    echo   ¹æ¹ý 3. ¼³Á¤ - ¾Û - °í±Þ ¾Û ¼³Á¤ - ¾Û ½ÇÇà º°Äª ¿¡¼­
    echo           "¾Û ¼³Ä¡ °ü¸®ÀÚ" ¸¦ ÄÒ µÚ ´Ù½Ã ½ÇÇàÇÏ¼¼¿ä.
    echo.
    >> "%LOG_FILE%" echo ¿À·ù: winget ½ÇÇà ºÒ°¡
    set GUI_RC=2
    if not defined KIT_GUI pause
    goto MAIN_MENU
)
for /f %%v in ('winget --version') do set WINGET_VER=%%v
echo  [OK] winget !WINGET_VER!
>> "%LOG_FILE%" echo OK: winget !WINGET_VER!
:: °ü¸®ÀÚ ±ÇÇÑ È®ÀÎ (½ÇÆÐÇØµµ °è¼Ó ÁøÇà). °ü¸®ÀÚ°¡ ¾Æ´Ï¸é ¼³Ä¡ Áß 'È®ÀÎ' Ã¢ÀÌ ¶ß´Â µµ±¸¸¸ ÀÚµ¿À¸·Î °Ç³Ê¶Ü [:INSTALL]
call :IS_ELEVATED
if not defined IS_ELEV (
    echo  [¾È³»] °ü¸®ÀÚ ±ÇÇÑÀÌ ¾Æ´Õ´Ï´Ù. ¼³Ä¡ Áß 'È®ÀÎ' Ã¢À» ´­·¯¾ß ÇÏ´Â µµ±¸´Â ÀÚµ¿À¸·Î °Ç³Ê¶Ù°í,
    echo         ³ª¸ÓÁö´Â ±×´ë·Î ¼³Ä¡ÇÕ´Ï´Ù. ¸ðµÎ ¼³Ä¡ÇÏ·Á¸é ÀÌ ÆÄÀÏÀ» ¸¶¿ì½º ¿ìÅ¬¸¯ ÈÄ
    echo         "°ü¸®ÀÚ ±ÇÇÑÀ¸·Î ½ÇÇà"À¸·Î ´Ù½Ã ¿©¼¼¿ä. [±×·¸°Ô ¿­¸é ¼³Ä¡ Áß°£¿¡ ¹¯Áö ¾Ê½À´Ï´Ù]
) else (
    echo  [OK] °ü¸®ÀÚ ±ÇÇÑÀ¸·Î ½ÇÇà Áß [¼³Ä¡ Áß È®ÀÎ Ã¢ ¾øÀÌ ÁøÇà]
)

:: 3. winget source update (½ÇÆÐÇØµµ °­Á¦ Á¾·á ±ÝÁö)
echo  [..] ÆÐÅ°Áö ¸ñ·Ï ¾÷µ¥ÀÌÆ® Áß... (Ã³À½ ½ÇÇà ½Ã 1~2ºÐ, ÀÌÈÄ ºü¸§)
winget source update >nul 2>&1
if not "!errorlevel!"=="0" (
    echo  [ÁÖÀÇ] ÆÐÅ°Áö ¸ñ·Ï ¾÷µ¥ÀÌÆ® ½ÇÆÐ - °è¼Ó ÁøÇàÇÕ´Ï´Ù
    >> "%LOG_FILE%" echo ÁÖÀÇ: winget source update ½ÇÆÐ
) else (
    echo  [OK] ÆÐÅ°Áö ¸ñ·Ï ¾÷µ¥ÀÌÆ® ¿Ï·á
    >> "%LOG_FILE%" echo OK: winget source update ¼º°ø
)

:: 4. ÀÎÅÍ³Ý ¿¬°á È®ÀÎ
ping -n 1 -w 3000 8.8.8.8 >nul 2>&1
if errorlevel 1 (
    echo  [ÁÖÀÇ] ÀÎÅÍ³Ý ¿¬°áÀ» È®ÀÎÇÏ¼¼¿ä.
    echo.
    >> "%LOG_FILE%" echo ÁÖÀÇ: ÀÎÅÍ³Ý ¿¬°á ºÒ¾ÈÁ¤
    set CONT_NET=
    if defined KIT_GUI (set CONT_NET=1) else set /p CONT_NET="  °è¼Ó ÁøÇàÇÏ½Ã°Ú½À´Ï±î? 1=¿¹ / 2=¾Æ´Ï¿À: "
    if "!CONT_NET!"=="1" set CONT_NET=y
    if /i "!CONT_NET!" NEQ "y" goto MAIN_MENU
) else (
    echo  [OK] ÀÎÅÍ³Ý ¿¬°á È®ÀÎ
    >> "%LOG_FILE%" echo OK: ÀÎÅÍ³Ý ¿¬°á
)

:: µð½ºÅ© ¿©À¯ °ø°£ Ã¼Å© (·¹º§º° ÃÖ¼Ò ±âÁØ)
if not defined DISK_MIN set DISK_MIN=3
powershell -nologo -command "if ((Get-PSDrive C).Free/1GB -lt !DISK_MIN!) { exit 1 }" >nul 2>&1
if errorlevel 1 (
    echo  [°æ°í] Cµå¶óÀÌºê ¿©À¯ °ø°£ !DISK_MIN!GB ¹Ì¸¸ - ¼³Ä¡ Áß ½ÇÆÐÇÒ ¼ö ÀÖ½À´Ï´Ù.
    set CONT_DISK=
    if defined KIT_GUI (set CONT_DISK=1) else set /p CONT_DISK="  °è¼ÓÇÏ½Ã°Ú½À´Ï±î? 1=¿¹ / 2=¾Æ´Ï¿À: "
    if "!CONT_DISK!"=="1" set CONT_DISK=y
    if /i "!CONT_DISK!" NEQ "y" goto MAIN_MENU
) else (
    echo  [OK] µð½ºÅ© ¿©À¯ °ø°£ È®ÀÎ [!DISK_MIN!GB ÀÌ»ó]
)

:: 5. ±âÁ¸ Node.js °¨Áö (Ãæµ¹ ¾È³»)
where node >nul 2>&1
if not errorlevel 1 (
    for /f %%v in ('node --version 2^>nul') do (
        echo  [¾È³»] ±âÁ¸ Node.js %%v °¨Áö - °Ç³Ê¶Ü Ã³¸®µË´Ï´Ù
        >> "%LOG_FILE%" echo ¾È³»: ±âÁ¸ Node.js %%v °¨Áö
    )
)

:: 6. ±âÁ¸ Python °¨Áö (Ãæµ¹ ¾È³»)
where python >nul 2>&1
if not errorlevel 1 (
    for /f %%v in ('python --version 2^>nul') do (
        echo  [¾È³»] ±âÁ¸ Python %%v °¨Áö - °Ç³Ê¶Ü Ã³¸®µË´Ï´Ù
        >> "%LOG_FILE%" echo ¾È³»: ±âÁ¸ Python %%v °¨Áö
    )
)

echo.
echo  [¿Ï·á] »çÀü Ã¼Å© ¿Ï·á. ¼³Ä¡¸¦ ½ÃÀÛÇÕ´Ï´Ù.
>> "%LOG_FILE%" echo »çÀü Ã¼Å© ¿Ï·á
if not defined KIT_GUI timeout /t 2 >nul
set START_TIME=%TIME%
goto %PRE_CHECK_RETURN%

:: ============================================================
:: ·¹º§º° ¼³Ä¡ ÁøÀÔÁ¡
:: ============================================================
:DO_LEVEL_1
set LEVEL_NAME=¿ÕÃÊº¸
set DISK_MIN=3
set TOTAL=6
set CURRENT=0
set INSTALL_COUNT=0
set SKIP_COUNT=0
set FAIL_COUNT=0
del "%REPORT_FILE%.tmp" >nul 2>&1
echo.
echo  --------------------------------------------------
echo  [¿ÕÃÊº¸ ¼³Ä¡ ¸ñ·Ï] 6°³ µµ±¸ (¾à 7ºÐ / µð½ºÅ© ~1GB)
echo    Git, Python 3, Node.js LTS, VS Code, Windows Terminal, scoop
echo  --------------------------------------------------
echo.
set CONFIRM_INST=
if defined KIT_GUI (set CONFIRM_INST=1) else set /p CONFIRM_INST="  1=¼³Ä¡ ½ÃÀÛ / 2=¸ÞÀÎ ¸Þ´º·Î: "
if "!CONFIRM_INST!"=="1" set CONFIRM_INST=y
if /i "!CONFIRM_INST!" NEQ "y" goto MAIN_MENU
echo.
call :ASK_EXISTING
set PRE_CHECK_RETURN=INSTALL_LEVEL_1
goto PRE_CHECK

:DO_LEVEL_2
set LEVEL_NAME=Áß±Þ
set DISK_MIN=4
set TOTAL=12
set CURRENT=0
set INSTALL_COUNT=0
set SKIP_COUNT=0
set FAIL_COUNT=0
del "%REPORT_FILE%.tmp" >nul 2>&1
echo.
echo  --------------------------------------------------
echo  [Áß±Þ ¼³Ä¡ ¸ñ·Ï] 12°³ µµ±¸ (¾à 15ºÐ / µð½ºÅ© ~2GB)
echo    Git, Python, Node.js, GitHub CLI, PS7, pnpm, Bun, Ollama, VSCode, WinTerminal, scoop
echo  --------------------------------------------------
echo.
set CONFIRM_INST=
if defined KIT_GUI (set CONFIRM_INST=1) else set /p CONFIRM_INST="  1=¼³Ä¡ ½ÃÀÛ / 2=¸ÞÀÎ ¸Þ´º·Î: "
if "!CONFIRM_INST!"=="1" set CONFIRM_INST=y
if /i "!CONFIRM_INST!" NEQ "y" goto MAIN_MENU
echo.
call :ASK_EXISTING
set PRE_CHECK_RETURN=INSTALL_LEVEL_2
goto PRE_CHECK

:DO_LEVEL_3
set LEVEL_NAME=°í±Þ
set DISK_MIN=6
set TOTAL=17
set CURRENT=0
set INSTALL_COUNT=0
set SKIP_COUNT=0
set FAIL_COUNT=0
del "%REPORT_FILE%.tmp" >nul 2>&1
echo.
echo  --------------------------------------------------
echo  [°í±Þ ¼³Ä¡ ¸ñ·Ï] 17°³ µµ±¸ (¾à 35ºÐ / µð½ºÅ© ~6GB)
echo    Áß±Þ Æ÷ÇÔ + Java 21 LTS, Flutter+Dart, Go, Rust
echo  --------------------------------------------------
echo.
set CONFIRM_INST=
if defined KIT_GUI (set CONFIRM_INST=1) else set /p CONFIRM_INST="  1=¼³Ä¡ ½ÃÀÛ / 2=¸ÞÀÎ ¸Þ´º·Î: "
if "!CONFIRM_INST!"=="1" set CONFIRM_INST=y
if /i "!CONFIRM_INST!" NEQ "y" goto MAIN_MENU
echo.
call :ASK_EXISTING
set PRE_CHECK_RETURN=INSTALL_LEVEL_3
goto PRE_CHECK

:DO_LEVEL_4
set LEVEL_NAME=¿ÃÀÎ¿ø
set DISK_MIN=7
set TOTAL=19
set CURRENT=0
set INSTALL_COUNT=0
set SKIP_COUNT=0
set FAIL_COUNT=0
del "%REPORT_FILE%.tmp" >nul 2>&1
echo.
echo  --------------------------------------------------
echo  [¿ÃÀÎ¿ø ¼³Ä¡ ¸ñ·Ï] 19°³ µµ±¸ (¾à 45ºÐ / µð½ºÅ© ~7GB)
echo    °í±Þ Æ÷ÇÔ + Ruby, PHP
echo  --------------------------------------------------
echo.
set CONFIRM_INST=
if defined KIT_GUI (set CONFIRM_INST=1) else set /p CONFIRM_INST="  1=¼³Ä¡ ½ÃÀÛ / 2=¸ÞÀÎ ¸Þ´º·Î: "
if "!CONFIRM_INST!"=="1" set CONFIRM_INST=y
if /i "!CONFIRM_INST!" NEQ "y" goto MAIN_MENU
echo.
call :ASK_EXISTING
set PRE_CHECK_RETURN=INSTALL_LEVEL_4
goto PRE_CHECK

:: ============================================================
:: ¿ÕÃÊº¸ ¼³Ä¡ (5°³) - ÀÇÁ¸¼º ¼ø¼­ ÁØ¼ö
:: ============================================================
:INSTALL_LEVEL_1
cls
echo.
echo  [¿ÕÃÊº¸ ¼³Ä¡] 6°³ µµ±¸¸¦ ¼³Ä¡ÇÕ´Ï´Ù.
echo.
>> "%LOG_FILE%" echo === ¿ÕÃÊº¸ ¼³Ä¡ ½ÃÀÛ: %TIME% ===

:: ÀÇÁ¸¼º 1¼øÀ§: Git
call :INSTALL "Git" "Git.Git"
:: ÀÇÁ¸¼º 2¼øÀ§: Python + Node.js
call :INSTALL "Python 3" "Python.Python.3.13"
call :INSTALL "Node.js LTS" "OpenJS.NodeJS.LTS"
:: ¼øÀ§¹«°ü
call :INSTALL "VS Code" "Microsoft.VisualStudioCode"
call :INSTALL "Windows Terminal" "Microsoft.WindowsTerminal"

call :INSTALL_SCOOP
call :POST_BEGINNER
call :MAKE_REPORTS
call :PATH_CHECK
call :DONE_MSG
goto MAIN_MENU

:: ============================================================
:: Áß±Þ ¼³Ä¡ (¿ÕÃÊº¸ Æ÷ÇÔ 10°³)
:: ============================================================
:INSTALL_LEVEL_2
cls
echo.
echo  [Áß±Þ ¼³Ä¡] 12°³ µµ±¸¸¦ ¼³Ä¡ÇÕ´Ï´Ù.
echo.
>> "%LOG_FILE%" echo === Áß±Þ ¼³Ä¡ ½ÃÀÛ: %TIME% ===

call :INSTALL "Git" "Git.Git"
call :INSTALL "Git LFS" "GitHub.GitLFS"
call :INSTALL "Python 3" "Python.Python.3.13"
call :INSTALL "Node.js LTS" "OpenJS.NodeJS.LTS"
call :INSTALL "GitHub CLI" "GitHub.cli"
call :INSTALL "PowerShell 7" "Microsoft.PowerShell"
:: ÀÇÁ¸¼º 3¼øÀ§: Node.js ÀÌÈÄ ÇÊ¼ö
call :INSTALL "pnpm" "pnpm.pnpm"
call :INSTALL "Bun" "Oven-sh.Bun"
call :INSTALL "Ollama" "Ollama.Ollama"
call :INSTALL "VS Code" "Microsoft.VisualStudioCode"
call :INSTALL "Windows Terminal" "Microsoft.WindowsTerminal"

call :INSTALL_SCOOP
call :POST_BEGINNER
call :POST_INTERMEDIATE
call :MAKE_REPORTS
call :PATH_CHECK
call :DONE_MSG
goto MAIN_MENU

:: ============================================================
:: °í±Þ ¼³Ä¡ (Áß±Þ Æ÷ÇÔ 14°³)
:: ============================================================
:INSTALL_LEVEL_3
cls
echo.
echo  [°í±Þ ¼³Ä¡] 17°³ µµ±¸¸¦ ¼³Ä¡ÇÕ´Ï´Ù.
echo.
>> "%LOG_FILE%" echo === °í±Þ ¼³Ä¡ ½ÃÀÛ: %TIME% ===

call :INSTALL "Git" "Git.Git"
call :INSTALL "Git LFS" "GitHub.GitLFS"
call :INSTALL "Python 3" "Python.Python.3.13"
call :INSTALL "Node.js LTS" "OpenJS.NodeJS.LTS"
call :INSTALL "GitHub CLI" "GitHub.cli"
call :INSTALL "PowerShell 7" "Microsoft.PowerShell"
call :INSTALL "pnpm" "pnpm.pnpm"
call :INSTALL "Bun" "Oven-sh.Bun"
call :INSTALL "Ollama" "Ollama.Ollama"
call :INSTALL "VS Code" "Microsoft.VisualStudioCode"
call :INSTALL "Windows Terminal" "Microsoft.WindowsTerminal"
:: ÀÇÁ¸¼º 4¼øÀ§: Java
call :INSTALL "Java 21 LTS" "EclipseAdoptium.Temurin.21.JDK"
call :INSTALL "Go" "GoLang.Go"
call :INSTALL "Rust" "Rustlang.Rustup"
:: Flutter: winget ÆÐÅ°Áö ¾øÀ½ -> git °ø½Ä stable ¼³Ä¡ (Git ¼±Çà ÇÊ¿ä, Java ºÒÇÊ¿ä)
call :INSTALL_FLUTTER
call :INSTALL "Stripe CLI" "Stripe.StripeCli"

call :INSTALL_SCOOP
call :POST_BEGINNER
call :POST_INTERMEDIATE
call :POST_ADVANCED
call :RUST_NOTE
call :MAKE_REPORTS
call :PATH_CHECK
call :DONE_MSG
goto MAIN_MENU

:: ============================================================
:: ¿ÃÀÎ¿ø ¼³Ä¡ (°í±Þ Æ÷ÇÔ 16°³)
:: ============================================================
:INSTALL_LEVEL_4
cls
echo.
echo  [¿ÃÀÎ¿ø ¼³Ä¡] 19°³ µµ±¸¸¦ ¼³Ä¡ÇÕ´Ï´Ù.
echo.
>> "%LOG_FILE%" echo === ¿ÃÀÎ¿ø ¼³Ä¡ ½ÃÀÛ: %TIME% ===

call :INSTALL "Git" "Git.Git"
call :INSTALL "Git LFS" "GitHub.GitLFS"
call :INSTALL "Python 3" "Python.Python.3.13"
call :INSTALL "Node.js LTS" "OpenJS.NodeJS.LTS"
call :INSTALL "GitHub CLI" "GitHub.cli"
call :INSTALL "PowerShell 7" "Microsoft.PowerShell"
call :INSTALL "pnpm" "pnpm.pnpm"
call :INSTALL "Bun" "Oven-sh.Bun"
call :INSTALL "Ollama" "Ollama.Ollama"
call :INSTALL "VS Code" "Microsoft.VisualStudioCode"
call :INSTALL "Windows Terminal" "Microsoft.WindowsTerminal"
call :INSTALL "Java 21 LTS" "EclipseAdoptium.Temurin.21.JDK"
call :INSTALL "Go" "GoLang.Go"
call :INSTALL "Rust" "Rustlang.Rustup"
call :INSTALL_FLUTTER
call :INSTALL "Stripe CLI" "Stripe.StripeCli"
call :INSTALL "Ruby" "RubyInstallerTeam.RubyWithDevKit.3.3"
call :INSTALL "PHP" "PHP.PHP.8.4"

call :INSTALL_SCOOP
call :POST_BEGINNER
call :POST_INTERMEDIATE
call :POST_ADVANCED
call :RUST_NOTE
call :MAKE_REPORTS
call :PATH_CHECK
call :DONE_MSG
goto MAIN_MENU

:: ============================================================
:: µµ±¸ ¼³Ä¡ ¼­ºê·çÆ¾
:: %~1 = µµ±¸ ÀÌ¸§(ÇÑ±Û), %~2 = winget ID
:: ============================================================
:: ============================================================
:: npm Àü¿ª ¼³Ä¡ ¼­ºê·çÆ¾
:: %~1 = µµ±¸ ÀÌ¸§(ÇÑ±Û), %~2 = npm ÆÐÅ°Áö¸í
:: ============================================================
:NPM_INSTALL
echo  [npm] %~1 ¼³Ä¡ Áß...
>> "%LOG_FILE%" echo [npm] %~2 ½ÃÀÛ: %TIME%

:: ¹æ±Ý Node.js ¸¦ ¼³Ä¡Çß´Ù¸é ÀÌ Ã¢ÀÇ PATH ¿¡´Â ¾ÆÁ÷ npm ÀÌ ¾øÀ½
where npm >nul 2>&1
if errorlevel 1 call :REFRESH_PATH

:: npm Àº npm.cmd [¹èÄ¡ ÆÄÀÏ] ÀÌ¶ó ¹Ýµå½Ã call ·Î ºÒ·¯¾ß ÇÔ [call ÀÌ ¾øÀ¸¸é ±× µÚ ÁÙÀÌ ½ÇÇàµÇÁö ¾ÊÀ½]
call npm list -g %~2 >nul 2>&1
if not "!errorlevel!"=="0" goto NPM_ABSENT
if "!UPGRADE_MODE!"=="upgrade" goto NPM_UPGRADE
echo         [°Ç³Ê¶Ü] %~1 [ÀÌ¹Ì ¼³Ä¡µÊ]
>> "%LOG_FILE%" echo   °á°ú: °Ç³Ê¶Ü [ÀÌ¹Ì ¼³Ä¡µÊ]
>> "%REPORT_FILE%.tmp" echo   [°Ç³Ê¶Ü] %~1 [npm]
set /a SKIP_COUNT+=1
goto :eof

:NPM_UPGRADE
call npm update -g %~2 >nul 2>&1
if not "!errorlevel!"=="0" (
    echo         [½ÇÆÐ] %~1 ¾÷±×·¹ÀÌµå ½ÇÆÐ [npm] - Áö±Ý ¹öÀüÀº ±×´ë·Î¿¹¿ä.
    >> "%LOG_FILE%" echo   °á°ú: ¾÷±×·¹ÀÌµå ½ÇÆÐ [npm]
    >> "%REPORT_FILE%.tmp" echo   [½ÇÆÐ] %~1 [npm ¾÷±×·¹ÀÌµå]
    set /a FAIL_COUNT+=1
    goto :eof
)
echo         [¾÷±×·¹ÀÌµå] %~1 [npm]
>> "%LOG_FILE%" echo   °á°ú: ¾÷±×·¹ÀÌµå [npm]
>> "%REPORT_FILE%.tmp" echo   [¾÷±×·¹ÀÌµå] %~1 [npm]
set /a INSTALL_COUNT+=1
goto :eof

:NPM_ABSENT
call npm install -g %~2 >nul 2>&1
if "!errorlevel!"=="0" (
    echo         [¿Ï·á] %~1
    >> "%LOG_FILE%" echo   °á°ú: ¼º°ø [npm]
    >> "%REPORT_FILE%.tmp" echo   [¼³Ä¡] %~1 [npm]
    set /a INSTALL_COUNT+=1
    goto :eof
)

echo         [Àç½Ãµµ] %~1...
ping -n 6 127.0.0.1 >nul
call npm install -g %~2 >nul 2>&1
if "!errorlevel!"=="0" (
    echo         [¿Ï·á] %~1 [Àç½Ãµµ ¼º°ø]
    >> "%REPORT_FILE%.tmp" echo   [¼³Ä¡] %~1 [npm]
    set /a INSTALL_COUNT+=1
    goto :eof
)

echo         [½ÇÆÐ] %~1 npm ¼³Ä¡ ½ÇÆÐ - ÀÎÅÍ³Ý È®ÀÎ ÈÄ ´Ù½Ã ½ÇÇàÇØ º¸¼¼¿ä.
>> "%LOG_FILE%" echo   °á°ú: ½ÇÆÐ (npm)
>> "%REPORT_FILE%.tmp" echo   [½ÇÆÐ] %~1 (npm)
set /a FAIL_COUNT+=1
goto :eof

:INSTALL
set /a CURRENT+=1
echo  [!CURRENT!/!TOTAL!] %~1 ¼³Ä¡ Áß...
>> "%LOG_FILE%" echo [!CURRENT!/!TOTAL!] %~2 ½ÃÀÛ: %TIME%

:: ÀÖ´ÂÁöºÎÅÍ È®ÀÎ [winget install Àº ÀÌ¹Ì ÀÖ´Â ÇÁ·Î±×·¥À» ½º½º·Î ¿Ã·Á ¹ö·Á¼­, ±×³É ºÎ¸£¸é '±×´ë·Î µÎ±â'¿¡¼­µµ ¹öÀüÀÌ ¹Ù²ñ]
:: -e = ID °¡ ¶È°°Àº °Í¸¸ [¾øÀ¸¸é 'VS Code Insiders' ¸¸ ÀÖ¾îµµ VS Code °¡ ÀÖ´Ù°í º½]
winget list --id %~2 -e --source winget --accept-source-agreements >nul 2>&1
if "!errorlevel!"=="0" goto INSTALL_PRESENT

:: °ü¸®ÀÚ ±ÇÇÑÀÌ ¾ø´Âµ¥ ÀÌ µµ±¸°¡ ¼³Ä¡ Áß 'È®ÀÎ' Ã¢À» ¶ç¿ì´Â Á¾·ù¸é, ´©¸£Áö ¾Ê°í °Ç³Ê¶Ü
set "ADMIN_TOOL="
if not defined IS_ELEV call :IS_ADMIN_TOOL "%~2"
if defined ADMIN_TOOL goto INSTALL_NEED_ADMIN

winget install --id %~2 --source winget --accept-source-agreements --accept-package-agreements --silent >nul 2>&1
set INST_ERR=!errorlevel!
if !INST_ERR! EQU 0 goto INSTALL_DONE

:: 0 ÀÌ ¾Æ´Ï¾îµµ ¼³Ä¡´Â µÈ °æ¿ì [¿¹: ´Ù½Ã ÄÑ¾ß ¸¶¹«¸®]
winget list --id %~2 -e --source winget --accept-source-agreements >nul 2>&1
if "!errorlevel!"=="0" goto INSTALL_DONE_CHECK

:: ½ÇÁ¦ ½ÇÆÐ - 5ÃÊ ÈÄ 1È¸ ÀÚµ¿ Àç½Ãµµ
echo         [Àç½Ãµµ] %~1 ½ÇÆÐ - 5ÃÊ ÈÄ Àç½Ãµµ...
>> "%LOG_FILE%" echo   1Â÷ ½ÇÆÐ (errorlevel=!INST_ERR!), Àç½Ãµµ: %TIME%
ping -n 6 127.0.0.1 >nul

winget install --id %~2 --source winget --accept-source-agreements --accept-package-agreements --silent >nul 2>&1
set INST_ERR=!errorlevel!
if !INST_ERR! EQU 0 goto INSTALL_DONE

winget list --id %~2 -e --source winget --accept-source-agreements >nul 2>&1
if "!errorlevel!"=="0" goto INSTALL_DONE_CHECK

echo         [91m[½ÇÆÐ][0m %~1 ¼³Ä¡ ½ÇÆÐ - °ÆÁ¤¸¶¼¼¿ä! ¸Þ´º [8] Á÷Á¢ ´Ù¿î·Îµå¿¡¼­ ¹ÞÀ» ¼ö ÀÖ¾î¿ä.
>> "%LOG_FILE%" echo   Àç½Ãµµ ½ÇÆÐ [errorlevel=!INST_ERR!]: %TIME%
set /a FAIL_COUNT+=1
>> "%REPORT_FILE%.tmp" echo   [½ÇÆÐ] %~1
goto :eof

:INSTALL_DONE_CHECK
echo         [92m[¿Ï·á][0m %~1 [¼³Ä¡ È®ÀÎµÊ - ÄÄÇ»ÅÍ¸¦ ´Ù½Ã ÄÑ¾ß ¸¶¹«¸®µÉ ¼ö ÀÖ¾î¿ä]
goto INSTALL_DONE_COUNT
:INSTALL_DONE
echo         [92m[¿Ï·á][0m %~1
:INSTALL_DONE_COUNT
if /i "%~2"=="Python.Python.3.13" set "PY_NEW=1"
>> "%LOG_FILE%" echo   °á°ú: ¼º°ø [errorlevel=!INST_ERR!]
set /a INSTALL_COUNT+=1
>> "%REPORT_FILE%.tmp" echo   [¼º°ø] %~1
call :REFRESH_PATH
goto :eof

:INSTALL_PRESENT
if "!UPGRADE_MODE!"=="upgrade" goto INSTALL_UPGRADE
echo         [°Ç³Ê¶Ü] %~1 [ÀÌ¹Ì ¼³Ä¡µÊ]
>> "%LOG_FILE%" echo   °á°ú: °Ç³Ê¶Ü [ÀÌ¹Ì ¼³Ä¡µÊ]
set /a SKIP_COUNT+=1
>> "%REPORT_FILE%.tmp" echo   [°Ç³Ê¶Ü] %~1
goto :eof

:INSTALL_UPGRADE
set "ADMIN_TOOL="
if not defined IS_ELEV call :IS_ADMIN_TOOL "%~2"
if defined ADMIN_TOOL goto INSTALL_NEED_ADMIN
winget upgrade --id %~2 -e --source winget --accept-source-agreements --accept-package-agreements --silent >nul 2>&1
set INST_ERR=!errorlevel!
if "!INST_ERR!"=="0" goto INSTALL_UPGRADED
:: -1978334967 = ¿Ã·È°í ´Ù½Ã ÄÑ¾ß ¸¶¹«¸®
if "!INST_ERR!"=="-1978334967" goto INSTALL_UPGRADED
:: -1978335189, -1978335153 = ¿Ã¸± »õ ¹öÀüÀÌ ¾øÀ½
if "!INST_ERR!"=="-1978335189" goto INSTALL_LATEST
if "!INST_ERR!"=="-1978335153" goto INSTALL_LATEST
:: -1978335128 = ¹öÀü °íÁ¤[pin], -1978335152 = Áö±Ý ¹öÀüÀ» ¾Ë ¼ö ¾øÀ½
if "!INST_ERR!"=="-1978335128" goto INSTALL_HELD
if "!INST_ERR!"=="-1978335152" goto INSTALL_HELD
echo         [91m[½ÇÆÐ][0m %~1 ¾÷±×·¹ÀÌµå ½ÇÆÐ - Áö±Ý ¹öÀüÀº ±×´ë·Î¿¹¿ä. ±× ÇÁ·Î±×·¥À» ´Ý°í ´Ù½Ã ÇØ º¸¼¼¿ä.
>> "%LOG_FILE%" echo   °á°ú: ¾÷±×·¹ÀÌµå ½ÇÆÐ [errorlevel=!INST_ERR!]
set /a FAIL_COUNT+=1
>> "%REPORT_FILE%.tmp" echo   [½ÇÆÐ] %~1 [¾÷±×·¹ÀÌµå]
goto :eof

:INSTALL_UPGRADED
echo         [¾÷±×·¹ÀÌµå] %~1
>> "%LOG_FILE%" echo   °á°ú: ¾÷±×·¹ÀÌµå [errorlevel=!INST_ERR!]
set /a INSTALL_COUNT+=1
>> "%REPORT_FILE%.tmp" echo   [¾÷±×·¹ÀÌµå] %~1
call :REFRESH_PATH
goto :eof

:INSTALL_LATEST
echo         [°Ç³Ê¶Ü] %~1 [ÀÌ¹Ì ÃÖ½Å ¹öÀü]
>> "%LOG_FILE%" echo   °á°ú: °Ç³Ê¶Ü [ÀÌ¹Ì ÃÖ½Å ¹öÀü]
set /a SKIP_COUNT+=1
>> "%REPORT_FILE%.tmp" echo   [°Ç³Ê¶Ü] %~1 [ÀÌ¹Ì ÃÖ½Å]
goto :eof

:INSTALL_HELD
echo         [°Ç³Ê¶Ü] %~1 [¹öÀüÀÌ °íÁ¤µÇ¾ú°Å³ª È®ÀÎÇÒ ¼ö ¾ø¾î ±×´ë·Î µÒ]
>> "%LOG_FILE%" echo   °á°ú: °Ç³Ê¶Ü [¾÷±×·¹ÀÌµå º¸·ù, errorlevel=!INST_ERR!]
set /a SKIP_COUNT+=1
>> "%REPORT_FILE%.tmp" echo   [°Ç³Ê¶Ü] %~1
goto :eof

:INSTALL_NEED_ADMIN
echo         [°Ç³Ê¶Ü] %~1 [°ü¸®ÀÚ ±ÇÇÑÀÌ ÇÊ¿äÇØ¼­ °Ç³Ê¶Ü - È®ÀÎ Ã¢À» ´©¸£Áö ¾Ê±â À§ÇØ]
>> "%LOG_FILE%" echo   °á°ú: °Ç³Ê¶Ü [°ü¸®ÀÚ ±ÇÇÑ ÇÊ¿ä]
set /a SKIP_COUNT+=1
set ADMIN_SKIPPED=1
>> "%REPORT_FILE%.tmp" echo   [°Ç³Ê¶Ü] %~1 [°ü¸®ÀÚ ±ÇÇÑ ÇÊ¿ä]
goto :eof

:: ¹æ±Ý ¼³Ä¡ÇÑ ÇÁ·Î±×·¥Àº ÀÌ Ã¢ÀÇ PATH ¿¡ ¾ÆÁ÷ ¾øÀ½ -> À©µµ¿ì¿¡ µî·ÏµÈ PATH ¿¡¼­ »õ·Î »ý±ä Ç×¸ñ¸¸ ÀÌ Ã¢¿¡ ´õÇÔ
:REFRESH_PATH
set "PATH_NEW="
for /f "usebackq delims=" %%p in (`powershell -NoProfile -Command "$c=@($env:Path -split ';'); (([Environment]::GetEnvironmentVariable('Path','Machine')+';'+[Environment]::GetEnvironmentVariable('Path','User')) -split ';' | Where-Object {$_ -and ($c -notcontains $_)} | Select-Object -Unique) -join ';'" 2^>nul`) do set "PATH_NEW=%%p"
:: »õ Ç×¸ñÀº System32 µÚ¿¡ µÒ: where ¡¤ powershell °°Àº À©µµ¿ì ±âº» µµ±¸¸¦ »õ Æú´õÀÇ °°Àº ÀÌ¸§ ÆÄÀÏÀÌ °¡·ÎÃ¤Áö ¸øÇÏ°Ô
set "KIT_SYS=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\Wbem;%SystemRoot%\System32\WindowsPowerShell\v1.0"
if defined PATH_NEW set "PATH=!PATH:%KIT_SYS%;=!"
if defined PATH_NEW set "PATH=%KIT_SYS%;!PATH_NEW!;!PATH!"
goto :eof

:: ============================================================
:: Post-install: ¿ÕÃÊº¸ (Git autocrlf, pip ¾÷±×·¹ÀÌµå, npm fund)
:: ============================================================
:POST_BEGINNER
call :REFRESH_PATH
echo.
echo  ---------------------------------------------------
echo  [¼³Ä¡ ÈÄ ÀÚµ¿ ¼³Á¤]
echo.

:: Git autocrlf ÀÚµ¿ ¼³Á¤ (Windows ÁÙ¹Ù²Þ Ç¥ÁØ, Ã¹ Ä¿¹Ô ¿À·ù ¿¹¹æ)
where git >nul 2>&1
if not errorlevel 1 (
    git config --global core.autocrlf true >nul 2>&1
    >> "%LOG_FILE%" echo POST: git config --global core.autocrlf true ¿Ï·á
    echo  [ÀÚµ¿] Git ÁÙ¹Ù²Þ ¼³Á¤ ¿Ï·á [autocrlf=true]
    echo.
    echo  - Git »ç¿ëÀÚ Á¤º¸´Â Á÷Á¢ ¼³Á¤ÀÌ ÇÊ¿äÇÕ´Ï´Ù:
    echo.
    echo      git config --global user.name  "È«±æµ¿"
    echo      git config --global user.email "your@email.com"
    echo.
)

:: pip ¾÷±×·¹ÀÌµå: 'ÃÖ½ÅÀ¸·Î' ¸¦ °ñ¶ú°Å³ª Python À» ÀÌ¹ø¿¡ »õ·Î ¼³Ä¡ÇßÀ» ¶§¸¸ [±×´ë·Î µÎ±â´Â ¹öÀüÀ» ¿Ã¸®Áö ¾Ê°í, Á¦°Å ¼±ÅÃ¿¡¼­´Â ¼³Ä¡ÇÏÁö ¾ÊÀ½]
set "PIP_UPD="
if "!UPGRADE_MODE!"=="upgrade" set "PIP_UPD=1"
if "!UPGRADE_MODE!"=="skip" if defined PY_NEW set "PIP_UPD=1"
where python >nul 2>&1
if errorlevel 1 set "PIP_UPD="
if defined PIP_UPD (
    python -m pip install --upgrade pip >nul 2>&1
    if errorlevel 1 (
        >> "%LOG_FILE%" echo POST: pip upgrade ½ÇÆÐ
        echo  [¾È³»] pip ¾÷±×·¹ÀÌµå¸¦ ÇÏÁö ¸øÇß½À´Ï´Ù. Áö±Ý ¹öÀüÀº ±×´ë·ÎÀÔ´Ï´Ù.
    ) else (
        >> "%LOG_FILE%" echo POST: pip upgrade ¿Ï·á
        echo  [ÀÚµ¿] pip ¾÷±×·¹ÀÌµå ¿Ï·á
    )
)

:: npm ±¤°í ¸Þ½ÃÁö Á¦°Å (ÃÊº¸ÀÚ È¥¶õ ¹æÁö)
where npm >nul 2>&1
if not errorlevel 1 (
    call npm config set fund false >nul 2>&1
    >> "%LOG_FILE%" echo POST: npm config set fund false ¿Ï·á
    echo  [ÀÚµ¿] npm ±¤°í ¸Þ½ÃÁö Á¦°Å ¿Ï·á
)
call :POST_CLAUDE
echo.
goto :eof

:: Claude Code CLI [AI ÇÊ¼öµµ±¸]. ÃßÃµ ¼³Ä¡¿Í 'Á¦°Å' ¼±ÅÃ¿¡¼­´Â ¼Õ´ëÁö ¾ÊÀ½
:POST_CLAUDE
if defined SKIP_CLAUDE_CLI (
    >> "%LOG_FILE%" echo POST: Claude Code CLI °Ç³Ê¶Ü [ÃßÃµ ¼³Ä¡´Â ¼³Ä¡ÇÏÁö ¾ÊÀ½]
    goto :eof
)
echo  [AI ÇÊ¼öµµ±¸] Claude Code CLI ¼³Ä¡ Áß...
where npm >nul 2>&1
if errorlevel 1 goto POST_CLAUDE_NONPM
call npm list -g @anthropic-ai/claude-code >nul 2>&1
if "!errorlevel!"=="0" goto POST_CLAUDE_NPMHAVE
:: npm ÀÌ ¾Æ´Ñ ¹æ¹ýÀ¸·Î ¼³Ä¡ÇÑ claude °¡ ÀÖÀ¸¸é µ¡¼³Ä¡ÇÏÁö ¾ÊÀ½ [WindowsApps ÀÇ claude.exe ´Â µ¥½ºÅ©Åé ¾ÛÀÌ¶ó Á¦¿Ü]
where claude 2>nul | findstr /v /i /c:"WindowsApps" >nul 2>&1
if not errorlevel 1 goto POST_CLAUDE_HAVE
call npm install -g @anthropic-ai/claude-code >nul 2>&1
if not "!errorlevel!"=="0" (
    >> "%LOG_FILE%" echo POST: Claude Code CLI ¼³Ä¡ ½ÇÆÐ
    echo  [½ÇÆÐ] Claude Code CLI ¼³Ä¡ ½ÇÆÐ - ÀÎÅÍ³Ý È®ÀÎ ÈÄ npm install -g @anthropic-ai/claude-code ·Î Àç½Ãµµ
    >> "%REPORT_FILE%.tmp" echo   [½ÇÆÐ] Claude Code CLI [npm]
    set /a FAIL_COUNT+=1
    goto :eof
)
>> "%LOG_FILE%" echo POST: Claude Code CLI ¼³Ä¡ ¼º°ø
>> "%REPORT_FILE%.tmp" echo   [¼³Ä¡] Claude Code CLI [npm]
set /a INSTALL_COUNT+=1
echo  [¿Ï·á] Claude Code CLI ¼³Ä¡ ¿Ï·á - »õ ÅÍ¹Ì³Î¿¡¼­ claude --version
goto :eof

:POST_CLAUDE_NPMHAVE
if not "!UPGRADE_MODE!"=="upgrade" goto POST_CLAUDE_HAVE
call npm update -g @anthropic-ai/claude-code >nul 2>&1
if not "!errorlevel!"=="0" (
    >> "%LOG_FILE%" echo POST: Claude Code CLI ¾÷±×·¹ÀÌµå ½ÇÆÐ
    echo  [½ÇÆÐ] Claude Code CLI ¾÷±×·¹ÀÌµå ½ÇÆÐ - Áö±Ý ¹öÀüÀº ±×´ë·Î¿¹¿ä.
    >> "%REPORT_FILE%.tmp" echo   [½ÇÆÐ] Claude Code CLI [npm ¾÷±×·¹ÀÌµå]
    set /a FAIL_COUNT+=1
    goto :eof
)
>> "%LOG_FILE%" echo POST: Claude Code CLI ¾÷±×·¹ÀÌµå
>> "%REPORT_FILE%.tmp" echo   [¾÷±×·¹ÀÌµå] Claude Code CLI [npm]
set /a INSTALL_COUNT+=1
echo  [¾÷±×·¹ÀÌµå] Claude Code CLI
goto :eof

:POST_CLAUDE_HAVE
>> "%LOG_FILE%" echo POST: Claude Code CLI °Ç³Ê¶Ü [ÀÌ¹Ì ¼³Ä¡µÊ]
>> "%REPORT_FILE%.tmp" echo   [°Ç³Ê¶Ü] Claude Code CLI [ÀÌ¹Ì ¼³Ä¡µÊ]
set /a SKIP_COUNT+=1
echo  [°Ç³Ê¶Ü] Claude Code CLI [ÀÌ¹Ì ¼³Ä¡µÊ]
goto :eof

:POST_CLAUDE_NONPM
if not defined IS_ELEV (
    >> "%LOG_FILE%" echo POST: Claude Code CLI °Ç³Ê¶Ü [Node.js ¾øÀ½, °ü¸®ÀÚ ±ÇÇÑ ÇÊ¿ä]
    >> "%REPORT_FILE%.tmp" echo   [°Ç³Ê¶Ü] Claude Code CLI [Node.js ¾øÀ½]
    set /a SKIP_COUNT+=1
    echo  [°Ç³Ê¶Ü] Claude Code CLI [Node.js °¡ ¾øÀ½ - Node.js ¸¦ ¼³Ä¡ÇÏ·Á¸é °ü¸®ÀÚ ±ÇÇÑÀÌ ÇÊ¿äÇÕ´Ï´Ù]
    goto :eof
)
>> "%LOG_FILE%" echo POST: Claude Code CLI ¼³Ä¡ ½ÇÆÐ [npm ¾øÀ½]
>> "%REPORT_FILE%.tmp" echo   [½ÇÆÐ] Claude Code CLI [npm ¾øÀ½]
echo  [½ÇÆÐ] Claude Code CLI - Node.js[npm] ¸¦ Ã£Áö ¸øÇß¾î¿ä. Ã¢À» »õ·Î ¿­¾î °°Àº ¼³Ä¡¸¦ ÇÑ ¹ø ´õ ÇØ ÁÖ¼¼¿ä.
set /a FAIL_COUNT+=1
goto :eof

:: ============================================================
:: Post-install: Áß±Þ (Ollama ¸ðµ¨ ¾È³» ? ÀÚµ¿ ´Ù¿î·Îµå ±ÝÁö)
:: ============================================================
:POST_INTERMEDIATE
where ollama >nul 2>&1
if not errorlevel 1 (
    echo  - Ollama ·ÎÄÃ AI ¸ðµ¨ ¾È³» [2GB ÀÌ»ó ? Á÷Á¢ ½ÇÇà]:
    echo.
    echo      ollama pull llama3.2   [¾à 2GB]
    echo      ollama pull gemma3     [¾à 3GB]
    echo.
)

set "CLI_ASK=¼³Ä¡"
echo  [ÀÚµ¿] ¹èÆ÷/DB CLI µµ±¸ npm !CLI_ASK! Áß...
set INST_VERCEL=
if defined KIT_GUI (set INST_VERCEL=2) else set /p INST_VERCEL="  Vercel CLI !CLI_ASK!ÇÒ±î¿ä? 1=¿¹ / 2=¾Æ´Ï¿À: "
if "!INST_VERCEL!"=="1" set INST_VERCEL=y
if /i "!INST_VERCEL!"=="y" call :NPM_INSTALL "Vercel CLI" "vercel"
set INST_SUPABASE=
if defined KIT_GUI (set INST_SUPABASE=2) else set /p INST_SUPABASE="  Supabase CLI !CLI_ASK!ÇÒ±î¿ä? 1=¿¹ / 2=¾Æ´Ï¿À: "
if "!INST_SUPABASE!"=="1" set INST_SUPABASE=y
if /i "!INST_SUPABASE!"=="y" call :NPM_INSTALL "Supabase CLI" "supabase"
set INST_STRIPE=
if defined KIT_GUI (set INST_STRIPE=2) else set /p INST_STRIPE="  Stripe SDK !CLI_ASK!ÇÒ±î¿ä? 1=¿¹ / 2=¾Æ´Ï¿À: "
if "!INST_STRIPE!"=="1" set INST_STRIPE=y
if /i "!INST_STRIPE!"=="y" call :NPM_INSTALL "Stripe SDK" "stripe"
set INST_RESEND=
if defined KIT_GUI (set INST_RESEND=2) else set /p INST_RESEND="  Resend SDK !CLI_ASK!ÇÒ±î¿ä? 1=¿¹ / 2=¾Æ´Ï¿À: "
if "!INST_RESEND!"=="1" set INST_RESEND=y
if /i "!INST_RESEND!"=="y" call :NPM_INSTALL "Resend SDK" "resend"
goto :eof

:: ============================================================
:: Post-install: °í±Þ (Rust toolchain, VS Code È®Àå URL ¾È³»)
:: ============================================================
:POST_ADVANCED
:: rustup update ´Â ¹öÀüÀ» ¿Ã¸®¹Ç·Î 'ÃÖ½ÅÀ¸·Î' ¸¦ °ñ¶úÀ» ¶§, ¶Ç´Â rustc °¡ ¾ÆÁ÷ µ¿ÀÛÇÏÁö ¾ÊÀ» ¶§¸¸
set "RUST_UPD="
if "!UPGRADE_MODE!"=="upgrade" set "RUST_UPD=1"
if "!UPGRADE_MODE!"=="skip" (
    rustc --version >nul 2>&1
    if errorlevel 1 set "RUST_UPD=1"
)
where rustup >nul 2>&1
if errorlevel 1 set "RUST_UPD="
if defined RUST_UPD (
    rustup update stable >nul 2>&1
    if errorlevel 1 (
        >> "%LOG_FILE%" echo POST: rustup update stable ½ÇÆÐ
        echo  [¾È³»] Rust ¾÷µ¥ÀÌÆ®¸¦ ÇÏÁö ¸øÇß½À´Ï´Ù. Áö±Ý ¹öÀüÀº ±×´ë·ÎÀÔ´Ï´Ù.
    ) else (
        >> "%LOG_FILE%" echo POST: rustup update stable ¿Ï·á
        echo  [ÀÚµ¿] Rust toolchain ¾÷µ¥ÀÌÆ® ¿Ï·á
    )
    echo.
)

echo  - VS Code È®Àå ÇÁ·Î±×·¥ (Á÷Á¢ ¼³Ä¡):
echo.
echo      Python:   https://marketplace.visualstudio.com/items?itemName=ms-python.python
echo      Prettier: https://marketplace.visualstudio.com/items?itemName=esbenp.prettier-vscode
echo.

echo  [ÀÚµ¿] °í±Þ ¹èÆ÷ CLI ¼³Ä¡ Áß...
call :NPM_INSTALL "Railway CLI" "@railway/cli"
goto :eof

:: ============================================================
:: ¸®Æ÷Æ® »ý¼º 2Á¾ (¿ä¾à + »ó¼¼)
:: ============================================================
:MAKE_REPORTS
set END_TIME=%TIME%
:: Elapsed time (octal-safe)
for /f "tokens=1-3 delims=:.," %%a in ("%START_TIME: =0%") do set /a _SS=(1%%a %% 100)*3600+(1%%b %% 100)*60+(1%%c %% 100)
for /f "tokens=1-3 delims=:.," %%a in ("%END_TIME: =0%") do set /a _ES=(1%%a %% 100)*3600+(1%%b %% 100)*60+(1%%c %% 100)
set /a _EL=_ES-_SS
if !_EL! LSS 0 set /a _EL+=86400
set /a _EM=_EL/60
set /a _EL_S=_EL %% 60
echo  ¼Ò¿ä ½Ã°£: !_EM!ºÐ !_EL_S!ÃÊ
>> "%LOG_FILE%" echo ¼Ò¿ä ½Ã°£: !_EM!ºÐ !_EL_S!ÃÊ

if not exist "%REPORT_FILE%.tmp" >> "%REPORT_FILE%.tmp" echo   (¼³Ä¡ Ç×¸ñ ¾øÀ½)

:: °­»ç¿ë ¿ä¾à ¸®Æ÷Æ®
(
    echo ====================================================
    echo  ¹ÙÀÌºêÄÚµù È¯°æ Å°Æ® - ¼³Ä¡ ¸®Æ÷Æ®
    echo ====================================================
    echo  PC ÀÌ¸§:    !COMPUTERNAME!
    echo  ¼³Ä¡ ·¹º§:  !LEVEL_NAME!
    echo  ¼³Ä¡ ³¯Â¥:  !DATE!
    echo  ½ÃÀÛ ½Ã°¢:  !START_TIME!
    echo  ¿Ï·á ½Ã°¢:  !END_TIME!
    echo  ¼º°ø: !INSTALL_COUNT!°³  °Ç³Ê¶Ü: !SKIP_COUNT!°³  ½ÇÆÐ: !FAIL_COUNT!°³
    echo ====================================================
    type "%REPORT_FILE%.tmp"
    echo ====================================================
    echo  µµ¿òÀÌ ÇÊ¿äÇÏ¸é ÀÌ ÆÄÀÏÀ» °­»ç ¶Ç´Â µµ¿ÍÁÖ´Â ºÐ²² Àü´ÞÇÏ¼¼¿ä.
    echo ====================================================
) > "%REPORT_FILE%"

del "%REPORT_FILE%.tmp" >nul 2>&1

>> "%LOG_FILE%" echo.
>> "%LOG_FILE%" echo === ¼³Ä¡ ¿Ï·á: %END_TIME% ===
>> "%LOG_FILE%" echo ¼º°ø: %INSTALL_COUNT% / °Ç³Ê¶Ü: %SKIP_COUNT% / ½ÇÆÐ: %FAIL_COUNT%

echo.
echo  [¸®Æ÷Æ® ÀúÀå ¿Ï·á] µµ¿òÀÌ ÇÊ¿äÇÏ¸é ¾Æ·¡ ÆÄÀÏÀ» °­»ç ¶Ç´Â µµ¿ÍÁÖ´Â ºÐ²² Àü´ÞÇØ ÁÖ¼¼¿ä:
echo    !REPORT_FILE!  (¼³Ä¡ °á°ú ¿ä¾à)
echo    !LOG_FILE!     (¹®Á¦ È®ÀÎ¿ë »ó¼¼)
goto :eof

:: ============================================================
:: PATH °ËÁõ Ãâ·Â (¼³Ä¡ ¿Ï·á ÈÄ ´«À¸·Î È®ÀÎ)
:: ============================================================
:PATH_CHECK
echo.
echo  ---------------------------------------------------
echo  [PATH °ËÁõ] ÇöÀç ÅÍ¹Ì³Î¿¡¼­ ÀÎ½ÄµÇ´Â µµ±¸
echo  ---------------------------------------------------
python --version >nul 2>&1 && echo    [O] python
for %%c in (git node npm pnpm bun go rustc rustup flutter dart java gh pwsh ruby php adb scrcpy) do (
    where %%c >nul 2>&1
    if not errorlevel 1 echo    [O] %%c
)
echo.
goto :eof

:: ============================================================
:: ¼³Ä¡ ¿Ï·á ¸Þ½ÃÁö
:: ============================================================
:DONE_MSG
echo  ---------------------------------------------------
if !FAIL_COUNT! GTR 0 (
    echo  [ÁÖÀÇ] ÀÏºÎ µµ±¸ ¼³Ä¡ ½ÇÆÐ: !FAIL_COUNT!°³
    echo         !LOG_FILE! ¸¦ °­»ç ¶Ç´Â µµ¿ÍÁÖ´Â ºÐ²² Àü´ÞÇÏ¼¼¿ä.
    echo.
)
if defined ADMIN_SKIPPED (
    echo  [¾È³»] °ü¸®ÀÚ ±ÇÇÑÀÌ ÇÊ¿äÇÑ µµ±¸´Â È®ÀÎ Ã¢À» ´©¸£Áö ¾Êµµ·Ï °Ç³Ê¶Ù¾ú½À´Ï´Ù. À§ ¸ñ·ÏÀÇ [°ü¸®ÀÚ ±ÇÇÑ ÇÊ¿ä] Ç¥½Ã¸¦ º¸¼¼¿ä.
    echo         ¸ðµÎ ¼³Ä¡ÇÏ·Á¸é ÀÌ ÆÄÀÏÀ» ¸¶¿ì½º ¿ìÅ¬¸¯ ÈÄ "°ü¸®ÀÚ ±ÇÇÑÀ¸·Î ½ÇÇà"À¸·Î ´Ù½Ã ¿­¾î °°Àº ¼³Ä¡¸¦ ÇÏ¼¼¿ä.
    echo         [ÀÌ¹Ì ¼³Ä¡µÈ µµ±¸´Â °Ç³Ê¶Ù¹Ç·Î ´Ù½Ã ÇØµµ ¾ÈÀüÇÕ´Ï´Ù]
    echo.
    set ADMIN_SKIPPED=
)
if !FAIL_COUNT! GTR 0 (
    echo  ¼³Ä¡ °úÁ¤ÀÌ ³¡³µ½À´Ï´Ù. ½ÇÆÐÇÑ µµ±¸´Â À§ ¾È³»¸¦ È®ÀÎÇÏ¼¼¿ä.
) else (
    echo  ¼³Ä¡°¡ ¿Ï·áµÇ¾ú½À´Ï´Ù.
)
echo.
echo  [´ÙÀ½ ´Ü°è °¡ÀÌµå]
echo   1. »õ ÅÍ¹Ì³Î ¿­±â (½ÃÀÛ¸Þ´º -^> Windows Terminal ¶Ç´Â PowerShell)
echo   2. git --version / python --version / node --version ÀÔ·Â È®ÀÎ
echo   3. git config --global user.name "È«±æµ¿" Çü½ÄÀ¸·Î ÀÌ¸§ ¼³Á¤
echo   4. git config --global user.email "my@email.com" Çü½ÄÀ¸·Î ÀÌ¸ÞÀÏ ¼³Á¤
echo   5. °¢ µµ±¸ ¼³Ä¡ È®ÀÎ: [9] ¼³Ä¡ È®ÀÎ ¸Þ´º ÀÌ¿ë
echo.
echo  --- »õ ÅÍ¹Ì³Î¿¡¼­ ¹öÀü È®ÀÎ [¼³Ä¡µÇ¾î ÀÖ´Â °Í¸¸ Ç¥½Ã] ---
where git >nul 2>&1 && echo   git --version
where vercel >nul 2>&1 && echo   vercel --version
where supabase >nul 2>&1 && echo   supabase --version
where prisma >nul 2>&1 && echo   npx prisma --version
where claude 2>nul | findstr /v /i /c:"WindowsApps" >nul 2>&1 && echo   claude --version
echo.
echo  [¹ÙÀÌºêÄÚµù Ã¹ °ÉÀ½]
echo   1. Cursor ¶Ç´Â VS Code ¸¦ ¿±´Ï´Ù.
if defined SKIP_CLAUDE_CLI echo   2. Claude ¿¡ ·Î±×ÀÎÇÕ´Ï´Ù (Claude Desktop ¾ÛÀ» ¹Þ¾Æ¼­ ·Î±×ÀÎ).
if not defined SKIP_CLAUDE_CLI echo   2. Claude ¿¡ ·Î±×ÀÎÇÕ´Ï´Ù (Claude Desktop, ¶Ç´Â ÅÍ¹Ì³Î¿¡¼­ claude ¸í·É [À¯·á °èÁ¤ ÇÊ¿ä]).
echo   3. »õ Æú´õ¸¦ ¿­°í, ¸¸µé°í ½ÍÀº °ÍÀ» ÇÑ±¹¾î·Î ±×´ë·Î Àû¾îº¸¼¼¿ä.
echo      ¿¹: °£´ÜÇÑ ¸Þ¸ð ¾Û ¸¸µé¾îÁà
echo.
echo.
echo  »õ ÅÍ¹Ì³ÎÀ» ¿­¾î¼­ ½ÃÀÛÇÏ¼¼¿ä.
echo  (ÇöÀç Ã¢Àº PATH º¯°æ Àü »óÅÂÀÔ´Ï´Ù)
echo.
if not defined KIT_GUI pause
goto :eof

:: ============================================================
:: ¼±ÅÃ ¼³Ä¡
:: ============================================================
:: ¼±ÅÃ ¼³Ä¡
:: ============================================================
:DO_EASY
cls
echo.
echo  [°¡Àå ½¬¿î ÃßÃµ ¼³Ä¡]
echo  Ã³À½ ½ÃÀÛ¿¡ ÇÊ¿äÇÑ ÇÙ½É µµ±¸¸¦ ÇÑ ¹ø¿¡ ¼³Ä¡ÇÕ´Ï´Ù.
echo    - ±âº» 5Á¾: Git, Python, Node.js, VS Code, Windows Terminal
echo    - ¼³Ä¡ µµ¿ì¹Ì: scoop [ÇÁ·Î±×·¥ ¼³Ä¡¸¦ µµ¿ÍÁÖ´Â µµ±¸]
echo    - AI µµ±¸: Cursor / Claude Desktop Àº ´Ù¿î·Îµå ÆäÀÌÁö¸¦ ¿±´Ï´Ù(Á÷Á¢ ¼³Ä¡).
echo.
set CONFIRM_EASY=
if defined KIT_GUI (set CONFIRM_EASY=1) else set /p CONFIRM_EASY="  1=¼³Ä¡ ½ÃÀÛ / 2=¸ÞÀÎ ¸Þ´º·Î: "
if "!CONFIRM_EASY!"=="1" set CONFIRM_EASY=y
if /i "!CONFIRM_EASY!" NEQ "y" goto MAIN_MENU
set UPGRADE_MODE=skip
if defined KIT_GUI if "!GUI_UPG!"=="2" set UPGRADE_MODE=upgrade
set LEVEL_NAME=ÃßÃµ¼³Ä¡
set DISK_MIN=3
set TOTAL=6
set CURRENT=0
set INSTALL_COUNT=0
set SKIP_COUNT=0
set FAIL_COUNT=0
del "%REPORT_FILE%.tmp" >nul 2>&1
set PRE_CHECK_RETURN=INSTALL_EASY
goto PRE_CHECK

:INSTALL_EASY
cls
echo.
echo  [ÃßÃµ ¼³Ä¡] ±âº» 5Á¾°ú scoop À» ¼³Ä¡ÇÕ´Ï´Ù.
echo.
>> "%LOG_FILE%" echo === ÃßÃµ ¼³Ä¡ ½ÃÀÛ: %TIME% ===
call :INSTALL "Git" "Git.Git"
call :INSTALL "Python 3" "Python.Python.3.13"
call :INSTALL "Node.js LTS" "OpenJS.NodeJS.LTS"
call :INSTALL "VS Code" "Microsoft.VisualStudioCode"
call :INSTALL "Windows Terminal" "Microsoft.WindowsTerminal"
call :INSTALL_SCOOP
set "SKIP_CLAUDE_CLI=1"
call :POST_BEGINNER
call :MAKE_REPORTS
call :PATH_CHECK
echo.
if defined KIT_GUI goto EASY_NO_OPEN
echo  [¾È³»] AI µµ±¸´Â ÇÁ·Î±×·¥ÀÌ¶ó Á÷Á¢ ¼³Ä¡°¡ ÇÊ¿äÇÕ´Ï´Ù. ´Ù¿î·Îµå ÆäÀÌÁö¸¦ ¿±´Ï´Ù...
echo    - Cursor(AI ÄÚµå ¿¡µðÅÍ) / Claude Desktop(AI Ã¤ÆÃ)
start "" "https://cursor.com/ko/download"
start "" "https://claude.com/ko-kr/download"
:EASY_NO_OPEN
call :DONE_MSG
set "SKIP_CLAUDE_CLI="
goto MAIN_MENU

:DO_SELECT
cls
echo.
echo  ===================================================
echo   [ ¼±ÅÃ ¼³Ä¡ ]  ¹øÈ£¸¦ ½°Ç¥·Î ÀÔ·Â  (¿¹: 1,3,6)
echo  ===================================================
echo.
echo   [ ±âº» µµ±¸ ]   (Ã³À½ÀÌ¸é [1]~[5] ±ÇÀå)
echo     [1]  Git             [2]  Python 3        [3]  Node.js LTS
echo     [4]  VS Code         [5]  Windows Terminal
echo     [6]  GitHub CLI      [7]  PowerShell 7    [8]  pnpm
echo     [9]  Ollama          [10] Bun
echo.
echo   [ ¾ð¾î / ·±Å¸ÀÓ ]   (Æ¯Á¤ ¹öÀüÀº ¸ÞÀÎ ¸Þ´º [V] ¿¡¼­)
echo     [11] Java 21 LTS     [12] Flutter         [13] Go
echo     [14] Rust
echo.
echo   [ ¿ÃÀÎ¿ø / Ãß°¡ µµ±¸ (winget) ]
echo     [15] Ruby            [16] PHP             [17] Git LFS
echo     [18] Stripe CLI      [27] uv
echo.
echo   [ ¸ð¹ÙÀÏ ¾Û °³¹ß ]   (Flutter ´Â À§ [12], ÇÑ ¹ø¿¡ ¼³Ä¡´Â ¸ÞÀÎ ¸Þ´º [M])
echo     [28] Android Studio  [29] adb [Android ÇÃ·§Æû µµ±¸]  [30] scrcpy
echo.
echo   [ ¹èÆ÷ / DB / ÇÁ·ÎÁ§Æ® (npm) ]
echo     [19] Vercel CLI      [20] Supabase CLI    [21] Stripe SDK
echo     [22] Resend SDK      [23] Railway CLI     [24] Clerk
echo     [25] Prisma          [26] Uploadthing
echo        ([24] Supabase Auth ¾²¸é ºÒÇÊ¿ä / [25] DB ORM / [26] ÆÄÀÏ¾÷·Îµå)
echo.
echo  ---------------------------------------------------
echo    [0] ¸ÞÀÎ ¸Þ´º·Î       [Enter] ±ÇÀå ±âº»ÆÑ([1]~[5]) ¼³Ä¡
echo  ---------------------------------------------------
echo.
set SEL=
set /p SEL="  ¹øÈ£ ÀÔ·Â: "
if "!SEL!"=="0" goto MAIN_MENU
if "!SEL!"=="" set SEL=1,2,3,4,5
:: ÀÔ·Â °ËÁõ: 1~30 ¼ýÀÚ¿Í ½°Ç¥/°ø¹é¸¸ Çã¿ë [Æ¯¼ö¹®ÀÚ°¡ for ¹®À» ±ú¶ß·Á ¸ØÃß°Å³ª, ¾ø´Â ¹øÈ£·Î °¡Â¥ ¿Ï·á°¡ ¶ß´Â °Í ¹æÁö]
powershell -NoProfile -ExecutionPolicy Bypass -Command "try { $ok = ($env:SEL -match '^[0-9, ]+$') -and ($env:SEL -match '[1-9]'); foreach($n in ($env:SEL -split '[, ]+')){ if($n -ne '' -and $n -notmatch '^([1-9]|[12][0-9]|30)$'){ $ok = $false } }; if($ok){ exit 0 } else { exit 1 } } catch { exit 1 }" >nul 2>&1
if errorlevel 1 (
    echo.
    echo  [¾È³»] ¹øÈ£´Â 1ºÎÅÍ 30 »çÀÌÀÇ ¼ýÀÚ¸¸, ½°Ç¥·Î ±¸ºÐÇØ¼­ ÀÔ·ÂÇÏ¼¼¿ä. ¿¹: 1,3,6
    pause
    goto DO_SELECT
)

echo.
echo  ¼±ÅÃ: !SEL!
echo  ---------------------------------------------------
echo  ¼³Ä¡ÇÒ µµ±¸:
for %%n in (%SEL:,= %) do (
    if "%%n"=="1" echo    - Git
    if "%%n"=="2" echo    - Python 3
    if "%%n"=="3" echo    - Node.js LTS
    if "%%n"=="4" echo    - VS Code
    if "%%n"=="5" echo    - Windows Terminal
    if "%%n"=="6" echo    - GitHub CLI
    if "%%n"=="7" echo    - PowerShell 7
    if "%%n"=="8" echo    - pnpm
    if "%%n"=="9" echo    - Ollama
    if "%%n"=="10" echo    - Bun
    if "%%n"=="11" echo    - Java 21 LTS
    if "%%n"=="12" echo    - Flutter+Dart
    if "%%n"=="13" echo    - Go
    if "%%n"=="14" echo    - Rust
    if "%%n"=="15" echo    - Ruby
    if "%%n"=="16" echo    - PHP
    if "%%n"=="17" echo    - Git LFS
    if "%%n"=="18" echo    - Stripe CLI
    if "%%n"=="19" echo    - Vercel CLI [npm]
    if "%%n"=="20" echo    - Supabase CLI [npm]
    if "%%n"=="21" echo    - Stripe SDK [npm]
    if "%%n"=="22" echo    - Resend SDK [npm]
    if "%%n"=="23" echo    - Railway CLI [npm]
    if "%%n"=="24" echo    - Clerk [npm]
    if "%%n"=="25" echo    - Prisma [npm]
    if "%%n"=="26" echo    - Uploadthing [npm]
    if "%%n"=="27" echo    - uv
    if "%%n"=="28" echo    - Android Studio
    if "%%n"=="29" echo    - adb [Android ÇÃ·§Æû µµ±¸]
    if "%%n"=="30" echo    - scrcpy [Æù È­¸é ¹Ì·¯¸µ]
)
echo  ---------------------------------------------------
set CONFIRM_SEL=
set /p CONFIRM_SEL="  1=¼³Ä¡ ½ÃÀÛ / 2=´Ù½Ã ¼±ÅÃ: "
if "!CONFIRM_SEL!"=="1" set CONFIRM_SEL=y
if /i "!CONFIRM_SEL!" NEQ "y" goto DO_SELECT
echo.
call :ASK_EXISTING

set LEVEL_NAME=¼±ÅÃ¼³Ä¡
set DISK_MIN=3
set TOTAL=0
set CURRENT=0
set INSTALL_COUNT=0
set SKIP_COUNT=0
set FAIL_COUNT=0
del "%REPORT_FILE%.tmp" >nul 2>&1

set START_TIME=%TIME%
for %%n in (%SEL:,= %) do set /a TOTAL+=1

>> "%LOG_FILE%" echo.
>> "%LOG_FILE%" echo === ¼±ÅÃ ¼³Ä¡ ¸ñ·Ï: !SEL! ===

:: pnpm(8), Bun(10), npm µµ±¸(19-26) -> Node.js ¼±Çà ¼³Ä¡
set NEED_NODE=
for %%n in (8 10 19 20 21 22 23 24 25 26) do (
    for %%s in (!SEL!) do if "%%s"=="%%n" set NEED_NODE=1
)
if defined NEED_NODE (
    where node >nul 2>&1
    if errorlevel 1 (
        echo  [¾È³»] Node.js°¡ ÇÊ¿äÇÕ´Ï´Ù. ¸ÕÀú ¼³Ä¡ÇÕ´Ï´Ù.
        set /a TOTAL+=1
        call :INSTALL "Node.js LTS" "OpenJS.NodeJS.LTS"
    )
)
set NEED_NODE=

:: Flutter(12) -> Git ¼±Çà ¼³Ä¡ (Flutter ´Â git À¸·Î ¹ÞÀ½. Java ´Â ÇÊ¿ä ¾øÀ½)
echo !SEL! | findstr /C:"12" >nul 2>&1
if not errorlevel 1 (
    call :FIND_GIT
    if not defined FL_GIT (
        echo  [¾È³»] Flutter´Â GitÀÌ ÇÊ¿äÇÕ´Ï´Ù. ¸ÕÀú ¼³Ä¡ÇÕ´Ï´Ù.
        set /a TOTAL+=1
        call :INSTALL "Git" "Git.Git"
    )
)

set MOB_SHOW=
set RUST_SHOW=
for %%n in (%SEL:,= %) do (
    if "%%n"=="1"  call :INSTALL "Git" "Git.Git"
    if "%%n"=="2"  call :INSTALL "Python 3" "Python.Python.3.13"
    if "%%n"=="3"  call :INSTALL "Node.js LTS" "OpenJS.NodeJS.LTS"
    if "%%n"=="4"  call :INSTALL "VS Code" "Microsoft.VisualStudioCode"
    if "%%n"=="5"  call :INSTALL "Windows Terminal" "Microsoft.WindowsTerminal"
    if "%%n"=="6"  call :INSTALL "GitHub CLI" "GitHub.cli"
    if "%%n"=="7"  call :INSTALL "PowerShell 7" "Microsoft.PowerShell"
    if "%%n"=="8"  call :INSTALL "pnpm" "pnpm.pnpm"
    if "%%n"=="9"  call :INSTALL "Ollama" "Ollama.Ollama"
    if "%%n"=="10" call :INSTALL "Bun" "Oven-sh.Bun"
    if "%%n"=="11" call :INSTALL "Java 21 LTS" "EclipseAdoptium.Temurin.21.JDK"
    if "%%n"=="12" call :INSTALL_FLUTTER
    if "%%n"=="13" call :INSTALL "Go" "GoLang.Go"
    if "%%n"=="14" call :INSTALL "Rust" "Rustlang.Rustup"
    if "%%n"=="15" call :INSTALL "Ruby" "RubyInstallerTeam.RubyWithDevKit.3.3"
    if "%%n"=="16" call :INSTALL "PHP" "PHP.PHP.8.4"
    if "%%n"=="17" call :INSTALL "Git LFS" "GitHub.GitLFS"
    if "%%n"=="18" call :INSTALL "Stripe CLI" "Stripe.StripeCli"
    if "%%n"=="19" call :NPM_INSTALL "Vercel CLI" "vercel"
    if "%%n"=="20" call :NPM_INSTALL "Supabase CLI" "supabase"
    if "%%n"=="21" call :NPM_INSTALL "Stripe SDK" "stripe"
    if "%%n"=="22" call :NPM_INSTALL "Resend SDK" "resend"
    if "%%n"=="23" call :NPM_INSTALL "Railway CLI" "@railway/cli"
    if "%%n"=="24" call :NPM_INSTALL "Clerk" "@clerk/clerk-sdk-node"
    if "%%n"=="25" call :NPM_INSTALL "Prisma" "prisma"
    if "%%n"=="26" call :NPM_INSTALL "Uploadthing" "uploadthing"
    if "%%n"=="27" call :INSTALL "uv" "astral-sh.uv"
    if "%%n"=="28" call :INSTALL "Android Studio" "Google.AndroidStudio"
    if "%%n"=="29" call :INSTALL "adb [Android ÇÃ·§Æû µµ±¸]" "Google.PlatformTools"
    if "%%n"=="30" call :INSTALL "scrcpy [Æù È­¸é ¹Ì·¯¸µ]" "Genymobile.scrcpy"
    if "%%n"=="12" set MOB_SHOW=1
    if "%%n"=="28" set MOB_SHOW=1
    if "%%n"=="29" set MOB_SHOW=1
    if "%%n"=="14" set RUST_SHOW=1
)

if defined MOB_SHOW call :POST_MOBILE
set MOB_SHOW=
if defined RUST_SHOW call :RUST_NOTE
set RUST_SHOW=
call :MAKE_REPORTS
call :PATH_CHECK
call :DONE_MSG
goto MAIN_MENU

:: ============================================================
:: ¹öÀü ¼±ÅÃ ¼³Ä¡ (¾ÈÁ¤/LTS ¹öÀü¸¸)
:: ============================================================
:DO_VERSION
cls
echo.
echo  [¹öÀü ¼±ÅÃ ¼³Ä¡] Æ¯Á¤ ¾ÈÁ¤(LTS) ¹öÀüÀ» °ñ¶ó ¼³Ä¡ÇÕ´Ï´Ù.
echo  Àß ¸ð¸£°ÚÀ¸¸é [0]À¸·Î µ¹¾Æ°¡ [1] ¿ÕÃÊº¸ ¶Ç´Â [A] ÃßÃµ ¼³Ä¡¸¦ ¾²¼¼¿ä.
echo  ---------------------------------------------------
echo    [1] Python      [2] Java(JDK)      [3] Ruby
echo    [0] ¸ÞÀÎ ¸Þ´º·Î
echo.
set VER_LANG=
set /p VER_LANG="  ¾ð¾î ¹øÈ£: "
if "!VER_LANG!"=="0" goto MAIN_MENU
if "!VER_LANG!"=="1" goto VER_PYTHON
if "!VER_LANG!"=="2" goto VER_JAVA
if "!VER_LANG!"=="3" goto VER_RUBY
goto DO_VERSION

:VER_PYTHON
echo.
echo  [Python ¹öÀü] ¾ÈÁ¤ ¹öÀü¸¸ - Àß ¸ð¸£¸é ±×³É Enter
echo    [1] 3.13    [2] 3.12    [3] 3.11    [0] µÚ·Î
set PV=
set /p PV="  ¼±ÅÃ (±âº»=ÃÖ½Å ±ÇÀå): "
if "!PV!"=="0" goto DO_VERSION
if not "!PV!"=="" if not "!PV!"=="1" if not "!PV!"=="2" if not "!PV!"=="3" (
    echo  [¾È³»] ¸ñ·Ï¿¡ ÀÖ´Â ¹øÈ£¸¸ ÀÔ·ÂÇØ ÁÖ¼¼¿ä.
    goto VER_PYTHON
)
set VER_NAME=Python
set VER_ID=Python.Python.3.13
if "!PV!"=="1" set VER_ID=Python.Python.3.13
if "!PV!"=="2" set VER_ID=Python.Python.3.12
if "!PV!"=="3" set VER_ID=Python.Python.3.11
goto VER_INSTALL

:VER_JAVA
echo.
echo  [Java(JDK) ¹öÀü] ÀüºÎ LTS - Àß ¸ð¸£¸é ±×³É Enter
echo    [1] 21(±ÇÀå)    [2] 17    [3] 11    [4] 8    [0] µÚ·Î
set JV=
set /p JV="  ¼±ÅÃ (±âº»=21 LTS): "
if "!JV!"=="0" goto DO_VERSION
if not "!JV!"=="" if not "!JV!"=="1" if not "!JV!"=="2" if not "!JV!"=="3" if not "!JV!"=="4" (
    echo  [¾È³»] ¸ñ·Ï¿¡ ÀÖ´Â ¹øÈ£¸¸ ÀÔ·ÂÇØ ÁÖ¼¼¿ä.
    goto VER_JAVA
)
set VER_NAME=Java-JDK
set VER_ID=EclipseAdoptium.Temurin.21.JDK
if "!JV!"=="2" set VER_ID=EclipseAdoptium.Temurin.17.JDK
if "!JV!"=="3" set VER_ID=EclipseAdoptium.Temurin.11.JDK
if "!JV!"=="4" set VER_ID=EclipseAdoptium.Temurin.8.JDK
goto VER_INSTALL

:VER_RUBY
echo.
echo  [Ruby ¹öÀü] ¾ÈÁ¤ ¹öÀü - Àß ¸ð¸£¸é ±×³É Enter
echo    [1] 3.3(±ÇÀå)    [2] 3.2    [0] µÚ·Î
set RV=
set /p RV="  ¼±ÅÃ (±âº»=3.3): "
if "!RV!"=="0" goto DO_VERSION
if not "!RV!"=="" if not "!RV!"=="1" if not "!RV!"=="2" (
    echo  [¾È³»] ¸ñ·Ï¿¡ ÀÖ´Â ¹øÈ£¸¸ ÀÔ·ÂÇØ ÁÖ¼¼¿ä.
    goto VER_RUBY
)
set VER_NAME=Ruby
set VER_ID=RubyInstallerTeam.RubyWithDevKit.3.3
if "!RV!"=="2" set VER_ID=RubyInstallerTeam.RubyWithDevKit.3.2
goto VER_INSTALL

:VER_INSTALL
set LEVEL_NAME=¹öÀü¼±ÅÃ
set DISK_MIN=3
set TOTAL=1
set CURRENT=0
set INSTALL_COUNT=0
set SKIP_COUNT=0
set FAIL_COUNT=0
set UPGRADE_MODE=skip
del "%REPORT_FILE%.tmp" >nul 2>&1
set PRE_CHECK_RETURN=VER_INSTALL2
goto PRE_CHECK

:VER_INSTALL2
cls
echo.
echo  [¹öÀü ¼±ÅÃ ¼³Ä¡] !VER_NAME! : !VER_ID! ¸¦ ¼³Ä¡ÇÕ´Ï´Ù.
echo.
>> "%LOG_FILE%" echo === ¹öÀü¼±ÅÃ ¼³Ä¡: !VER_ID! : %TIME% ===
call :INSTALL "!VER_NAME!" "!VER_ID!"
call :MAKE_REPORTS
call :PATH_CHECK
call :DONE_MSG
goto MAIN_MENU

:DO_UPDATE
cls
echo.
echo  [¾ÈÀü ¾÷µ¥ÀÌÆ®] º£Å¸°¡ ¾Æ´Ñ '¾ÈÁ¤(LTS)' ¹öÀüÀ¸·Î¸¸ Á¡°ËÇÏ°í ¾÷µ¥ÀÌÆ®ÇÕ´Ï´Ù.
echo.
>> "%LOG_FILE%" echo === ÀüÃ¼ ¾÷µ¥ÀÌÆ® ½ÃÀÛ: %TIME% ===

echo  (Node¿Í Java´Â LTS ¶óÀÎ ¾È¿¡¼­¸¸ ¿Ã¶ó°©´Ï´Ù. ÀÌ Å°Æ®°¡ ´Ù·ç´Â µµ±¸¸¦ ¿Ã¸®¸ç, Á÷Á¢ ¼³Ä¡ÇÑ °Íµµ Æ÷ÇÔµË´Ï´Ù.)
echo.
echo  [È®ÀÎ] Âü°í·Î, Áö±Ý ¾÷µ¥ÀÌÆ® °¡´ÉÇÑ ÀüÃ¼ ¸ñ·ÏÀÔ´Ï´Ù...
winget upgrade --source winget --accept-source-agreements
echo.
set DO_UPD=
set /p DO_UPD="  Å°Æ® µµ±¸¸¦ ¾ÈÀüÇÏ°Ô ¾÷µ¥ÀÌÆ®ÇÒ±î¿ä? 1=¿¹ / 2=¾Æ´Ï¿À: "
if "!DO_UPD!"=="1" set DO_UPD=y
if /i "!DO_UPD!" NEQ "y" goto MAIN_MENU
echo.
set UPD_OK=0
set UPD_FAIL=0
set UPD_UNK=0
for %%p in (Git.Git GitHub.GitLFS OpenJS.NodeJS.LTS GitHub.cli Microsoft.PowerShell pnpm.pnpm Oven-sh.Bun Ollama.Ollama Microsoft.VisualStudioCode Microsoft.WindowsTerminal EclipseAdoptium.Temurin.21.JDK GoLang.Go Rustlang.Rustup Stripe.StripeCli RubyInstallerTeam.RubyWithDevKit.3.3 PHP.PHP.8.4 EclipseAdoptium.Temurin.17.JDK EclipseAdoptium.Temurin.11.JDK EclipseAdoptium.Temurin.8.JDK Python.Python.3.13 Python.Python.3.12 Python.Python.3.11 RubyInstallerTeam.RubyWithDevKit.3.2 Google.AndroidStudio Google.PlatformTools Genymobile.scrcpy astral-sh.uv Obsidian.Obsidian MarkText.MarkText Zettlr.Zettlr) do call :UPDATE_ONE %%p
if defined ADMIN_SKIPPED (
    echo  [¾È³»] °ü¸®ÀÚ ±ÇÇÑÀÌ ¾ø¾î È®ÀÎ Ã¢ÀÌ ¶ß´Â µµ±¸´Â ¿Ã¸®Áö ¾Ê¾Ò½À´Ï´Ù [Node.js, JDK, Go, Android Studio, Docker µî].
    echo         ÀÌ ÆÄÀÏÀ» ¸¶¿ì½º ¿ìÅ¬¸¯ ÈÄ "°ü¸®ÀÚ ±ÇÇÑÀ¸·Î ½ÇÇà"À¸·Î ´Ù½Ã ¿­¸é ¾÷µ¥ÀÌÆ®µË´Ï´Ù.
    set ADMIN_SKIPPED=
)
echo  [¾È³»] Flutter ´Â winget ÀÌ ¾Æ´Ï¶ó ÅÍ¹Ì³Î¿¡¼­ flutter upgrade ·Î ¾÷µ¥ÀÌÆ®ÇÏ¼¼¿ä.
echo  [¾È³»] Docker Desktop Àº ÇÁ·Î±×·¥ ¾È¿¡¼­ ½º½º·Î ¾÷µ¥ÀÌÆ®ÇÕ´Ï´Ù.
echo  [¾È³»] PostgreSQL Àº DB µ¥ÀÌÅÍ º¸È£¸¦ À§ÇØ Å°Æ®°¡ ÀÚµ¿À¸·Î ¿Ã¸®Áö ¾Ê½À´Ï´Ù. ¹öÀüÀ» ¿Ã¸± ¶§´Â µ¥ÀÌÅÍ¸¦ ¹é¾÷ÇÑ µÚ Á÷Á¢ ÇÏ¼¼¿ä.
echo  [¾È³»] C++ ºôµå µµ±¸´Â ½ÃÀÛ ¸Þ´ºÀÇ Visual Studio Installer ¿¡¼­ ¾÷µ¥ÀÌÆ®ÇÏ¼¼¿ä.
>> "%LOG_FILE%" echo ÀüÃ¼ ¾÷µ¥ÀÌÆ® ³¡: %TIME% - ¿Ã¸° °Í !UPD_OK!°³, ¸ø ¿Ã¸° °Í !UPD_FAIL!°³, È®ÀÎ ¸ø ÇÔ !UPD_UNK!°³
echo.
if !UPD_UNK! GTR 0 (
    echo  [È®ÀÎ ÇÊ¿ä] !UPD_UNK!°³´Â ¼³Ä¡µÇ¾î ÀÖ´ÂÁö È®ÀÎÇÏÁö ¸øÇØ °Ç³Ê¶Ù¾ú¾î¿ä. winget [¾Û ¼³Ä¡ °ü¸®ÀÚ] »óÅÂ¸¦ È®ÀÎÇØ ÁÖ¼¼¿ä.
    echo  ¿Ã¸° °Í !UPD_OK!°³, ¸ø ¿Ã¸° °Í !UPD_FAIL!°³, È®ÀÎ ¸ø ÇÑ °Í !UPD_UNK!°³.
) else echo  [¿Ï·á] ¾÷µ¥ÀÌÆ®¸¦ ¸¶ÃÆ¾î¿ä. ¿Ã¸° °Í !UPD_OK!°³, ¸ø ¿Ã¸° °Í !UPD_FAIL!°³.
pause
goto MAIN_MENU

:: ¼³Ä¡µÇ¾î ÀÖ´Â °Í¸¸ ¿Ã¸®°í, ¸ø ¿Ã¸®¸é ±×·¸´Ù°í ¾Ë¸³´Ï´Ù
:UPDATE_ONE
winget list --id %~1 -e --source winget --accept-source-agreements >nul 2>&1
set "LIST_RC=!errorlevel!"
if "!LIST_RC!"=="-1978335212" goto :eof
if not "!LIST_RC!"=="0" (
    set /a UPD_UNK+=1
    >> "%LOG_FILE%" echo   È®ÀÎ ¸ø ÇÔ: %~1 [errorlevel=!LIST_RC!]
    goto :eof
)
set "ADMIN_TOOL="
if not defined IS_ELEV call :IS_ADMIN_TOOL "%~1"
if defined ADMIN_TOOL set ADMIN_SKIPPED=1
if defined ADMIN_TOOL goto :eof
winget upgrade --id %~1 -e --source winget --accept-source-agreements --accept-package-agreements --silent >nul 2>&1
set INST_ERR=!errorlevel!
if "!INST_ERR!"=="0" goto UPDATE_OK
if "!INST_ERR!"=="-1978334967" goto UPDATE_OK
if "!INST_ERR!"=="-1978335189" goto :eof
if "!INST_ERR!"=="-1978335153" goto :eof
if "!INST_ERR!"=="-1978335128" goto :eof
if "!INST_ERR!"=="-1978335152" goto :eof
set /a UPD_FAIL+=1
echo  [½ÇÆÐ] %~1 - Áö±Ý ¹öÀüÀº ±×´ë·Î¿¹¿ä. ±× ÇÁ·Î±×·¥À» ´Ý°í ´Ù½Ã ÇØ º¸¼¼¿ä.
>> "%LOG_FILE%" echo   ¾÷µ¥ÀÌÆ® ½ÇÆÐ: %~1 [errorlevel=!INST_ERR!]
goto :eof
:UPDATE_OK
set /a UPD_OK+=1
echo  [¾÷±×·¹ÀÌµå] %~1
goto :eof

:: ============================================================
:: Á¦°Å
:: ============================================================
:DO_REMOVE
cls
echo.
echo  [Á¦°Å ¸Þ´º]
echo    [1] °³º° µµ±¸ Á¦°Å
echo    [2] ÀüÃ¼ Á¦°Å
echo    [0] ¸ÞÀÎ ¸Þ´º
echo.
echo  * ¾î´À ÂÊÀÌµç Áö¿ï ¸ñ·ÏÀ» ¸ÕÀú º¸¿© ÁÖ°í, Á÷Á¢ È®ÀÎÇØ¾ß Áö¿ó´Ï´Ù.
echo  * 0 = ¸ÞÀÎ ¸Þ´º·Î µ¹¾Æ°¡±â
set REM_CHOICE=
set /p REM_CHOICE="  ¹øÈ£: "
if "!REM_CHOICE!"=="0" goto MAIN_MENU
if "!REM_CHOICE!"=="1" goto REMOVE_ONE
if "!REM_CHOICE!"=="2" goto REMOVE_ALL
goto DO_REMOVE

:REMOVE_ONE
cls
echo.
echo  [°³º° Á¦°Å] Áö¿ï µµ±¸ÀÇ ¹øÈ£¸¦ ÀÔ·ÂÇÏ¼¼¿ä.
echo  ¹øÈ£¸¦ °ñ¶óµµ ¹Ù·Î Áö¿ìÁö ¾Ê¾Æ¿ä. ¸ÕÀú Áö¿ï ¸ñ·ÏÀ» º¸¿© µå¸³´Ï´Ù.
echo.
echo  [1]Git  [2]Python  [3]Node.js  [4]VSCode  [5]WinTerminal
echo  [6]GitHub CLI  [7]PS7  [8]pnpm  [9]Ollama  [10]Bun
echo  [11]Java ÀüºÎ[8¡¤11¡¤17¡¤21]  [12]Flutter  [13]Go  [14]Rust  [15]Ruby  [16]PHP
echo  [17]Git LFS  [18]Stripe CLI
echo  [19]uv
echo  [20]Android Studio  [21]adb  [22]scrcpy
echo  [23]Obsidian  [24]MarkText  [25]Zettlr
echo  [26]Docker Desktop  [27]PostgreSQL  [28]C++ ºôµå µµ±¸
echo  [29]Vercel CLI  [30]Supabase CLI  [31]Stripe SDK  [32]Resend SDK   [npm]
echo  [33]Railway CLI  [34]Clerk  [35]Prisma  [36]Uploadthing          [npm]
echo  [0] µÚ·Î
echo.
set REM_SEL=
set /p REM_SEL="  ¹øÈ£: "
if "!REM_SEL!"=="0"  goto DO_REMOVE
set REM_OK=
for /L %%i in (1,1,36) do if "!REM_SEL!"=="%%i" set REM_OK=1
if not defined REM_OK (
    echo.
    echo  [¾È³»] ¸ñ·Ï¿¡ ÀÖ´Â ¹øÈ£ 1~36 Áß¿¡¼­ ÀÔ·ÂÇÏ¼¼¿ä. ¾Æ¹«°Íµµ Á¦°ÅÇÏÁö ¾Ê¾Ò½À´Ï´Ù.
    pause
    goto REMOVE_ONE
)

set REM_CANCEL=
set REM_FAIL=
:: PostgreSQL °ú C++ ºôµå µµ±¸´Â µû·Î È®ÀÎÇÏ´Â È­¸éÀÌ ÀÖ½À´Ï´Ù
if "!REM_SEL!"=="27" goto REMOVE_SPECIAL
if "!REM_SEL!"=="28" goto REMOVE_SPECIAL
call :REM_RESET
echo.
echo  ¼³Ä¡µÇ¾î ÀÖ´ÂÁö È®ÀÎÇÏ´Â ÁßÀÌ¿¡¿ä. ¾ÆÁ÷ ¾Æ¹«°Íµµ Áö¿ìÁö ¾Ê¾Ò¾î¿ä.
call :REM_PICK !REM_SEL!
call :REM_CONFIRM_RUN
if "!REM_SEL!"=="20" echo  [¾È³»] Android SDK Æú´õ [%LOCALAPPDATA%\Android\Sdk] ´Â Áö¿ìÁö ¾Ê¾Ò½À´Ï´Ù. ÇÊ¿äÇÏ¸é Á÷Á¢ »èÁ¦ÇÏ¼¼¿ä.
pause
goto MAIN_MENU

:REMOVE_SPECIAL
if "!REM_SEL!"=="27" call :REMOVE_PG
if "!REM_SEL!"=="28" call :REMOVE_BUILDTOOLS
echo.
if defined REM_CANCEL (echo  [¾È³»] Ãë¼ÒÇß½À´Ï´Ù. ¾Æ¹«°Íµµ Á¦°ÅÇÏÁö ¾Ê¾Ò½À´Ï´Ù.) else if not defined REM_FAIL echo  [¿Ï·á] Á¦°Å ÀÛ¾÷À» ¸¶ÃÆ¾î¿ä.
pause
goto MAIN_MENU

:REMOVE_ALL
echo.
echo  [ÀüÃ¼ Á¦°Å] ÀÌ Å°Æ®°¡ ´Ù·ç´Â µµ±¸ Áß Áö±Ý ¼³Ä¡µÇ¾î ÀÖ´Â °ÍÀ» Ã£½À´Ï´Ù. Á÷Á¢ ¼³Ä¡ÇÑ °Íµµ Æ÷ÇÔµË´Ï´Ù.
echo  Ã£´Â ÁßÀÌ¿¡¿ä. 1ºÐÂë °É¸± ¼ö ÀÖ¾î¿ä. ¾ÆÁ÷ ¾Æ¹«°Íµµ Áö¿ìÁö ¾Ê¾Ò¾î¿ä.
call :REM_RESET
call :REM_NPM_CHECK
if defined NPM_OK for %%p in (vercel supabase stripe resend @railway/cli @clerk/clerk-sdk-node prisma uploadthing) do call :REM_ADD_NPM %%p
if not defined NPM_OK if exist "%APPDATA%\npm\node_modules" (
    set /a REM_UNK+=1
    set "REM_UNKNAMES=!REM_UNKNAMES! [npm µµ±¸ - npm ÀÌ µ¿ÀÛÇÏÁö ¾ÊÀ½]"
)
call :REM_ADD "Obsidian" "Obsidian.Obsidian"
call :REM_ADD "MarkText" "MarkText.MarkText"
call :REM_ADD "Zettlr" "Zettlr.Zettlr"
call :REM_ADD "Docker Desktop" "Docker.DockerDesktop"
call :REM_ADD "scrcpy" "Genymobile.scrcpy"
call :REM_ADD "adb" "Google.PlatformTools"
call :REM_ADD "Android Studio" "Google.AndroidStudio"
call :REM_ADD "uv" "astral-sh.uv"
call :REM_ADD "Git LFS" "GitHub.GitLFS"
call :REM_ADD "Stripe CLI" "Stripe.StripeCli"
call :REM_ADD "PHP 8.4" "PHP.PHP.8.4"
call :REM_ADD "Ruby 3.3" "RubyInstallerTeam.RubyWithDevKit.3.3"
call :REM_ADD "Ruby 3.2" "RubyInstallerTeam.RubyWithDevKit.3.2"
call :REM_ADD "Rust" "Rustlang.Rustup"
call :REM_ADD "Go" "GoLang.Go"
call :REM_ADD "Java 21" "EclipseAdoptium.Temurin.21.JDK"
call :REM_ADD "Java 17" "EclipseAdoptium.Temurin.17.JDK"
call :REM_ADD "Java 11" "EclipseAdoptium.Temurin.11.JDK"
call :REM_ADD "Java 8" "EclipseAdoptium.Temurin.8.JDK"
call :REM_ADD "Bun" "Oven-sh.Bun"
call :REM_ADD "pnpm" "pnpm.pnpm"
call :REM_ADD "Ollama" "Ollama.Ollama"
call :REM_ADD "PowerShell 7" "Microsoft.PowerShell"
call :REM_ADD "GitHub CLI" "GitHub.cli"
call :REM_ADD "Windows Terminal" "Microsoft.WindowsTerminal"
call :REM_ADD "VS Code" "Microsoft.VisualStudioCode"
call :REM_ADD "Node.js LTS" "OpenJS.NodeJS.LTS"
call :REM_ADD "Python 3.13" "Python.Python.3.13"
call :REM_ADD "Python 3.12" "Python.Python.3.12"
call :REM_ADD "Python 3.11" "Python.Python.3.11"
call :REM_ADD "Git" "Git.Git"
call :REM_ADD_FLUTTER
call :REM_CONFIRM_RUN
echo.
echo  [¾È³»] Android SDK Æú´õ [%LOCALAPPDATA%\Android\Sdk] ´Â Áö¿ìÁö ¾Ê¾Ò½À´Ï´Ù. ÇÊ¿äÇÏ¸é Á÷Á¢ »èÁ¦ÇÏ¼¼¿ä.
echo  [¾È³»] PostgreSQL °ú C++ ºôµå µµ±¸´Â µ¥ÀÌÅÍ¿Í ´Ù¸¥ ÇÁ·Î±×·¥¿¡ ¿µÇâÀÌ ÀÖ¾î ÀüÃ¼ Á¦°Å¿¡ ³ÖÁö ¾Ê¾Ò½À´Ï´Ù.
echo         ÇÊ¿äÇÏ¸é °³º° Á¦°ÅÀÇ 27¹ø 28¹øÀ» ¾²¼¼¿ä.
pause
goto MAIN_MENU

:: ---- Á¦°Å °øÅë: Áö¿ï °Í ¸ðÀ¸±â, ¸ñ·Ï º¸¿© ÁÖ±â, ³¹¸» È®ÀÎ, Áö¿î µÚ È®ÀÎ ----
:REM_RESET
set REM_N=0
set REM_UNK=0
set "REM_UNKNAMES="
set "REM_WARN_DOCKER="
goto :eof

:REM_PICK
if "%~1"=="1" call :REM_ADD "Git" "Git.Git"
if "%~1"=="2" call :REM_ADD "Python 3.13" "Python.Python.3.13"
if "%~1"=="2" call :REM_ADD "Python 3.12" "Python.Python.3.12"
if "%~1"=="2" call :REM_ADD "Python 3.11" "Python.Python.3.11"
if "%~1"=="3" call :REM_ADD "Node.js LTS" "OpenJS.NodeJS.LTS"
if "%~1"=="4" call :REM_ADD "VS Code" "Microsoft.VisualStudioCode"
if "%~1"=="5" call :REM_ADD "Windows Terminal" "Microsoft.WindowsTerminal"
if "%~1"=="6" call :REM_ADD "GitHub CLI" "GitHub.cli"
if "%~1"=="7" call :REM_ADD "PowerShell 7" "Microsoft.PowerShell"
if "%~1"=="8" call :REM_ADD "pnpm" "pnpm.pnpm"
if "%~1"=="9" call :REM_ADD "Ollama" "Ollama.Ollama"
if "%~1"=="10" call :REM_ADD "Bun" "Oven-sh.Bun"
if "%~1"=="11" call :REM_ADD "Java 21" "EclipseAdoptium.Temurin.21.JDK"
if "%~1"=="11" call :REM_ADD "Java 17" "EclipseAdoptium.Temurin.17.JDK"
if "%~1"=="11" call :REM_ADD "Java 11" "EclipseAdoptium.Temurin.11.JDK"
if "%~1"=="11" call :REM_ADD "Java 8" "EclipseAdoptium.Temurin.8.JDK"
if "%~1"=="13" call :REM_ADD "Go" "GoLang.Go"
if "%~1"=="14" call :REM_ADD "Rust" "Rustlang.Rustup"
if "%~1"=="15" call :REM_ADD "Ruby 3.3" "RubyInstallerTeam.RubyWithDevKit.3.3"
if "%~1"=="15" call :REM_ADD "Ruby 3.2" "RubyInstallerTeam.RubyWithDevKit.3.2"
if "%~1"=="16" call :REM_ADD "PHP 8.4" "PHP.PHP.8.4"
if "%~1"=="17" call :REM_ADD "Git LFS" "GitHub.GitLFS"
if "%~1"=="18" call :REM_ADD "Stripe CLI" "Stripe.StripeCli"
if "%~1"=="19" call :REM_ADD "uv" "astral-sh.uv"
if "%~1"=="20" call :REM_ADD "Android Studio" "Google.AndroidStudio"
if "%~1"=="21" call :REM_ADD "adb" "Google.PlatformTools"
if "%~1"=="22" call :REM_ADD "scrcpy" "Genymobile.scrcpy"
if "%~1"=="23" call :REM_ADD "Obsidian" "Obsidian.Obsidian"
if "%~1"=="24" call :REM_ADD "MarkText" "MarkText.MarkText"
if "%~1"=="25" call :REM_ADD "Zettlr" "Zettlr.Zettlr"
if "%~1"=="26" call :REM_ADD "Docker Desktop" "Docker.DockerDesktop"
if "%~1"=="12" call :REM_ADD_FLUTTER
if "%~1"=="29" call :REM_PICK_NPM vercel
if "%~1"=="30" call :REM_PICK_NPM supabase
if "%~1"=="31" call :REM_PICK_NPM stripe
if "%~1"=="32" call :REM_PICK_NPM resend
if "%~1"=="33" call :REM_PICK_NPM @railway/cli
if "%~1"=="34" call :REM_PICK_NPM @clerk/clerk-sdk-node
if "%~1"=="35" call :REM_PICK_NPM prisma
if "%~1"=="36" call :REM_PICK_NPM uploadthing
goto :eof

:: npm µµ±¸ ÇÏ³ª¸¦ °í¸¥ °æ¿ì: npm ÀÌ ¾øÀ¸¸é [¾ø´Ù] °¡ ¾Æ´Ï¶ó [È®ÀÎ ¸ø ÇÔ] ÀÔ´Ï´Ù
:REM_PICK_NPM
call :REM_NPM_CHECK
if defined NPM_OK (
    call :REM_ADD_NPM %~1
    goto :eof
)
set /a REM_UNK+=1
set "REM_UNKNAMES=!REM_UNKNAMES! [%~1 - npm ¾øÀ½ ¶Ç´Â µ¿ÀÛÇÏÁö ¾ÊÀ½]"
goto :eof

:: npm ÀÌ ÀÖ°í ½ÇÁ¦·Î µ¹¾Æ°¥ ¶§¸¸ NPM_OK=1 [node °¡ ¾øÀ¸¸é npm list °¡ ½ÇÆÐÇØ '¼³Ä¡ ¾È µÊ' À¸·Î º¸ÀÓ]
:REM_NPM_CHECK
set "NPM_OK="
where npm >nul 2>&1
if errorlevel 1 goto :eof
call npm --version >nul 2>&1
if not errorlevel 1 set "NPM_OK=1"
goto :eof

:: %~1 = ÀÌ¸§, %~2 = winget ID. ¼³Ä¡µÇ¾î ÀÖ´Â °Í¸¸ ´ã½À´Ï´Ù. -1978335212 = ¼³Ä¡µÇ¾î ÀÖÁö ¾ÊÀ½
:REM_ADD
winget list --id %~2 -e --source winget --accept-source-agreements >nul 2>&1
set "REM_RC=!errorlevel!"
if "!REM_RC!"=="-1978335212" goto :eof
if not "!REM_RC!"=="0" (
    set /a REM_UNK+=1
    set "REM_UNKNAMES=!REM_UNKNAMES! [%~1]"
    goto :eof
)
set /a REM_N+=1
set "REM_NAME_!REM_N!=%~1"
set "REM_ID_!REM_N!=%~2"
set "REM_KIND_!REM_N!=winget"
if "%~2"=="Docker.DockerDesktop" set REM_WARN_DOCKER=1
goto :eof

:REM_ADD_NPM
call npm list -g %~1 >nul 2>&1
if not "!errorlevel!"=="0" goto :eof
set /a REM_N+=1
set "REM_NAME_!REM_N!=%~1 [npm]"
set "REM_ID_!REM_N!=%~1"
set "REM_KIND_!REM_N!=npm"
goto :eof

:REM_ADD_FLUTTER
if not defined USERPROFILE goto :eof
if not exist "%USERPROFILE%\develop\flutter\bin\flutter.bat" goto :eof
set /a REM_N+=1
set "REM_NAME_!REM_N!=Flutter - Æú´õ ÅëÂ°·Î »èÁ¦: %USERPROFILE%\develop\flutter"
set "REM_ID_!REM_N!=flutter"
set "REM_KIND_!REM_N!=flutter"
goto :eof

:REM_CONFIRM_RUN
echo.
if !REM_UNK! GTR 0 echo  [È®ÀÎ ¸ø ÇÔ] ¼³Ä¡ ¿©ºÎ¸¦ È®ÀÎÇÏÁö ¸øÇØ °Çµå¸®Áö ¾Ê¾Æ¿ä:!REM_UNKNAMES!
if !REM_N! EQU 0 (
    if !REM_UNK! EQU 0 (
        echo  [¾È³»] Áö¿ï °ÍÀÌ ¾ø¾î¿ä. ¾Æ¹«°Íµµ Áö¿ìÁö ¾Ê¾Ò½À´Ï´Ù.
    ) else (
        echo  [¾È³»] È®ÀÎÇÏÁö ¸øÇØ ¾Æ¹«°Íµµ Áö¿ìÁö ¾Ê¾Ò½À´Ï´Ù. winget [¾Û ¼³Ä¡ °ü¸®ÀÚ] ¶Ç´Â npm »óÅÂ¸¦ È®ÀÎÇØ ÁÖ¼¼¿ä.
    )
    goto :eof
)
echo  ---------------------------------------------------
echo  ¾Æ·¡ !REM_N!°³¸¦ Áö¿ó´Ï´Ù.
echo  ---------------------------------------------------
for /l %%n in (1,1,!REM_N!) do echo    - !REM_NAME_%%n!
echo.
echo  [ÁÖÀÇ] ÀÌ Å°Æ®¸¦ ¾²±â ÀüºÎÅÍ ¾²´ø ÇÁ·Î±×·¥ÀÌ ÀÖÀ¸¸é Ãë¼ÒÇÏ¼¼¿ä.
if defined REM_WARN_DOCKER echo  [ÁÖÀÇ] Docker Desktop À» Áö¿ì¸é ¹Þ¾Æ µÐ ÀÌ¹ÌÁö, ÄÁÅ×ÀÌ³Ê, ÀúÀå µ¥ÀÌÅÍµµ ÇÔ²² Áö¿öÁý´Ï´Ù. ¸ÕÀú ¹é¾÷ÇÏ¼¼¿ä.
echo.
echo  Áö¿ì¸é µÇµ¹¸± ¼ö ¾ø¾î¿ä. Á¤¸» Áö¿ì·Á¸é ¾Æ·¡¿¡  »èÁ¦  ¶ó°í ÀÔ·ÂÇÏ°í Enter ¸¦ ´©¸£¼¼¿ä.
echo  ´Ù¸¥ ±ÛÀÚ¸¦ ³Ö°Å³ª ±×³É Enter ¸¦ ´©¸£¸é Ãë¼ÒµË´Ï´Ù.
set "REM_WORD="
set /p REM_WORD="  ÀÔ·Â: "
if not "!REM_WORD!"=="»èÁ¦" (
    echo  [¾È³»] Ãë¼ÒÇß¾î¿ä. ¾Æ¹«°Íµµ Áö¿ìÁö ¾Ê¾Ò½À´Ï´Ù.
    goto :eof
)
set REM_GONE=0
set REM_LEFT=0
set REM_DOUBT=0
set "REM_LEFTNAMES="
echo.
:: npm µµ±¸¸¦ ¸ÕÀú Áö¿ó´Ï´Ù [Node.js ¸¦ Áö¿î µÚ¿¡´Â npm ÀÌ ¾øÀ½]
for /l %%n in (1,1,!REM_N!) do if "!REM_KIND_%%n!"=="npm" call :REM_DO %%n
for /l %%n in (1,1,!REM_N!) do if not "!REM_KIND_%%n!"=="npm" call :REM_DO %%n
echo.
echo  [°á°ú] Áö¿ò !REM_GONE!°³, ³²À½ !REM_LEFT!°³, È®ÀÎ ¸ø ÇÔ !REM_DOUBT!°³
set /a REM_BAD=REM_LEFT+REM_DOUBT
if !REM_BAD! GTR 0 (
    echo  ´Ù½Ã È®ÀÎÇÒ °Í:!REM_LEFTNAMES!
    echo  Àá½Ã µÚ ´Ù½Ã È®ÀÎÇÏ°Å³ª, Windows ¼³Á¤ÀÇ [¾Û - ¼³Ä¡µÈ ¾Û] ¿¡¼­ Á÷Á¢ Áö¿ö ÁÖ¼¼¿ä.
)
>> "%LOG_FILE%" echo Á¦°Å °á°ú: Áö¿ò !REM_GONE! / ³²À½ !REM_LEFT! / È®ÀÎ ¸ø ÇÔ !REM_DOUBT!
goto :eof

:REM_DO
set "RN=!REM_NAME_%~1!"
set "RI=!REM_ID_%~1!"
set "RK=!REM_KIND_%~1!"
echo  Áö¿ì´Â Áß: !RN!  [½Ã°£ÀÌ °É¸± ¼ö ÀÖ¾î¿ä]
if "!RK!"=="npm" goto REM_DO_NPM
if "!RK!"=="flutter" goto REM_DO_FLUTTER
winget uninstall --id !RI! -e --source winget --silent >nul 2>&1
winget list --id !RI! -e --source winget --accept-source-agreements >nul 2>&1
set "REM_RC=!errorlevel!"
if "!REM_RC!"=="-1978335212" goto REM_GONE_OK
if "!REM_RC!"=="0" goto REM_STILL
set /a REM_DOUBT+=1
set "REM_LEFTNAMES=!REM_LEFTNAMES! [!RN!]"
echo     [È®ÀÎ ¸ø ÇÔ] !RN!
>> "%LOG_FILE%" echo   È®ÀÎ ¸ø ÇÔ: !RN! [errorlevel=!REM_RC!]
goto :eof
:REM_DO_NPM
call npm uninstall -g !RI! >nul 2>&1
call npm list -g !RI! >nul 2>&1
if "!errorlevel!"=="1" goto REM_GONE_OK
goto REM_STILL
:REM_DO_FLUTTER
set REM_CONFIRMED=1
call :REMOVE_FLUTTER
set "REM_CONFIRMED="
if not exist "%USERPROFILE%\develop\flutter" goto REM_GONE_OK
goto REM_STILL
:REM_GONE_OK
set /a REM_GONE+=1
echo     [Áö¿ò] !RN!
>> "%LOG_FILE%" echo   Áö¿ò: !RN!
goto :eof
:REM_STILL
set /a REM_LEFT+=1
set "REM_LEFTNAMES=!REM_LEFTNAMES! [!RN!]"
echo     [³²¾Æ ÀÖÀ½] !RN!
>> "%LOG_FILE%" echo   ³²¾Æ ÀÖÀ½: !RN!
goto :eof

:: ============================================================
:: ¼öµ¿ ¼³Ä¡ ¾È³» (Cursor ÃÖ¿ì¼±)
:: ============================================================
:DO_MANUAL
cls
echo.
echo  [Á÷Á¢ ´Ù¿î·Îµå ¸µÅ©]
echo  - AI ÄÚµù ¿¡µðÅÍ [17] Cursor ¸¦ °¡Àå ¸ÕÀú ¼³Ä¡ÇÏ´Â °ÍÀ» ÃßÃµÇÕ´Ï´Ù.
echo  winget ¼³Ä¡°¡ ¾È µÉ ¶§ °ø½Ä »çÀÌÆ®¿¡¼­ Á÷Á¢ ¹ÞÀ¸¼¼¿ä.
echo  ---------------------------------------------------
echo  ¹øÈ£¸¦ ÀÔ·ÂÇÏ°Å³ª, URL À§¿¡¼­ Ctrl+Å¬¸¯ ÇÏ¸é ºê¶ó¿ìÀú¿¡¼­ ¿­¸³´Ï´Ù.
echo.
echo   --- ¿ÕÃÊº¸ µµ±¸ ---
echo    [1]  Git               https://git-scm.com/download/win
echo    [2]  Python 3          https://www.python.org/downloads/
echo    [3]  Node.js LTS       https://nodejs.org/en/download
echo    [4]  VS Code           https://code.visualstudio.com/download
echo    [5]  Windows Terminal  https://aka.ms/terminal
echo.
echo   --- Áß±Þ µµ±¸ ---
echo    [6]  GitHub CLI        https://cli.github.com/
echo    [7]  PowerShell 7      https://github.com/PowerShell/PowerShell/releases/latest
echo    [8]  pnpm              https://pnpm.io/installation
echo    [9]  Ollama            https://ollama.com/download/windows
echo    [10] Bun               https://bun.sh/
echo.
echo   --- °í±Þ µµ±¸ ---
echo    [11] Java 21 LTS       https://adoptium.net/
echo    [12] Flutter           https://docs.flutter.dev/get-started/install/windows
echo    [13] Go                https://go.dev/dl/
echo    [14] Rust              https://rustup.rs/
echo.
echo   --- ¿ÃÀÎ¿ø µµ±¸ ---
echo    [15] Ruby              https://rubyinstaller.org/downloads/
echo    [16] PHP               https://windows.php.net/download/
echo.
echo   --- AI µµ±¸ (º°µµ ¼³Ä¡ ÇÊ¿ä) ---
echo    [17] Cursor            https://cursor.com/ko/download
echo    [18] Claude Desktop    https://claude.com/ko-kr/download
echo    [19] GitHub Desktop    https://desktop.github.com/download/
echo    [22] LM Studio         https://lmstudio.ai/
echo    [23] Windsurf          https://windsurf.com/
echo    [24] Warp              https://www.warp.dev/
echo.
echo   --- ¸ð¹ÙÀÏ ¾Û °³¹ß ---
echo    [25] Android Studio    https://developer.android.com/studio
echo    [26] Platform-Tools    https://developer.android.com/tools/releases/platform-tools
echo    [27] scrcpy            https://github.com/Genymobile/scrcpy
echo.
echo   --- ºÐ¾ßº° °³¹ß È¯°æ [D] ---
echo    [28] Obsidian          https://obsidian.md/download
echo    [29] MarkText          https://github.com/marktext/marktext/releases
echo    [30] Zettlr            https://www.zettlr.com/download
echo    [31] Typora [À¯·á]     https://typora.io/
echo    [32] Docker Desktop    https://www.docker.com/products/docker-desktop/
echo    [33] PostgreSQL        https://www.postgresql.org/download/windows/
echo    [34] C++ ºôµå µµ±¸     https://visualstudio.microsoft.com/visual-cpp-build-tools/
echo.
echo   --- °³¹ß È®Àå CLI ---
echo    [20] GitHub LFS        https://git-lfs.com/
echo    [21] Stripe CLI        https://docs.stripe.com/stripe-cli
echo.
echo  ---------------------------------------------------
echo    [0] ¸ÞÀÎ ¸Þ´º·Î
echo.
set MAN_CHOICE=
set /p MAN_CHOICE="  ¹øÈ£ ÀÔ·Â: "
if "!MAN_CHOICE!"=="0" goto MAIN_MENU

set _OPENED=0
if "!MAN_CHOICE!"=="1"  start "" "https://git-scm.com/download/win"                              & set _OPENED=1
if "!MAN_CHOICE!"=="2"  start "" "https://www.python.org/downloads/"                              & set _OPENED=1
if "!MAN_CHOICE!"=="3"  start "" "https://nodejs.org/en/download"                                 & set _OPENED=1
if "!MAN_CHOICE!"=="4"  start "" "https://code.visualstudio.com/download"                         & set _OPENED=1
if "!MAN_CHOICE!"=="5"  start "" "https://aka.ms/terminal"                                        & set _OPENED=1
if "!MAN_CHOICE!"=="6"  start "" "https://cli.github.com/"                                        & set _OPENED=1
if "!MAN_CHOICE!"=="7"  start "" "https://github.com/PowerShell/PowerShell/releases/latest"       & set _OPENED=1
if "!MAN_CHOICE!"=="8"  start "" "https://pnpm.io/installation"                                   & set _OPENED=1
if "!MAN_CHOICE!"=="9"  start "" "https://ollama.com/download/windows"                            & set _OPENED=1
if "!MAN_CHOICE!"=="10" start "" "https://bun.sh/"                                                & set _OPENED=1
if "!MAN_CHOICE!"=="11" start "" "https://adoptium.net/"                                          & set _OPENED=1
if "!MAN_CHOICE!"=="12" start "" "https://docs.flutter.dev/get-started/install/windows"   & set _OPENED=1
if "!MAN_CHOICE!"=="13" start "" "https://go.dev/dl/"                                             & set _OPENED=1
if "!MAN_CHOICE!"=="14" start "" "https://rustup.rs/"                                             & set _OPENED=1
if "!MAN_CHOICE!"=="15" start "" "https://rubyinstaller.org/downloads/"                           & set _OPENED=1
if "!MAN_CHOICE!"=="16" start "" "https://windows.php.net/download/"                              & set _OPENED=1
if "!MAN_CHOICE!"=="17" start "" "https://cursor.com/ko/download"                                 & set _OPENED=1
if "!MAN_CHOICE!"=="18" start "" "https://claude.com/ko-kr/download"                              & set _OPENED=1
if "!MAN_CHOICE!"=="19" start "" "https://desktop.github.com/download/"                           & set _OPENED=1
if "!MAN_CHOICE!"=="22" start "" "https://lmstudio.ai/"   & set _OPENED=1
if "!MAN_CHOICE!"=="23" start "" "https://windsurf.com/"  & set _OPENED=1
if "!MAN_CHOICE!"=="24" start "" "https://www.warp.dev/"  & set _OPENED=1
if "!MAN_CHOICE!"=="25" start "" "https://developer.android.com/studio"  & set _OPENED=1
if "!MAN_CHOICE!"=="26" start "" "https://developer.android.com/tools/releases/platform-tools"  & set _OPENED=1
if "!MAN_CHOICE!"=="27" start "" "https://github.com/Genymobile/scrcpy"  & set _OPENED=1
if "!MAN_CHOICE!"=="28" start "" "https://obsidian.md/download"  & set _OPENED=1
if "!MAN_CHOICE!"=="29" start "" "https://github.com/marktext/marktext/releases"  & set _OPENED=1
if "!MAN_CHOICE!"=="30" start "" "https://www.zettlr.com/download"  & set _OPENED=1
if "!MAN_CHOICE!"=="31" start "" "https://typora.io/"  & set _OPENED=1
if "!MAN_CHOICE!"=="32" start "" "https://www.docker.com/products/docker-desktop/"  & set _OPENED=1
if "!MAN_CHOICE!"=="33" start "" "https://www.postgresql.org/download/windows/"  & set _OPENED=1
if "!MAN_CHOICE!"=="34" start "" "https://visualstudio.microsoft.com/visual-cpp-build-tools/"  & set _OPENED=1
if "!MAN_CHOICE!"=="20" start "" "https://git-lfs.com/"                                          & set _OPENED=1
if "!MAN_CHOICE!"=="21" start "" "https://docs.stripe.com/stripe-cli"                            & set _OPENED=1

if "!_OPENED!"=="1" echo. & echo  ºê¶ó¿ìÀú°¡ ¿­·È½À´Ï´Ù. ´Ù¿î·Îµå ÈÄ ¼³Ä¡ÇÏ¼¼¿ä. & echo. & pause
goto DO_MANUAL
:: ============================================================
:: ¼³Ä¡ »óÅÂ È®ÀÎ (O/X)
:: ============================================================
:DO_CHECK
cls
echo.
echo  [¼³Ä¡ »óÅÂ È®ÀÎ]
echo  ---------------------------------------------------
echo.

echo  [ ±âº» °³¹ß µµ±¸ ]
call :CHECK_ONE "Git" git
call :CHECK_ONE "Git LFS" git-lfs
call :CHECK_ONE "Python 3" python
call :CHECK_ONE "Node.js" node
call :CHECK_ONE "npm" npm
call :CHECK_ONE "VS Code" code
call :CHECK_ONE "Windows Terminal" wt
call :CHECK_ONE "GitHub CLI" gh
call :CHECK_ONE "PowerShell 7" pwsh
call :CHECK_ONE "pnpm" pnpm
call :CHECK_ONE "Ollama" ollama
call :CHECK_ONE "Bun" bun
call :CHECK_ONE "scoop" scoop
echo.
echo  [ ¾ð¾î / ·±Å¸ÀÓ ]
call :CHECK_ONE "Java" java
where flutter >nul 2>&1
if errorlevel 1 (
    echo    [X] Flutter
) else (
    set _FV=
    for /f "tokens=2" %%v in ('flutter --version 2^>nul ^| findstr /B "Flutter"') do if not defined _FV set _FV=%%v
    if defined _FV (echo    [O] Flutter  !_FV!) else echo    [O] Flutter
)
call :CHECK_ONE "Dart" dart
call :CHECK_ONE "Go" go
call :CHECK_ONE "Rust" rustc
call :CHECK_ONE "Cargo" cargo
call :CHECK_ONE "Ruby" ruby
call :CHECK_ONE "PHP" php
echo.
echo  [ ¸ð¹ÙÀÏ ¾Û °³¹ß ]
call :CHECK_STUDIO
call :CHECK_ONE "adb" adb
call :CHECK_ONE "scrcpy" scrcpy
echo.
echo  [ ºÐ¾ßº° °³¹ß È¯°æ / ¹®¼­ ]
call :CHECK_BUILD
call :CHECK_ONE "Docker" docker
call :CHECK_WG "PostgreSQL 17" PostgreSQL.PostgreSQL.17
call :CHECK_WG "Obsidian" Obsidian.Obsidian
call :CHECK_WG "MarkText" MarkText.MarkText
call :CHECK_WG "Zettlr" Zettlr.Zettlr
echo.
echo  [ ¹èÆ÷ / DB CLI ]
call :CHECK_ONE "Stripe CLI" stripe
call :CHECK_ONE "Vercel CLI" vercel
call :CHECK_ONE "Supabase CLI" supabase
call :CHECK_ONE "Railway CLI" railway
call :CHECK_ONE "Prisma" prisma
call :CHECK_ONE "uv" uv
echo.
echo  [ AI ¿¡µðÅÍ ]
call :CHECK_ONE "Cursor" cursor
call :CHECK_ONE "Claude Code CLI" claude
where flutter >nul 2>&1
if not errorlevel 1 (
    echo.
    set FD_RUN=
    if defined KIT_GUI (set FD_RUN=2) else set /p FD_RUN="  flutter doctor ·Î ¸ð¹ÙÀÏ °³¹ß ÁØºñ »óÅÂµµ Á¡°ËÇÒ±î¿ä? 1~2ºÐ °É¸± ¼ö ÀÖ½À´Ï´Ù. 1=¿¹ / 2=¾Æ´Ï¿À: "
    if "!FD_RUN!"=="1" set FD_RUN=y
    if /i "!FD_RUN!"=="y" call :FLUTTER_DOCTOR_SUMMARY
)

echo.
echo  ---------------------------------------------------
echo  »õ ÅÍ¹Ì³Î¿¡¼­ È®ÀÎ ½Ã ´õ Á¤È®ÇÑ °á°ú°¡ ³ª¿É´Ï´Ù.
if not defined KIT_GUI pause
goto MAIN_MENU

:: %~1 = Ç¥½Ã ÀÌ¸§, %~2 = ½ÇÇàÆÄÀÏ¸í
:CHECK_ONE
where %~2 >nul 2>&1
if errorlevel 1 (
    echo    [X] %~1
    goto :eof
)
set CHK_VER=
:: wt --version Àº ¹öÀüÀ» Ã¢À¸·Î ¶ç¿ö ´ÝÀ» ¶§±îÁö ¸ØÃß°í, scoop --version Ã¹ ÁÙÀº ¹öÀüÀÌ ¾Æ´Ï¶ó¼­ ¼³Ä¡ ¿©ºÎ¸¸ Ç¥½Ã
if /i "%~2"=="wt" goto CHECK_ONE_SHOW
if /i "%~2"=="scoop" goto CHECK_ONE_SHOW
set CHK_ARG=--version
if /i "%~2"=="go" set CHK_ARG=version
for /f "tokens=*" %%v in ('%~2 !CHK_ARG! 2^>nul') do if not defined CHK_VER set CHK_VER=%%v
if /i "%~2"=="python" if not defined CHK_VER (
    echo    [X] %~1
    goto :eof
)
:CHECK_ONE_SHOW
if defined CHK_VER (
    echo    [O] %~1  !CHK_VER!
) else (
    echo    [O] %~1
)
goto :eof

:: ============================================================
:: Á¾·á
:: ============================================================
:: ============================================================
:: scoop ¼³Ä¡ (winget ¹ÌÁö¿ø -> °ø½Ä ¼³Ä¡ ½ºÅ©¸³Æ®, »ç¿ëÀÚ µ¿ÀÇ ÇÊ¿ä)
:: ============================================================
:: ============================================================
:: Flutter ¼³Ä¡ ÇïÆÛ (winget ¿¡ Flutter ÆÐÅ°Áö°¡ ¾øÀ½ -> °ø½Ä ÀúÀå¼Ò git clone, stable)
:: À§Ä¡: %USERPROFILE%\develop\flutter  [Flutter °ø½Ä ¹®¼­ ±ÇÀå: °ø¹é/°ü¸®ÀÚ °æ·Î È¸ÇÇ]
:: ÀÌ¹Ì ÀÖÀ¸¸é °Ç³Ê¶Ü. Æú´õ°¡ ÀÌ¹Ì ÀÖÀ¸¸é Àý´ë µ¤¾î¾²°Å³ª Áö¿ìÁö ¾ÊÀ½. »ç¿ëÀÚ PATH ¿¡¸¸ Ãß°¡.
:: ============================================================
:INSTALL_FLUTTER
set /a CURRENT+=1
echo  [!CURRENT!/!TOTAL!] Flutter+Dart ¼³Ä¡ Áß...
>> "%LOG_FILE%" echo [!CURRENT!/!TOTAL!] Flutter ½ÃÀÛ: %TIME%
if not defined USERPROFILE goto FLUTTER_FAIL_NOHOME
set "FL_DIR=%USERPROFILE%\develop\flutter"
set "FL_BIN=%USERPROFILE%\develop\flutter\bin"
where flutter >nul 2>&1
if not errorlevel 1 goto FLUTTER_SKIP
if exist "!FL_BIN!\flutter.bat" goto FLUTTER_SKIP_ADDPATH
if exist "!FL_DIR!" goto FLUTTER_FAIL_EXISTS
call :FIND_GIT
if not defined FL_GIT goto FLUTTER_FAIL_NOGIT
if not exist "%USERPROFILE%\develop" mkdir "%USERPROFILE%\develop" >nul 2>&1
set GIT_TERMINAL_PROMPT=0
echo         °ø½Ä ÀúÀå¼Ò¿¡¼­ ³»·Á¹Þ´Â Áß... ¸î ºÐ °É¸± ¼ö ÀÖ½À´Ï´Ù.
"!FL_GIT!" -c core.longpaths=true clone https://github.com/flutter/flutter.git -b stable "!FL_DIR!" >nul 2>&1
set INST_ERR=!errorlevel!
if !INST_ERR! EQU 0 goto FLUTTER_CLONED
echo         [Àç½Ãµµ] Flutter+Dart ½ÇÆÐ - 5ÃÊ ÈÄ Àç½Ãµµ...
>> "%LOG_FILE%" echo   1Â÷ ½ÇÆÐ [errorlevel=!INST_ERR!], Àç½Ãµµ: %TIME%
:: À§¿¡¼­ Æú´õ°¡ ¾øÀ½À» È®ÀÎÇßÀ¸¹Ç·Î Áö±Ý ÀÖ´Â Æú´õ´Â ¹æ±Ý ½ÇÆÐÇÑ clone ÀÌ ¸¸µç °Í
if exist "!FL_DIR!" rmdir /s /q "!FL_DIR!" >nul 2>&1
ping -n 6 127.0.0.1 >nul
"!FL_GIT!" -c core.longpaths=true clone https://github.com/flutter/flutter.git -b stable "!FL_DIR!" >nul 2>&1
set INST_ERR=!errorlevel!
if !INST_ERR! NEQ 0 goto FLUTTER_FAIL_CLONE
:FLUTTER_CLONED
:: ±ä °æ·Î ÆÄÀÏÀÌ ÀÖ¾î ÀÌÈÄ flutter upgrade µµ ½ÇÆÐÇÏÁö ¾Êµµ·Ï, ÀÌ ÀúÀå¼Ò¿¡¸¸ ¼³Á¤ [Àü¿ª ¼³Á¤ ¾Æ´Ô]
"!FL_GIT!" -C "!FL_DIR!" config core.longpaths true >nul 2>&1
call :FLUTTER_PATH_ADD
echo         Dart SDK ÁØºñ Áß... Ã³À½ ÇÑ ¹ø¸¸ ¸î ºÐ °É¸± ¼ö ÀÖ½À´Ï´Ù.
call "!FL_BIN!\flutter.bat" --version >nul 2>&1
if errorlevel 1 goto FLUTTER_FAIL_FIRSTRUN
echo         [92m[¿Ï·á][0m Flutter+Dart
>> "%LOG_FILE%" echo   °á°ú: ¼º°ø [git clone stable, Ã¹ ½ÇÇà È®ÀÎ]
set /a INSTALL_COUNT+=1
>> "%REPORT_FILE%.tmp" echo   [¼º°ø] Flutter+Dart
goto :eof

:FLUTTER_SKIP_ADDPATH
call :FLUTTER_PATH_ADD
:FLUTTER_SKIP
echo         [°Ç³Ê¶Ü] Flutter+Dart [ÀÌ¹Ì ¼³Ä¡µÊ]
>> "%LOG_FILE%" echo   °á°ú: °Ç³Ê¶Ü [Flutter ÀÌ¹Ì ÀÖÀ½]
set /a SKIP_COUNT+=1
>> "%REPORT_FILE%.tmp" echo   [°Ç³Ê¶Ü] Flutter+Dart
goto :eof

:FLUTTER_FAIL_NOHOME
echo         [91m[½ÇÆÐ][0m Flutter+Dart - »ç¿ëÀÚ Æú´õ À§Ä¡¸¦ ¾Ë ¼ö ¾ø¾î ¼³Ä¡ÇÏÁö ¾Ê½À´Ï´Ù.
>> "%LOG_FILE%" echo   °á°ú: ½ÇÆÐ [USERPROFILE ¾øÀ½]
goto FLUTTER_FAIL_COUNT

:FLUTTER_FAIL_EXISTS
echo         [91m[½ÇÆÐ][0m Flutter+Dart - ¼³Ä¡ À§Ä¡¿¡ Æú´õ°¡ ÀÌ¹Ì ÀÖ¾î µ¤¾î¾²Áö ¾Ê½À´Ï´Ù.
echo                 !FL_DIR!
echo                 Á÷Á¢ È®ÀÎÇÏ½Ã°Å³ª Æú´õ ÀÌ¸§À» ¹Ù²Û µÚ ´Ù½Ã ½ÇÇàÇØ ÁÖ¼¼¿ä.
>> "%LOG_FILE%" echo   °á°ú: ½ÇÆÐ [¼³Ä¡ Æú´õ ÀÌ¹Ì Á¸Àç, °Çµå¸®Áö ¾ÊÀ½]
goto FLUTTER_FAIL_COUNT

:FLUTTER_FAIL_NOGIT
echo         [91m[½ÇÆÐ][0m Flutter+Dart - Git À» Ã£À» ¼ö ¾ø½À´Ï´Ù. Git ¼³Ä¡ ÈÄ ´Ù½Ã ½ÇÇàÇØ ÁÖ¼¼¿ä.
>> "%LOG_FILE%" echo   °á°ú: ½ÇÆÐ [Git ¾øÀ½]
goto FLUTTER_FAIL_COUNT

:FLUTTER_FAIL_CLONE
if exist "!FL_DIR!" rmdir /s /q "!FL_DIR!" >nul 2>&1
echo         [91m[½ÇÆÐ][0m Flutter+Dart ³»·Á¹Þ±â ½ÇÆÐ - ¸Þ´º [8] Á÷Á¢ ´Ù¿î·Îµå¿¡¼­ ¹ÞÀ» ¼ö ÀÖ¾î¿ä.
>> "%LOG_FILE%" echo   °á°ú: ½ÇÆÐ [git clone errorlevel=!INST_ERR!]
goto FLUTTER_FAIL_COUNT

:FLUTTER_FAIL_FIRSTRUN
echo         [91m[½ÇÆÐ][0m Flutter+Dart Ã¹ ½ÇÇà È®ÀÎ ½ÇÆÐ - »õ ÅÍ¹Ì³Î¿¡¼­ flutter --version À» ½ÇÇàÇØ º¸¼¼¿ä.
>> "%LOG_FILE%" echo   °á°ú: ½ÇÆÐ [flutter --version Ã¹ ½ÇÇà]
:FLUTTER_FAIL_COUNT
set /a FAIL_COUNT+=1
>> "%REPORT_FILE%.tmp" echo   [½ÇÆÐ] Flutter+Dart
goto :eof

:: Git ½ÇÇà ÆÄÀÏ Ã£±â: ÀÌ¹ø ½ÇÇà¿¡¼­ ¸· ¼³Ä¡µÈ Git Àº PATH ¿¡ ¾ÆÁ÷ ¾øÀ» ¼ö ÀÖ¾î ¼³Ä¡ À§Ä¡µµ È®ÀÎ
:FIND_GIT
set "FL_GIT="
where git >nul 2>&1
if not errorlevel 1 set "FL_GIT=git"
if defined FL_GIT goto :eof
if exist "%ProgramFiles%\Git\cmd\git.exe" set "FL_GIT=%ProgramFiles%\Git\cmd\git.exe"
if defined FL_GIT goto :eof
if exist "%LOCALAPPDATA%\Programs\Git\cmd\git.exe" set "FL_GIT=%LOCALAPPDATA%\Programs\Git\cmd\git.exe"
goto :eof

:: »ç¿ëÀÚ PATH ¿¡ Flutter bin Ãß°¡ [»ç¿ëÀÚ ¹üÀ§¸¸, Áßº¹ ¹æÁö, ±âÁ¸ °ª º¸Á¸, µÇµ¹¸®±â´Â [7] Á¦°Å]
:: ·¹Áö½ºÆ®¸® °ªÀ» ±×´ë·Î ÀÐ°í ¾²¹Ç·Î %USERPROFILE% °°Àº ±âÁ¸ Ç×¸ñÀÌ ±úÁöÁö ¾ÊÀ½ [setx ´Â 1024ÀÚ Àß¸² À§Çè]
:FLUTTER_PATH_ADD
powershell -NoProfile -ExecutionPolicy Bypass -Command "try { $b=$env:FL_BIN.TrimEnd('\'); $k=[Microsoft.Win32.Registry]::CurrentUser.CreateSubKey('Environment'); $p=[string]$k.GetValue('Path','',[Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames); $has=$false; foreach($e in $p.Split(';')){ if([Environment]::ExpandEnvironmentVariables($e.Trim()).TrimEnd('\') -ieq $b){ $has=$true } }; if(-not $has){ $n=($p.TrimEnd(';')+';'+$b).TrimStart(';'); $k.SetValue('Path',$n,[Microsoft.Win32.RegistryValueKind]::ExpandString); [Environment]::SetEnvironmentVariable('KIT_PATH_REFRESH','1','User'); [Environment]::SetEnvironmentVariable('KIT_PATH_REFRESH',$null,'User') }; $k.Close() } catch { exit 1 }" >nul 2>&1
if errorlevel 1 (
    echo         [¾È³»] »ç¿ëÀÚ PATH ÀÚµ¿ µî·Ï¿¡ ½ÇÆÐÇß½À´Ï´Ù. È¯°æ º¯¼ö ÆíÁý¿¡¼­ ¾Æ·¡ °æ·Î¸¦ Path ¿¡ Ãß°¡ÇØ ÁÖ¼¼¿ä.
    echo                !FL_BIN!
    >> "%LOG_FILE%" echo   PATH µî·Ï ½ÇÆÐ
) else (
    echo         [PATH] »ç¿ëÀÚ PATH ¿¡ Flutter µî·Ï È®ÀÎ - »õ ÅÍ¹Ì³Î¿¡¼­ flutter ¸í·ÉÀ» ¾µ ¼ö ÀÖ½À´Ï´Ù.
    >> "%LOG_FILE%" echo   PATH µî·Ï È®ÀÎ
)
set "PATH=!PATH!;!FL_BIN!"
goto :eof

:: Flutter Á¦°Å [Å°Æ® ¼³Ä¡ À§Ä¡¸¸. ´Ù¸¥ °÷¿¡ Á÷Á¢ ¼³Ä¡ÇÑ Flutter ´Â °Çµå¸®Áö ¾ÊÀ½]
:REMOVE_FLUTTER
if not defined USERPROFILE goto :eof
set "FL_DIR=%USERPROFILE%\develop\flutter"
set "FL_BIN=%USERPROFILE%\develop\flutter\bin"
if not exist "!FL_BIN!\flutter.bat" (
    echo  [°Ç³Ê¶Ü] Å°Æ® ¼³Ä¡ À§Ä¡¿¡ Flutter °¡ ¾ø½À´Ï´Ù. ´Ù¸¥ °÷¿¡ Á÷Á¢ ¼³Ä¡ÇÑ Flutter ´Â Áö¿ìÁö ¾Ê½À´Ï´Ù.
    goto :eof
)
if defined REM_CONFIRMED goto REMOVE_FLUTTER_GO
echo.
echo  Flutter Æú´õ¸¦ ÅëÂ°·Î »èÁ¦ÇÕ´Ï´Ù: !FL_DIR!
set FL_DEL=
set /p FL_DEL="  1=»èÁ¦ / 2=Ãë¼Ò: "
if "!FL_DEL!"=="1" set FL_DEL=y
if /i "!FL_DEL!" NEQ "y" (
    set "REM_CANCEL=1"
    goto :eof
)
:REMOVE_FLUTTER_GO
rmdir /s /q "!FL_DIR!" >nul 2>&1
if exist "!FL_DIR!" (
    echo  [³²¾Æ ÀÖÀ½] Flutter Æú´õ¸¦ ´Ù Áö¿ìÁö ¸øÇß¾î¿ä. ¿­·Á ÀÖ´Â Ã¢À» ´Ý°í ´Ù½Ã ÇØ ÁÖ¼¼¿ä.
    set "REM_FAIL=1"
    goto :eof
)
powershell -NoProfile -ExecutionPolicy Bypass -Command "try { $b=$env:FL_BIN.TrimEnd('\'); $k=[Microsoft.Win32.Registry]::CurrentUser.CreateSubKey('Environment'); $p=[string]$k.GetValue('Path','',[Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames); $keep=@(); foreach($e in $p.Split(';')){ if($e.Trim() -ne '' -and [Environment]::ExpandEnvironmentVariables($e.Trim()).TrimEnd('\') -ine $b){ $keep+=$e } }; $k.SetValue('Path',($keep -join ';'),[Microsoft.Win32.RegistryValueKind]::ExpandString); [Environment]::SetEnvironmentVariable('KIT_PATH_REFRESH','1','User'); [Environment]::SetEnvironmentVariable('KIT_PATH_REFRESH',$null,'User'); $k.Close() } catch { exit 1 }" >nul 2>&1
if errorlevel 1 (
    echo  [¾È³»] Flutter Æú´õ´Â Áö¿üÁö¸¸ PATH Á¤¸®´Â ÇÏÁö ¸øÇß½À´Ï´Ù. È¯°æ º¯¼ö ÆíÁý¿¡¼­ ¾Æ·¡ °æ·Î¸¦ Áö¿ö ÁÖ¼¼¿ä.
    echo         !FL_BIN!
    set "REM_FAIL=1"
    >> "%LOG_FILE%" echo   Flutter Á¦°Å: PATH Á¤¸® ½ÇÆÐ
) else (
    echo    Á¦°Å: Flutter [Æú´õ »èÁ¦ + »ç¿ëÀÚ PATH Á¤¸®]
    >> "%LOG_FILE%" echo   Flutter Á¦°Å ¿Ï·á
)
goto :eof

:: ============================================================
:: [M] ¸ð¹ÙÀÏ ¾Û °³¹ß È¯°æ [Flutter ±â¹Ý ¾Èµå·ÎÀÌµå]
:: ±¸¼º: Git, Flutter, Android Studio, adb, scrcpy[¼±ÅÃ]
:: È¯°æ º¯¼ö´Â Å°Æ®°¡ ¹Ù²ÙÁö ¾Ê°í ¾È³»¸¸ ÇÑ´Ù. ¶óÀÌ¼±½º µ¿ÀÇ¿Í Android Studio Ã¹ ½ÇÇàÀº »ç¶÷ÀÌ Á÷Á¢ ÇÑ´Ù.
:: ============================================================
:DO_MOBILE
cls
echo.
echo  ===================================================
echo   [M] ¸ð¹ÙÀÏ ¾Û °³¹ß È¯°æ [Flutter / ¾Èµå·ÎÀÌµå]
echo  ===================================================
echo.
echo    [1] ¸ð¹ÙÀÏ ±âº»     Git, Flutter, Android Studio, adb   [4°³]
echo    [2] ±âº» + scrcpy   À§ 4°³ + Æù È­¸é ¹Ì·¯¸µ             [5°³]
echo    [3] °ñ¶ó¼­ ¼³Ä¡
echo    [4] ¼³Ä¡ ÈÄ ÇÒ ÀÏ ¾È³»   [Android Studio Ã¹ ½ÇÇà / ¶óÀÌ¼±½º / Æù ¿¬°á]
echo    [0] ¸ÞÀÎ ¸Þ´º·Î
echo.
echo  * µð½ºÅ© ¾à 10GB, ¼³Ä¡ ¾à 30~40ºÐ [ÀÎÅÍ³Ý ¼Óµµ¿¡ µû¶ó ´Ù¸§]
echo  * iOS ¾ÛÀº Windows ¿¡¼­ ¸¸µé ¼ö ¾ø½À´Ï´Ù [Mac ÇÊ¿ä]
echo.
set MOB_CHOICE=
set MOB_GIT=
set MOB_FL=
set MOB_STUDIO=
set MOB_ADB=
set MOB_SCRCPY=
set MOB_CHOICE=
set /p MOB_CHOICE="  ¹øÈ£: "
if "!MOB_CHOICE!"=="0" goto MAIN_MENU
if "!MOB_CHOICE!"=="1" goto MOBILE_BASIC
if "!MOB_CHOICE!"=="2" goto MOBILE_PLUS
if "!MOB_CHOICE!"=="3" goto MOBILE_PICK
if "!MOB_CHOICE!"=="4" goto MOBILE_GUIDE
goto DO_MOBILE

:MOBILE_GUIDE
cls
call :POST_MOBILE
pause
goto DO_MOBILE

:MOBILE_PLUS
set MOB_SCRCPY=1
:MOBILE_BASIC
set MOB_GIT=1
set MOB_FL=1
set MOB_STUDIO=1
set MOB_ADB=1
goto MOBILE_CONFIRM

:MOBILE_PICK
echo.
echo   [1] Git   [2] Flutter+Dart   [3] Android Studio   [4] adb   [5] scrcpy
echo   ¹øÈ£¸¦ ½°Ç¥·Î ÀÔ·ÂÇÏ¼¼¿ä  [¿¹: 2,3]      [0] µÚ·Î
set MOB_SEL=
set /p MOB_SEL="  ¹øÈ£: "
if "!MOB_SEL!"=="" goto DO_MOBILE
if "!MOB_SEL!"=="0" goto DO_MOBILE
powershell -NoProfile -ExecutionPolicy Bypass -Command "try { $ok = ($env:MOB_SEL -match '^[0-9, ]+$') -and ($env:MOB_SEL -match '[1-9]'); foreach($n in ($env:MOB_SEL -split '[, ]+')){ if($n -ne '' -and $n -notmatch '^[1-5]$'){ $ok = $false } }; if($ok){ exit 0 } else { exit 1 } } catch { exit 1 }" >nul 2>&1
if errorlevel 1 (
    echo.
    echo  [¾È³»] ¹øÈ£´Â 1ºÎÅÍ 5 »çÀÌÀÇ ¼ýÀÚ¸¸, ½°Ç¥·Î ±¸ºÐÇØ¼­ ÀÔ·ÂÇÏ¼¼¿ä. ¿¹: 2,3
    pause
    goto MOBILE_PICK
)
for %%n in (%MOB_SEL:,= %) do (
    if "%%n"=="1" set MOB_GIT=1
    if "%%n"=="2" set MOB_FL=1
    if "%%n"=="3" set MOB_STUDIO=1
    if "%%n"=="4" set MOB_ADB=1
    if "%%n"=="5" set MOB_SCRCPY=1
)

:MOBILE_CONFIRM
:: Flutter ´Â git À¸·Î ¹ÞÀ¸¹Ç·Î Git ÀÌ ¾øÀ¸¸é ÇÔ²² ¼³Ä¡
if defined MOB_FL if not defined MOB_GIT (
    call :FIND_GIT
    if not defined FL_GIT (
        echo  [¾È³»] Flutter´Â GitÀÌ ÇÊ¿äÇÕ´Ï´Ù. Gitµµ ÇÔ²² ¼³Ä¡ÇÕ´Ï´Ù.
        set MOB_GIT=1
    )
)
set TOTAL=0
if defined MOB_GIT set /a TOTAL+=1
if defined MOB_FL set /a TOTAL+=1
if defined MOB_STUDIO set /a TOTAL+=1
if defined MOB_ADB set /a TOTAL+=1
if defined MOB_SCRCPY set /a TOTAL+=1
if !TOTAL! EQU 0 goto DO_MOBILE
echo.
echo  --------------------------------------------------
echo  [¸ð¹ÙÀÏ ¼³Ä¡ ¸ñ·Ï] !TOTAL!°³
if defined MOB_GIT echo    - Git
if defined MOB_FL echo    - Flutter+Dart
if defined MOB_STUDIO echo    - Android Studio
if defined MOB_ADB echo    - adb [Android ÇÃ·§Æû µµ±¸]
if defined MOB_SCRCPY echo    - scrcpy [Æù È­¸é ¹Ì·¯¸µ]
echo  --------------------------------------------------
echo  ÀÌ¹Ì ¼³Ä¡µÈ µµ±¸´Â °Ç³Ê¶Ý´Ï´Ù. ¾÷µ¥ÀÌÆ®´Â ¸ÞÀÎ ¸Þ´º [6] À» ¾²¼¼¿ä.
echo.
set CONFIRM_MOB=
set /p CONFIRM_MOB="  1=¼³Ä¡ ½ÃÀÛ / 2=µÇµ¹¾Æ°¡±â: "
if "!CONFIRM_MOB!"=="1" set CONFIRM_MOB=y
if /i "!CONFIRM_MOB!" NEQ "y" goto DO_MOBILE
set UPGRADE_MODE=skip
set LEVEL_NAME=¸ð¹ÙÀÏ
set DISK_MIN=3
if defined MOB_FL set DISK_MIN=4
if defined MOB_STUDIO set DISK_MIN=10
set CURRENT=0
set INSTALL_COUNT=0
set SKIP_COUNT=0
set FAIL_COUNT=0
del "%REPORT_FILE%.tmp" >nul 2>&1
set PRE_CHECK_RETURN=INSTALL_MOBILE
goto PRE_CHECK

:INSTALL_MOBILE
cls
echo.
echo  [¸ð¹ÙÀÏ ¾Û °³¹ß È¯°æ ¼³Ä¡] !TOTAL!°³ µµ±¸¸¦ ¼³Ä¡ÇÕ´Ï´Ù.
echo.
>> "%LOG_FILE%" echo === ¸ð¹ÙÀÏ ¼³Ä¡ ½ÃÀÛ: %TIME% ===
call :MOBILE_VIRT_CHECK
echo.
:: ÀÇÁ¸¼º ¼ø¼­: Git, Flutter [Git ÇÊ¿ä], Android Studio, adb, scrcpy
if defined MOB_GIT call :INSTALL "Git" "Git.Git"
if defined MOB_FL call :INSTALL_FLUTTER
if defined MOB_STUDIO call :INSTALL "Android Studio" "Google.AndroidStudio"
if defined MOB_ADB call :INSTALL "adb [Android ÇÃ·§Æû µµ±¸]" "Google.PlatformTools"
if defined MOB_SCRCPY call :INSTALL "scrcpy [Æù È­¸é ¹Ì·¯¸µ]" "Genymobile.scrcpy"
call :POST_MOBILE
call :MAKE_REPORTS
call :PATH_CHECK
call :DONE_MSG
goto MAIN_MENU

:: °¡»óÈ­ È®ÀÎ [¾Èµå·ÎÀÌµå ¿¡¹Ä·¹ÀÌÅÍ¿ë]. ¾È³»¸¸ ÇÏ°í ¼³Ä¡´Â ¸·Áö ¾Ê´Â´Ù. ½ÇÁ¦ Æù ¿¬°á¿¡´Â ÇÊ¿ä ¾øÀ½.
:MOBILE_VIRT_CHECK
powershell -NoProfile -ExecutionPolicy Bypass -Command "try { $c=Get-CimInstance Win32_ComputerSystem; $p=@(Get-CimInstance Win32_Processor); if($c.HypervisorPresent -or ($p | Where-Object { $_.VirtualizationFirmwareEnabled })){ exit 0 } else { exit 1 } } catch { exit 2 }" >nul 2>&1
set VIRT_RC=!errorlevel!
if !VIRT_RC! EQU 0 (
    echo  [OK] °¡»óÈ­ »ç¿ë °¡´É - ¾Èµå·ÎÀÌµå ¿¡¹Ä·¹ÀÌÅÍ¸¦ ¾µ ¼ö ÀÖ½À´Ï´Ù
    >> "%LOG_FILE%" echo OK: °¡»óÈ­ »ç¿ë °¡´É
) else if !VIRT_RC! EQU 1 (
    echo  [¾È³»] °¡»óÈ­°¡ ²¨Á® ÀÖ½À´Ï´Ù. ¿¡¹Ä·¹ÀÌÅÍ´Â ´À¸®°Å³ª ¾È µÉ ¼ö ÀÖ½À´Ï´Ù. [½ÇÁ¦ Æù ¿¬°áÀº »ó°ü¾øÀ½]
    echo         ÄÑ·Á¸é PC ½ÃÀÛ ¶§ BIOS ¼³Á¤¿¡¼­ Intel VT-x ¶Ç´Â AMD-V ¸¦ ÄÑ¼¼¿ä.
    >> "%LOG_FILE%" echo ¾È³»: °¡»óÈ­ ²¨Áü
) else (
    echo  [¾È³»] °¡»óÈ­ »óÅÂ¸¦ È®ÀÎÇÏÁö ¸øÇß½À´Ï´Ù. ¿¡¹Ä·¹ÀÌÅÍ¿¡ ¹®Á¦°¡ ÀÖÀ¸¸é BIOS ¿¡¼­ °¡»óÈ­¸¦ ÄÑ º¸¼¼¿ä.
    >> "%LOG_FILE%" echo ¾È³»: °¡»óÈ­ È®ÀÎ ½ÇÆÐ
)
goto :eof

:: ¼³Ä¡ ÈÄ ÇÒ ÀÏ ¾È³» [ÀÚµ¿È­ÇÏÁö ¾Ê´Â ´Ü°è: ¶óÀÌ¼±½º µ¿ÀÇ / Android Studio Ã¹ ½ÇÇà / Æù ¼³Á¤]
:POST_MOBILE
echo.
echo  ---------------------------------------------------
echo  [¸ð¹ÙÀÏ ¼³Ä¡ ÈÄ ÇÒ ÀÏ - ¼ø¼­´ë·Î µû¶ó ÇÏ¼¼¿ä]
echo  ---------------------------------------------------
echo   1. Android Studio ¸¦ ÇÑ ¹ø ½ÇÇàÇÕ´Ï´Ù. [½ÃÀÛ ¸Þ´º¿¡¼­ Android Studio]
echo      ¼³Á¤ ¸¶¹ý»ç°¡ ³ª¿À¸é Standard ¸¦ °í¸£°í ³¡³¯ ¶§±îÁö ±â´Ù¸®¼¼¿ä.
echo      [Android SDK ¸¦ ³»·Á¹Þ½À´Ï´Ù. ¸î GB ¶ó¼­ ¸î ºÐ °É¸³´Ï´Ù]
echo   2. »õ ÅÍ¹Ì³ÎÀ» ¿­°í ¶óÀÌ¼±½º¿¡ µ¿ÀÇÇÕ´Ï´Ù. [Á÷Á¢ y ¸¦ ´­·¯¾ß ÇÕ´Ï´Ù]
echo        flutter doctor --android-licenses
echo   3. ÁØºñ »óÅÂ¸¦ È®ÀÎÇÕ´Ï´Ù. ¸ðµÎ Ã¼Å© Ç¥½Ã¸é ³¡ÀÔ´Ï´Ù.
echo        flutter doctor
echo      SDK ¸¦ ¸ø Ã£´Â´Ù°í ³ª¿À¸é ¾Æ·¡ ¸í·ÉÀ» ÇÑ ¹ø ½ÇÇàÇÏ¼¼¿ä.
echo        flutter config --android-sdk "%LOCALAPPDATA%\Android\Sdk"
echo   4. ½ÇÁ¦ ÆùÀ¸·Î ½ÃÇèÇÏ·Á¸é:
echo      Æù ¼³Á¤ - ÈÞ´ëÀüÈ­ Á¤º¸ - ºôµå¹øÈ£¸¦ 7¹ø ´©¸£±â - °³¹ßÀÚ ¿É¼Ç - USB µð¹ö±ë ÄÑ±â
echo      USB ·Î ¿¬°áÇÑ µÚ adb devices ¸¦ ÀÔ·ÂÇØ ÆùÀÌ º¸ÀÌ´ÂÁö È®ÀÎÇÏ¼¼¿ä.
echo   5. Æù ¾øÀÌ ½ÃÇèÇÏ·Á¸é:
echo      Android Studio - More Actions - Virtual Device Manager ¿¡¼­ °¡»ó ÆùÀ» ¸¸µå¼¼¿ä.
echo.
echo   * iOS ¾ÛÀº Windows ¿¡¼­ ¸¸µé ¼ö ¾ø½À´Ï´Ù [Mac ÇÊ¿ä].
echo   * È¯°æ º¯¼ö´Â Å°Æ®°¡ ¹Ù²ÙÁö ¾Ê½À´Ï´Ù. À§ flutter config ¸í·ÉÀ¸·Î ÃæºÐÇÕ´Ï´Ù.
echo   * adb °¡ µÎ ¹ú[Å°Æ® ¼³Ä¡ + Android Studio ³»Àå]ÀÌ¶ó ¹öÀü ºÒÀÏÄ¡ ¸Þ½ÃÁö°¡ ³ª¿À¸é
echo     adb kill-server ¸¦ ÀÔ·ÂÇÑ µÚ ´Ù½Ã ½ÃµµÇÏ¼¼¿ä.
echo.
goto :eof

:: Android Studio ¼³Ä¡ ¿©ºÎ [PATH ¿¡ ¾ø´Â ÇÁ·Î±×·¥ÀÌ¶ó ¼³Ä¡ À§Ä¡ ¶Ç´Â winget ¸ñ·ÏÀ¸·Î È®ÀÎ]
:CHECK_STUDIO
if exist "%ProgramFiles%\Android\Android Studio\bin\studio64.exe" goto CHECK_STUDIO_OK
if exist "%LOCALAPPDATA%\Programs\Android Studio\bin\studio64.exe" goto CHECK_STUDIO_OK
winget list --id Google.AndroidStudio --source winget --accept-source-agreements >nul 2>&1
if "!errorlevel!"=="0" goto CHECK_STUDIO_OK
echo    [X] Android Studio
goto :eof
:CHECK_STUDIO_OK
echo    [O] Android Studio
goto :eof

:: flutter doctor ¿ä¾à [½Ã°£ÀÌ °É¸®¹Ç·Î »ç¿ëÀÚ°¡ y ¸¦ ´­·¶À» ¶§¸¸]. Á¾·áÄÚµå 0=Á¤»ó 1=°æ°í 2=¿À·ù 3=È®ÀÎ ¸øÇÔ
:FLUTTER_DOCTOR_SUMMARY
set "FD_OUT=%TEMP%\kit_flutter_doctor.txt"
echo         flutter doctor ½ÇÇà Áß... Ã³À½¿¡´Â 1~2ºÐ °É¸± ¼ö ÀÖ½À´Ï´Ù.
call flutter doctor > "!FD_OUT!" 2>&1
powershell -NoProfile -ExecutionPolicy Bypass -Command "try { $t=Get-Content -LiteralPath $env:FD_OUT -Encoding UTF8 -ErrorAction Stop; if(-not $t){ exit 3 }; $c=0; foreach($l in $t){ if($l -match '^\[\x21\]'){ if($c -lt 1){ $c=1 }; Write-Host ('    '+$l) } elseif($l -match '^\[[^\]]\]' -and $l -notmatch '^\[(\u221a|\u2713)\]'){ $c=2; Write-Host ('    '+$l) } }; exit $c } catch { exit 3 }"
set FD_RC=!errorlevel!
del "!FD_OUT!" >nul 2>&1
if !FD_RC! EQU 0 (
    echo  [OK] flutter doctor: ¸ðµç Ç×¸ñ Á¤»ó - ¾Û °³¹ß ÁØºñ ¿Ï·á
) else if !FD_RC! EQU 1 (
    echo  [¾È³»] flutter doctor: °æ°í Ç×¸ñÀÌ ÀÖ½À´Ï´Ù. ¸ÞÀÎ ¸Þ´º [M] ÀÇ [4] ¼³Ä¡ ÈÄ ÇÒ ÀÏ ¾È³»¸¦ µû¶ó ÇÏ¼¼¿ä.
) else if !FD_RC! EQU 2 (
    echo  [¾È³»] flutter doctor: ¿À·ù Ç×¸ñÀÌ ÀÖ½À´Ï´Ù. ¸ÞÀÎ ¸Þ´º [M] ÀÇ [4] ¼³Ä¡ ÈÄ ÇÒ ÀÏ ¾È³»¸¦ µû¶ó ÇÏ¼¼¿ä.
) else (
    echo  [¾È³»] flutter doctor °á°ú¸¦ ÀÐÁö ¸øÇß½À´Ï´Ù. »õ ÅÍ¹Ì³Î¿¡¼­ flutter doctor ¸¦ Á÷Á¢ ½ÇÇàÇØ º¸¼¼¿ä.
)
goto :eof

:: ============================================================
:: [D] ºÐ¾ßº° °³¹ß È¯°æ Çãºê [v1.8.0]
:: À¥ / µ¥½ºÅ©Åé ¾Û / ¸ð¹ÙÀÏ[M ¿¬°á] / µ¥ÀÌÅÍ-AI-¼­¹ö / ¸¶Å©´Ù¿î ºä¾î
:: ¼±ÅÃ È­¸éÀº :PICK [À§/¾Æ·¡ È­»ìÇ¥ + Enter, ¶Ç´Â ¹øÈ£] ¸¦ »ç¿ëÇÕ´Ï´Ù.
:: ============================================================
:DO_DEV
cls
echo.
echo  ===================================================
echo   [D] ºÐ¾ßº° °³¹ß È¯°æ
echo  ===================================================
set "PICK_TITLE=¹«¾ùÀ» ¸¸µé°í ½ÍÀ¸¼¼¿ä?"
set "PICK_HINT=À§/¾Æ·¡ È­»ìÇ¥·Î ¿òÁ÷ÀÌ°í Enter ·Î ¼±ÅÃ  [¹øÈ£µµ °¡´É / 0 ¶Ç´Â Esc = µÚ·Î]"
set PICK_COUNT=5
set "PICK_1=À¥ °³¹ß              À¥ »çÀÌÆ® / À¥ ¼­ºñ½º"
set "PICK_2=µ¥½ºÅ©Åé ¾Û °³¹ß     PC ÇÁ·Î±×·¥ [Rust / Tauri]"
set "PICK_3=¸ð¹ÙÀÏ ¾Û °³¹ß       Æù ¾Û [Flutter / ¾Èµå·ÎÀÌµå]"
set "PICK_4=µ¥ÀÌÅÍ / AI / ¼­¹ö   ÆÄÀÌ½ã, AI, Docker, DB"
set "PICK_5=¸¶Å©´Ù¿î ºä¾î        .md ¹®¼­¸¦ º¸±â ÁÁ°Ô ¿­±â"
call :PICK
if "!PICK_RESULT!"=="1" goto DEV_WEB
if "!PICK_RESULT!"=="2" goto DEV_DESK
if "!PICK_RESULT!"=="3" goto DO_MOBILE
if "!PICK_RESULT!"=="4" goto DEV_DATA
if "!PICK_RESULT!"=="5" goto DO_MDVIEW
goto MAIN_MENU

:DEV_WEB
set "DEV_NAME=À¥ °³¹ß"
set "DEV_KEY=WEB"
set "DEV_BASIC_TXT=Git, Node.js, VS Code, pnpm"
set "DEV_BASIC_INFO=4°³ / ¾à 5ºÐ / µð½ºÅ© ¾à 2GB [¿¹»ó]"
set "DEV_ALL_TXT=±âº» + GitHub CLI, Bun, Vercel CLI, Supabase CLI"
set "DEV_ALL_INFO=8°³ / ¾à 10ºÐ / µð½ºÅ© ¾à 3GB [¿¹»ó]"
goto DEV_CHOOSE

:DEV_DESK
set "DEV_NAME=µ¥½ºÅ©Åé ¾Û °³¹ß"
set "DEV_KEY=DESK"
set "DEV_BASIC_TXT=Git, Node.js, VS Code, Rust, C++ ºôµå µµ±¸"
set "DEV_BASIC_INFO=5°³ / ¾à 30ºÐ / µð½ºÅ© ¾à 10GB [¿¹»ó] / C++ ºôµå µµ±¸°¡ Å©°í °ü¸®ÀÚ ±ÇÇÑÀÌ ÇÊ¿äÇÕ´Ï´Ù"
set "DEV_ALL_TXT=±âº» + GitHub CLI, pnpm"
set "DEV_ALL_INFO=7°³ / ¾à 35ºÐ / µð½ºÅ© ¾à 11GB [¿¹»ó]"
goto DEV_CHOOSE

:DEV_DATA
set "DEV_NAME=µ¥ÀÌÅÍ / AI / ¼­¹ö"
set "DEV_KEY=DATA"
set "DEV_BASIC_TXT=Python 3, uv, VS Code, Ollama"
set "DEV_BASIC_INFO=4°³ / ¾à 10ºÐ / µð½ºÅ© ¾à 2GB [¿¹»ó]"
set "DEV_ALL_TXT=±âº» + Docker Desktop, PostgreSQL"
set "DEV_ALL_INFO=6°³ / ¾à 30ºÐ / µð½ºÅ© ¾à 8GB [¿¹»ó] / °ü¸®ÀÚ ±ÇÇÑ ÇÊ¿ä, PC Àç½ÃÀÛÀÌ ÇÊ¿äÇÒ ¼ö ÀÖ½À´Ï´Ù"
goto DEV_CHOOSE

:DEV_CHOOSE
cls
echo.
echo  ===================================================
echo   [D] !DEV_NAME!
echo  ===================================================
echo.
echo    [±âº»] !DEV_BASIC_TXT!
echo           !DEV_BASIC_INFO!
echo.
echo    [ÀüºÎ] !DEV_ALL_TXT!
echo           !DEV_ALL_INFO!
echo.
echo  * ÀÌ¹Ì ¼³Ä¡µÈ µµ±¸´Â °Ç³Ê¶Ý´Ï´Ù.
set "PICK_TITLE=¼³Ä¡ ¹üÀ§¸¦ °í¸£¼¼¿ä"
set "PICK_HINT=À§/¾Æ·¡ È­»ìÇ¥·Î ¿òÁ÷ÀÌ°í Enter ·Î ¼±ÅÃ  [¹øÈ£µµ °¡´É / 0 ¶Ç´Â Esc = µÚ·Î]"
set PICK_COUNT=2
set "PICK_1=±âº»   ²À ÇÊ¿äÇÑ °Í¸¸"
set "PICK_2=ÀüºÎ   ±âº» + Ãß°¡ µµ±¸"
call :PICK
if "!PICK_RESULT!"=="0" goto DO_DEV
set DEV_MODE=!PICK_RESULT!
for %%v in (GIT NODE VSCODE PNPM GH BUN VERCEL SUPA RUST BUILD PY UV OLLAMA DOCKER PG) do set "DEV_%%v="
if "!DEV_KEY!"=="WEB" (
    set DEV_GIT=1
    set DEV_NODE=1
    set DEV_VSCODE=1
    set DEV_PNPM=1
    if "!DEV_MODE!"=="2" (
        set DEV_GH=1
        set DEV_BUN=1
        set DEV_VERCEL=1
        set DEV_SUPA=1
    )
)
if "!DEV_KEY!"=="DESK" (
    set DEV_GIT=1
    set DEV_NODE=1
    set DEV_VSCODE=1
    set DEV_RUST=1
    set DEV_BUILD=1
    if "!DEV_MODE!"=="2" (
        set DEV_GH=1
        set DEV_PNPM=1
    )
)
if "!DEV_KEY!"=="DATA" (
    set DEV_PY=1
    set DEV_UV=1
    set DEV_VSCODE=1
    set DEV_OLLAMA=1
    if "!DEV_MODE!"=="2" (
        set DEV_DOCKER=1
        set DEV_PG=1
    )
)

:: °ü¸®ÀÚ ±ÇÇÑÀÌ ÇÊ¿äÇÑ µµ±¸: C++ ºôµå µµ±¸ / Docker Desktop / PostgreSQL
set DEV_NEEDADMIN=
if defined DEV_BUILD set DEV_NEEDADMIN=1
if defined DEV_DOCKER set DEV_NEEDADMIN=1
if defined DEV_PG set DEV_NEEDADMIN=1
if defined DEV_NEEDADMIN if not defined IS_ELEV (
    echo.
    echo  [ÁÖÀÇ] °ü¸®ÀÚ ±ÇÇÑÀ¸·Î ½ÇÇàÇÏÁö ¾Ê¾Æ¼­, ¼³Ä¡ Áß 'È®ÀÎ' Ã¢ÀÌ ¶ß´Â ¾Æ·¡ µµ±¸´Â °Ç³Ê¶Ý´Ï´Ù.
    if defined DEV_BUILD echo         - C++ ºôµå µµ±¸
    if defined DEV_DOCKER echo         - Docker Desktop
    if defined DEV_PG echo         - PostgreSQL
    echo         ÀÌ ÆÄÀÏÀ» ¸¶¿ì½º ¿ìÅ¬¸¯ ÈÄ "°ü¸®ÀÚ ±ÇÇÑÀ¸·Î ½ÇÇà"À¸·Î ´Ù½Ã ¿­¸é ¼³Ä¡ÇÒ ¼ö ÀÖ½À´Ï´Ù.
    set ADMIN_SKIPPED=1
    set DEV_BUILD=
    set DEV_DOCKER=
    set DEV_PG=
    echo.
    pause
)

if defined DEV_DOCKER (
    echo.
    echo  ---------------------------------------------------
    echo  [Docker Desktop ¼³Ä¡ Àü¿¡ ²À ÀÐ¾î ÁÖ¼¼¿ä]
    echo  ---------------------------------------------------
    echo   1. ¼³Ä¡ ÈÄ PC ¸¦ ´Ù½Ã ½ÃÀÛÇØ¾ß ÇÒ ¼ö ÀÖ½À´Ï´Ù.
    echo   2. Ã³À½ ½ÇÇàÇÏ¸é WSL2 [À©µµ¿ì ¾ÈÀÇ ¸®´ª½º ±â´É] ¸¦ ÄÑ¶ó´Â ¾È³»°¡ ³ª¿Ã ¼ö ÀÖ½À´Ï´Ù.
    echo      °¡»óÈ­°¡ ²¨Á® ÀÖÀ¸¸é PC ½ÃÀÛ ¶§ BIOS ¿¡¼­ °¡»óÈ­¸¦ ÄÑ¾ß ÇÕ´Ï´Ù.
    echo   3. °³ÀÎ / ÇÐ½À¿ëÀº ¹«·áÀÔ´Ï´Ù. Å« È¸»ç¿¡¼­ ¾÷¹«¿ëÀ¸·Î ¾²¸é À¯·áÀÏ ¼ö ÀÖ½À´Ï´Ù.
    echo      ¾à°ü: https://www.docker.com/legal/docker-subscription-service-agreement
    echo   4. µð½ºÅ© ¾à 5GB ÀÌ»ó, ¸Þ¸ð¸® 8GB ÀÌ»óÀ» ±ÇÀåÇÕ´Ï´Ù.
    echo.
    set DOCKER_OK=
    set /p DOCKER_OK="  1=ÀÌÇØÇß°í Docker ¼³Ä¡ / 2=Docker ´Â »©°í ÁøÇà: "
    if not "!DOCKER_OK!"=="1" set DEV_DOCKER=
)

if defined DEV_PG (
    echo.
    echo  ---------------------------------------------------
    echo  [PostgreSQL ¼³Ä¡ Àü¿¡ ²À ÀÐ¾î ÁÖ¼¼¿ä]
    echo  ---------------------------------------------------
    echo   ÁÖÀÇÁ¡
    echo   1. °ü¸®ÀÚ °èÁ¤ ÀÌ¸§Àº postgres ÀÔ´Ï´Ù. Áö±Ý Á¤ÇÏ´Â ºñ¹Ð¹øÈ£´Â ÀÒ¾î¹ö¸®¸é Ã£À» ¼ö ¾øÀ¸´Ï ²À ¸Þ¸ðÇÏ¼¼¿ä.
    echo   2. ºñ¹Ð¹øÈ£´Â ¿µ¹® ´ë¼Ò¹®ÀÚ¿Í ¼ýÀÚ¸¸, 8ÀÚ ÀÌ»óÀ¸·Î Á¤ÇÏ¼¼¿ä. Æ¯¼ö¹®ÀÚ´Â ¼³Ä¡ ¿À·ùÀÇ ¿øÀÎÀÌ µË´Ï´Ù.
    echo   3. ºñ¹Ð¹øÈ£´Â ÀÌ Å°Æ®ÀÇ ·Î±×¿Í ¸®Æ÷Æ®¿¡ ÀúÀåÇÏÁö ¾Ê½À´Ï´Ù.
    echo      ´Ù¸¸ ¼³Ä¡ µµ±¸ winget ÀÌ ÀÚÃ¼ ±â·Ï¿¡ ³²±æ ¼ö ÀÖÀ¸´Ï ´Ù¸¥ °÷¿¡¼­ ¾²´Â ºñ¹Ð¹øÈ£´Â ¾²Áö ¸¶¼¼¿ä.
    echo   4. PC ¸¦ ÄÓ ¶§¸¶´Ù DB ¼­¹ö°¡ ÇÔ²² ÄÑÁý´Ï´Ù [Æ÷Æ® 5432]. ¾È ¾µ ¶§´Â ¼­ºñ½º¸¦ ÁßÁöÇÏ¼¼¿ä.
    echo   5. ³» PC ¾È¿¡¼­ ¿¬½À¿ëÀ¸·Î¸¸ ¾²¼¼¿ä. ÀÎÅÍ³Ý¿¡ °ø°³ÇÏ¸é ¾È µË´Ï´Ù.
    echo.
    set PG_OK=
    set /p PG_OK="  1=ÀÌÇØÇß°í PostgreSQL ¼³Ä¡ / 2=PostgreSQL Àº »©°í ÁøÇà: "
    if not "!PG_OK!"=="1" set DEV_PG=
)

set TOTAL=0
for %%v in (GIT NODE VSCODE PNPM GH BUN RUST BUILD PY UV OLLAMA DOCKER PG) do if defined DEV_%%v set /a TOTAL+=1
set LIST_N=!TOTAL!
if defined DEV_VERCEL set /a LIST_N+=1
if defined DEV_SUPA set /a LIST_N+=1
if !TOTAL! EQU 0 (
    echo.
    echo  [¾È³»] ¼³Ä¡ÇÒ µµ±¸°¡ ¾ø¾î¼­ Ã³À½ È­¸éÀ¸·Î µ¹¾Æ°©´Ï´Ù.
    pause
    goto DO_DEV
)
echo.
echo  --------------------------------------------------
echo  [!DEV_NAME! ¼³Ä¡ ¸ñ·Ï] !LIST_N!°³
if defined DEV_GIT echo    - Git
if defined DEV_NODE echo    - Node.js LTS
if defined DEV_PY echo    - Python 3
if defined DEV_UV echo    - uv
if defined DEV_VSCODE echo    - VS Code
if defined DEV_PNPM echo    - pnpm
if defined DEV_GH echo    - GitHub CLI
if defined DEV_BUN echo    - Bun
if defined DEV_OLLAMA echo    - Ollama
if defined DEV_BUILD echo    - C++ ºôµå µµ±¸
if defined DEV_RUST echo    - Rust
if defined DEV_DOCKER echo    - Docker Desktop
if defined DEV_PG echo    - PostgreSQL [ºñ¹Ð¹øÈ£¸¦ Á÷Á¢ ÀÔ·ÂÇÕ´Ï´Ù]
if defined DEV_VERCEL echo    - Vercel CLI [npm]
if defined DEV_SUPA echo    - Supabase CLI [npm]
echo  --------------------------------------------------
echo  ÀÌ¹Ì ¼³Ä¡µÈ µµ±¸´Â °Ç³Ê¶Ý´Ï´Ù. ¾÷µ¥ÀÌÆ®´Â ¸ÞÀÎ ¸Þ´º [6] À» ¾²¼¼¿ä.
echo.
set CONFIRM_DEV=
set /p CONFIRM_DEV="  1=¼³Ä¡ ½ÃÀÛ / 2=µÇµ¹¾Æ°¡±â: "
if "!CONFIRM_DEV!"=="1" set CONFIRM_DEV=y
if /i "!CONFIRM_DEV!" NEQ "y" goto DO_DEV
set UPGRADE_MODE=skip
set "LEVEL_NAME=!DEV_NAME!"
set DISK_MIN=3
if defined DEV_DOCKER set DISK_MIN=8
if defined DEV_BUILD set DISK_MIN=12
set CURRENT=0
set INSTALL_COUNT=0
set SKIP_COUNT=0
set FAIL_COUNT=0
del "%REPORT_FILE%.tmp" >nul 2>&1
set PRE_CHECK_RETURN=INSTALL_DEV
goto PRE_CHECK

:INSTALL_DEV
cls
echo.
echo  [!DEV_NAME! ¼³Ä¡] !LIST_N!°³ µµ±¸¸¦ ¼³Ä¡ÇÕ´Ï´Ù.
echo.
>> "%LOG_FILE%" echo === ºÐ¾ßº° ¼³Ä¡ ½ÃÀÛ [!DEV_NAME!]: %TIME% ===
:: ÀÇÁ¸¼º ¼ø¼­: Git, Node.js, Python °è¿­, ÆíÁý±â, ºôµå µµ±¸, Rust, Docker, DB, npm µµ±¸
if defined DEV_GIT call :INSTALL_V "Git" "Git.Git" ""
if defined DEV_NODE call :INSTALL_V "Node.js LTS" "OpenJS.NodeJS.LTS" ""
if defined DEV_PY call :INSTALL_V "Python 3" "Python.Python.3.13" ""
if defined DEV_UV call :INSTALL_V "uv" "astral-sh.uv" ""
if defined DEV_VSCODE call :INSTALL_V "VS Code" "Microsoft.VisualStudioCode" ""
if defined DEV_PNPM call :INSTALL_V "pnpm" "pnpm.pnpm" ""
if defined DEV_GH call :INSTALL_V "GitHub CLI" "GitHub.cli" ""
if defined DEV_BUN call :INSTALL_V "Bun" "Oven-sh.Bun" ""
if defined DEV_OLLAMA call :INSTALL_V "Ollama" "Ollama.Ollama" ""
if defined DEV_BUILD call :INSTALL_BUILDTOOLS
if defined DEV_RUST call :INSTALL_V "Rust" "Rustlang.Rustup" "FILE:%USERPROFILE%\.cargo\bin\rustc.exe"
if defined DEV_DOCKER call :INSTALL_V "Docker Desktop" "Docker.DockerDesktop" "FILE:%ProgramFiles%\Docker\Docker\Docker Desktop.exe"
if defined DEV_PG call :INSTALL_PG
if defined DEV_VERCEL call :DEV_NPM "Vercel CLI" "vercel"
if defined DEV_SUPA call :DEV_NPM "Supabase CLI" "supabase"
call :POST_DEV
call :MAKE_REPORTS
call :PATH_CHECK
call :DONE_MSG
goto MAIN_MENU

:: Node.js ¸¦ ¹æ±Ý ¼³Ä¡ÇÏ¸é ÀÌ Ã¢ÀÇ PATH ¿¡´Â ¾ÆÁ÷ npm ÀÌ ¾ø´Ù -> ±âº» ¼³Ä¡ À§Ä¡¸¦ ÀÌ Ã¢¿¡¸¸ ÀÓ½Ã·Î Ãß°¡
:DEV_NPM
if exist "%ProgramFiles%\nodejs\npm.cmd" set "PATH=%ProgramFiles%\nodejs;%PATH%"
where npm >nul 2>&1
if errorlevel 1 (
    echo         [°Ç³Ê¶Ü] %~1 : npm À» Ã£Áö ¸øÇß½À´Ï´Ù. »õ ÅÍ¹Ì³Î¿¡¼­ ¸ÞÀÎ ¸Þ´º [5] ·Î ¼³Ä¡ÇÏ¼¼¿ä.
    >> "%LOG_FILE%" echo   %~1 npm ¾øÀ½, °Ç³Ê¶Ü
    >> "%REPORT_FILE%.tmp" echo   [°Ç³Ê¶Ü] %~1 [npm ¾øÀ½]
    set /a SKIP_COUNT+=1
    goto :eof
)
call :NPM_INSTALL %1 %2
goto :eof

:: Áö±Ý °ü¸®ÀÚ ±ÇÇÑÀ¸·Î ½ÇÇà ÁßÀÎÁö [³ôÀº ±ÇÇÑ Ã¢ÀÏ ¶§¸¸ IS_ELEV=1]. °ü¸®ÀÚ ±×·ì ¼Ò¼Ó¸¸À¸·Î´Â ¼³Ä¡ Áß 'È®ÀÎ' Ã¢ÀÌ ¶ß¹Ç·Î ÀÌ ¹æ¹ýÀ¸·Î ÆÇ´Ü
:IS_ELEVATED
set "IS_ELEV="
"%SystemRoot%\System32\whoami.exe" /groups 2>nul | "%SystemRoot%\System32\find.exe" "S-1-16-12288" >nul 2>&1
if not errorlevel 1 set "IS_ELEV=1"
goto :eof

:: ¼³Ä¡ Áß 'È®ÀÎ' [°ü¸®ÀÚ ±ÇÇÑ] Ã¢ÀÌ ¶ß´Â µµ±¸ÀÎÁö. ¸ÂÀ¸¸é ADMIN_TOOL=1. %~1 = winget ID
:: ±Ù°Å: °ø½Ä ¼³Ä¡ Á¤º¸¿¡ 'ÄÄÇ»ÅÍ ÀüÃ¼ ¼³Ä¡¸¸ Áö¿ø' ¶Ç´Â '½º½º·Î ±ÇÇÑÀ» ¿Ã¸²' À¸·Î ÀûÈù µµ±¸ [2026-12 È®ÀÎ]. ½ÇÁ¦ Ã¢Àº »õ PC ¿¡¼­ µû·Î È®ÀÎ
:IS_ADMIN_TOOL
set "ADMIN_TOOL="
for %%i in (OpenJS.NodeJS.LTS EclipseAdoptium.Temurin.21.JDK EclipseAdoptium.Temurin.17.JDK EclipseAdoptium.Temurin.11.JDK EclipseAdoptium.Temurin.8.JDK GoLang.Go Google.AndroidStudio Docker.DockerDesktop Microsoft.VisualStudio.2022.BuildTools PostgreSQL.PostgreSQL.17) do if /i "%%i"=="%~1" set "ADMIN_TOOL=1"
goto :eof

:: C++ ºôµå µµ±¸[VC µµ±¸] ¼³Ä¡ ¿©ºÎ. ÀÖÀ¸¸é HAS_VC=1
:HAS_VCTOOLS
set HAS_VC=
if exist "!VSWHERE!" (
    "!VSWHERE!" -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath 2>nul | findstr /r "." >nul 2>&1
    if not errorlevel 1 set HAS_VC=1
)
goto :eof

:: Visual Studio Build Tools ´Â winget ±âº» ¼³Ä¡¸¸À¸·Î´Â C++ µµ±¸°¡ ºüÁö¹Ç·Î ¿öÅ©·Îµå¸¦ Á÷Á¢ ÁöÁ¤ÇÑ´Ù
:INSTALL_BUILDTOOLS
set /a CURRENT+=1
echo  [!CURRENT!/!TOTAL!] C++ ºôµå µµ±¸ ¼³Ä¡ Áß... [¿ë·®ÀÌ Ä¿¼­ 10~20ºÐ °É¸± ¼ö ÀÖ½À´Ï´Ù]
>> "%LOG_FILE%" echo [!CURRENT!/!TOTAL!] VS BuildTools ½ÃÀÛ: %TIME%
call :HAS_VCTOOLS
if defined HAS_VC (
    echo         [°Ç³Ê¶Ü] C++ ºôµå µµ±¸ [ÀÌ¹Ì ¼³Ä¡µÊ]
    >> "%LOG_FILE%" echo   °á°ú: °Ç³Ê¶Ü [ÀÌ¹Ì ¼³Ä¡µÊ]
    set /a SKIP_COUNT+=1
    >> "%REPORT_FILE%.tmp" echo   [°Ç³Ê¶Ü] C++ ºôµå µµ±¸
    goto :eof
)
echo         [¾È³»] ¼³Ä¡ ÁøÇà Ã¢ÀÌ µû·Î ¿­¸³´Ï´Ù. ´©¸¦ °ÍÀº ¾ø°í, ³¡³¯ ¶§±îÁö ±â´Ù¸®¸é µË´Ï´Ù.
winget install --id Microsoft.VisualStudio.2022.BuildTools --source winget --accept-source-agreements --accept-package-agreements --override "--passive --wait --norestart --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended" >nul 2>&1
set BT_RC=!errorlevel!
call :HAS_VCTOOLS
if defined HAS_VC (
    if !BT_RC! EQU 0 (
        echo         [¿Ï·á] C++ ºôµå µµ±¸
    ) else (
        echo         [¿Ï·á] C++ ºôµå µµ±¸ [PC ¸¦ ´Ù½Ã ½ÃÀÛÇØ¾ß ÇÒ ¼ö ÀÖ½À´Ï´Ù]
    )
    >> "%LOG_FILE%" echo   °á°ú: ¼º°ø [rc=!BT_RC!]
    set /a INSTALL_COUNT+=1
    >> "%REPORT_FILE%.tmp" echo   [¼º°ø] C++ ºôµå µµ±¸
    goto :eof
)
echo         [½ÇÆÐ] C++ ºôµå µµ±¸ ¼³Ä¡¸¦ È®ÀÎÇÏÁö ¸øÇß½À´Ï´Ù.
echo                Visual Studio Installer ¸¦ ¿­¾î [C++ ¸¦ »ç¿ëÇÑ µ¥½ºÅ©Åé °³¹ß] ¿¡ Ã¼Å©ÇÏ°í ¼³Ä¡ÇØ º¸¼¼¿ä.
>> "%LOG_FILE%" echo   °á°ú: ½ÇÆÐ [rc=!BT_RC!]
set /a FAIL_COUNT+=1
>> "%REPORT_FILE%.tmp" echo   [½ÇÆÐ] C++ ºôµå µµ±¸
goto :eof

:: PostgreSQL: ºñ¹Ð¹øÈ£¸¦ PowerShell ¿¡¼­ ¼û°Ü¼­ ¹Þ¾Æ ¼³Ä¡ µµ±¸¿¡ Á÷Á¢ Àü´ÞÇÑ´Ù. ÀÌ ÆÄÀÏ¿¡´Â ºñ¹Ð¹øÈ£°¡ µé¾î¿ÀÁö ¾Ê´Â´Ù.
:INSTALL_PG
set /a CURRENT+=1
echo  [!CURRENT!/!TOTAL!] PostgreSQL ¼³Ä¡ Áß...
>> "%LOG_FILE%" echo [!CURRENT!/!TOTAL!] PostgreSQL ½ÃÀÛ: %TIME%
winget list --id PostgreSQL.PostgreSQL.17 --source winget --accept-source-agreements >nul 2>&1
if "!errorlevel!"=="0" (
    echo         [°Ç³Ê¶Ü] PostgreSQL [ÀÌ¹Ì ¼³Ä¡µÊ]
    >> "%LOG_FILE%" echo   °á°ú: °Ç³Ê¶Ü [ÀÌ¹Ì ¼³Ä¡µÊ]
    set /a SKIP_COUNT+=1
    >> "%REPORT_FILE%.tmp" echo   [°Ç³Ê¶Ü] PostgreSQL
    goto :eof
)
echo         PostgreSQL °ü¸®ÀÚ [postgres] ÀÇ ºñ¹Ð¹øÈ£¸¦ Á¤ÇÕ´Ï´Ù.
echo         ¿µ¹® ´ë¼Ò¹®ÀÚ¿Í ¼ýÀÚ¸¸, 8ÀÚ ÀÌ»ó. ÀÔ·ÂÇØµµ È­¸é¿¡ ±ÛÀÚ°¡ º¸ÀÌÁö ¾Ê´Â °ÍÀÌ Á¤»óÀÔ´Ï´Ù.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$s = (Get-Content -LiteralPath $env:KIT_SELF | Where-Object { $_ -like '::PG:*' } | ForEach-Object { $_.Substring(5) }) -join [Environment]::NewLine; Invoke-Expression $s"
set PG_RC=!errorlevel!
if !PG_RC! EQU 0 (
    echo         [¿Ï·á] PostgreSQL
    >> "%LOG_FILE%" echo   °á°ú: ¼º°ø
    set /a INSTALL_COUNT+=1
    >> "%REPORT_FILE%.tmp" echo   [¼º°ø] PostgreSQL
    call :VERIFY "PostgreSQL" "PostgreSQL.PostgreSQL.17" "SVC:postgresql-x64-17"
    goto :eof
)
if !PG_RC! EQU 98 (
    echo         [°Ç³Ê¶Ü] PostgreSQL : ºñ¹Ð¹øÈ£°¡ ÀÔ·ÂµÇÁö ¾Ê¾Æ ¼³Ä¡ÇÏÁö ¾Ê¾Ò½À´Ï´Ù. ´Ù½Ã ÇÏ·Á¸é ÀÌ ¸Þ´º¸¦ ´Ù½Ã ½ÇÇàÇÏ¼¼¿ä.
    >> "%LOG_FILE%" echo   °á°ú: °Ç³Ê¶Ü [ºñ¹Ð¹øÈ£ ¹ÌÀÔ·Â]
    set /a SKIP_COUNT+=1
    >> "%REPORT_FILE%.tmp" echo   [°Ç³Ê¶Ü] PostgreSQL [ºñ¹Ð¹øÈ£ ¹ÌÀÔ·Â]
    goto :eof
)
echo         [½ÇÆÐ] PostgreSQL ¼³Ä¡ ½ÇÆÐ [ÄÚµå !PG_RC!]. ¼³Ä¡ ÈÄ ¾È³»ÀÇ ¹®Á¦ ÇØ°áÀ» È®ÀÎÇÏ¼¼¿ä.
>> "%LOG_FILE%" echo   °á°ú: ½ÇÆÐ [rc=!PG_RC!]
set /a FAIL_COUNT+=1
>> "%REPORT_FILE%.tmp" echo   [½ÇÆÐ] PostgreSQL
goto :eof

:: ºÐ¾ßº° ¼³Ä¡ ÈÄ ¾È³»
:POST_DEV
if defined DEV_RUST call :RUST_NOTE
if defined DEV_BUILD (
    echo.
    echo  ---------------------------------------------------
    echo  [µ¥½ºÅ©Åé ¾Û °³¹ß ¼³Ä¡ ÈÄ ¾È³»]
    echo  ---------------------------------------------------
    echo   1. »õ ÅÍ¹Ì³ÎÀ» ¿­°í rustc --version °ú cargo --version À¸·Î È®ÀÎÇÏ¼¼¿ä.
    echo   2. C++ ºôµå µµ±¸¸¦ ¹æ±Ý ¼³Ä¡Çß´Ù¸é PC ¸¦ ÇÑ ¹ø ´Ù½Ã ½ÃÀÛÇÏ¼¼¿ä.
    echo   3. Tauri °°Àº À¥ È­¸é ±â¹Ý ¾ÛÀº WebView2 °¡ ÇÊ¿äÇÕ´Ï´Ù.
    echo      Windows 11 ¿¡´Â ±âº»À¸·Î µé¾î ÀÖ°í, Windows 10 Àº Microsoft °ø½Ä ÆäÀÌÁö¿¡¼­ ¹ÞÀ¸¼¼¿ä.
    echo   4. ºôµåÇÒ ¶§ link.exe ¸¦ ¸ø Ã£´Â´Ù´Â ¿À·ù°¡ ³ª¸é C++ ºôµå µµ±¸°¡ ºüÁø °ÍÀÔ´Ï´Ù. ÀÌ ¸Þ´º¸¦ ´Ù½Ã ½ÇÇàÇÏ¼¼¿ä.
    echo.
)
if defined DEV_OLLAMA (
    echo.
    echo  - Ollama ·ÎÄÃ AI ¸ðµ¨ ¾È³» [2GB ÀÌ»ó, Á÷Á¢ ½ÇÇà]:
    echo      ollama pull llama3.2   [¾à 2GB]
    echo.
)
if defined DEV_DOCKER (
    echo.
    echo  ---------------------------------------------------
    echo  [Docker Desktop ¼³Ä¡ ÈÄ ¾È³»]
    echo  ---------------------------------------------------
    echo   1. PC ¸¦ ´Ù½Ã ½ÃÀÛÇÑ µÚ ½ÃÀÛ ¸Þ´º¿¡¼­ Docker Desktop À» ÇÑ ¹ø ½ÇÇàÇÏ¼¼¿ä.
    echo   2. WSL2 ¸¦ ÄÑ¶ó´Â ¾È³»°¡ ³ª¿À¸é µû¸£¼¼¿ä. ¾È ÄÑÁö¸é BIOS ¿¡¼­ °¡»óÈ­¸¦ ÄÑ¾ß ÇÕ´Ï´Ù.
    echo   3. È®ÀÎ: »õ ÅÍ¹Ì³Î¿¡¼­ docker --version
    echo   4. DB ¸¦ Docker ·Î ¾²°í ½Í´Ù¸é Æ÷Æ® 5432 ¸¦ PostgreSQL °ú °°ÀÌ ¾²Áö ¸¶¼¼¿ä.
    echo.
)
if defined DEV_PG (
    echo.
    echo  ---------------------------------------------------
    echo  [PostgreSQL ¼³Ä¡ ÈÄ ¾È³» / ¹®Á¦ ÇØ°á]
    echo  ---------------------------------------------------
    echo   - Á¢¼Ó È®ÀÎ: »õ ÅÍ¹Ì³Î¿¡¼­ ¾Æ·¡ ¸í·É [ºñ¹Ð¹øÈ£´Â ¹æ±Ý Á¤ÇÑ °Í]
    echo       "C:\Program Files\PostgreSQL\17\bin\psql.exe" -U postgres
    echo   - ºñ¹Ð¹øÈ£¸¦ ÀØ¾ú´Ù¸é: ¼³Á¤ ÆÄÀÏÀ» °íÃÄ¾ß ÇØ¼­ ÃÊº¸ÀÚ¿¡°Ô´Â ¾î·Æ½À´Ï´Ù.
    echo       ¿¬½À¿ëÀÌ¸é Windows ¼³Á¤ - ¾Û ¿¡¼­ PostgreSQL À» »èÁ¦ÇÑ µÚ ÀÌ ¸Þ´º·Î ´Ù½Ã ¼³Ä¡ÇÏ´Â °ÍÀÌ °¡Àå ½±½À´Ï´Ù.
    echo   - ¼³Ä¡°¡ ½ÇÆÐÇß´Ù¸é: ÀÌ¹Ì ´Ù¸¥ PostgreSQL ÀÌ ¼³Ä¡µÇ¾î ÀÖ°Å³ª Æ÷Æ® 5432 ¸¦ ´Ù¸¥ ÇÁ·Î±×·¥ÀÌ ¾²°í ÀÖ´ÂÁö È®ÀÎÇÏ¼¼¿ä.
    echo   - ¾È ¾µ ¶§ ²ô±â: Windows Å° + R ¿¡¼­ services.msc ÀÔ·Â - postgresql-x64-17 - ¸¶¿ì½º ¿À¸¥ÂÊ - ÁßÁö
    echo       [½ÃÀÛ À¯ÇüÀ» ¼öµ¿À¸·Î ¹Ù²Ù¸é PC ¸¦ ÄÓ ¶§ ÀÚµ¿À¸·Î ÄÑÁöÁö ¾Ê½À´Ï´Ù]
    echo   - ³» PC ¾È¿¡¼­¸¸ ¾²¼¼¿ä. ÀÎÅÍ³Ý¿¡ °ø°³ÇÏÁö ¸¶¼¼¿ä.
    echo.
)
goto :eof

:: Rust ¾È³»: C++ ºôµå µµ±¸°¡ ¾øÀ¸¸é Rust ·Î ÇÁ·Î±×·¥À» ¸¸µé ¼ö ¾ø´Ù. ÀÖÀ¸¸é ¾Æ¹«°Íµµ º¸¿©ÁÖÁö ¾Ê´Â´Ù.
:RUST_NOTE
call :HAS_VCTOOLS
if defined HAS_VC goto :eof
echo.
echo  [Rust ¾È³»] Rust ·Î ÇÁ·Î±×·¥À» ¸¸µé·Á¸é C++ ºôµå µµ±¸°¡ µû·Î ÇÊ¿äÇÕ´Ï´Ù.
echo              ¸ÞÀÎ ¸Þ´º [D] ÀÇ µ¥½ºÅ©Åé ¾Û °³¹ß ¿¡¼­ ¼³Ä¡ÇÒ ¼ö ÀÖ½À´Ï´Ù.
echo.
goto :eof

:: ============================================================
:: ¸¶Å©´Ù¿î ºä¾î [ÇÑ ¹ø¿¡ ÇÏ³ª¾¿ °ñ¶ó¼­ ¼³Ä¡]
:: ============================================================
:DO_MDVIEW
cls
echo.
echo  ===================================================
echo   [D] ¸¶Å©´Ù¿î ºä¾î   .md ¹®¼­¸¦ º¸±â ÁÁ°Ô ¿­¾î ÁÖ´Â ÇÁ·Î±×·¥
echo  ===================================================
echo.
echo   ¸¶Å©´Ù¿î[.md] Àº AI °¡ ¸¸µé¾î ÁÖ´Â ¼³¸í¼­¿Í ±â·Ï¿¡ ¸¹ÀÌ ¾²ÀÌ´Â ¹®¼­ Çü½ÄÀÔ´Ï´Ù.
echo   ¸Þ¸ðÀåÀ¸·Î ¿­¸é ±âÈ£°¡ ¼¯¿© º¸ÀÌÁö¸¸, ºä¾î·Î ¿­¸é ±ò²ûÇÏ°Ô º¸ÀÔ´Ï´Ù.
echo.
echo    Obsidian  °¡Àå ÀÎ±â ÀÖ´Â ³ëÆ® ¾Û. ¹«·á. Æú´õÂ° ¿­¾î¼­ ¹®¼­¸¦ ¸ð¾Æ º¼ ¼ö ÀÖ½À´Ï´Ù.
echo              Ã³À½¿¡´Â ±â´ÉÀÌ ¸¹¾Æ Á¶±Ý º¹ÀâÇØ º¸ÀÏ ¼ö ÀÖ½À´Ï´Ù.
echo    MarkText  °¡Àå ´Ü¼øÇÕ´Ï´Ù. ¹«·á ¿ÀÇÂ¼Ò½º. ¾²´Â ´ë·Î ¹Ù·Î º¸±â ÁÁ°Ô ¹Ù²ò´Ï´Ù.
echo    Zettlr    ³í¹®ÀÌ³ª ±ä ±ÛÀ» ¾²±â¿¡ ÁÁ½À´Ï´Ù. ¹«·á ¿ÀÇÂ¼Ò½º.
echo    Typora    ±ò²ûÇÏÁö¸¸ À¯·áÀÔ´Ï´Ù. ¼³Ä¡ÇÏÁö ¾Ê°í °ø½Ä ÆäÀÌÁö¸¸ ¿­¾î µå¸³´Ï´Ù.
echo    VS Code   ÀÌ¹Ì ¼³Ä¡ÇÑ ÆíÁý±â·Î ¹Ì¸®º¸±â. µû·Î ¼³Ä¡ÇÏÁö ¾Ê°í ¹æ¹ý¸¸ ¾È³»ÇÕ´Ï´Ù.
set "PICK_TITLE=¼³Ä¡ÇÏ°Å³ª ¿­¾îº¼ ºä¾î¸¦ ÇÏ³ª °í¸£¼¼¿ä"
set "PICK_HINT=À§/¾Æ·¡ È­»ìÇ¥·Î ¿òÁ÷ÀÌ°í Enter ·Î ¼±ÅÃ  [¹øÈ£µµ °¡´É / 0 ¶Ç´Â Esc = µÚ·Î]"
set PICK_COUNT=5
set "PICK_1=Obsidian   ¼³Ä¡ [¹«·á]"
set "PICK_2=MarkText   ¼³Ä¡ [¹«·á]"
set "PICK_3=Zettlr     ¼³Ä¡ [¹«·á]"
set "PICK_4=Typora     °ø½Ä ÆäÀÌÁö ¿­±â [À¯·á / ¼³Ä¡ ¾È ÇÔ]"
set "PICK_5=VS Code    ¼³Ä¡ ¾øÀÌ ¹Ì¸®º¸±â ¹æ¹ý º¸±â"
call :PICK
if "!PICK_RESULT!"=="0" goto DO_DEV
if "!PICK_RESULT!"=="4" goto MD_TYPORA
if "!PICK_RESULT!"=="5" goto MD_VSCODE
if "!PICK_RESULT!"=="1" (
    set "MD_NAME=Obsidian"
    set "MD_ID=Obsidian.Obsidian"
)
if "!PICK_RESULT!"=="2" (
    set "MD_NAME=MarkText"
    set "MD_ID=MarkText.MarkText"
)
if "!PICK_RESULT!"=="3" (
    set "MD_NAME=Zettlr"
    set "MD_ID=Zettlr.Zettlr"
)
goto MD_INSTALL

:MD_TYPORA
echo.
echo  Typora ´Â À¯·á ÇÁ·Î±×·¥ÀÌ¶ó ÀÚµ¿À¸·Î ¼³Ä¡ÇÏÁö ¾Ê½À´Ï´Ù.
echo  °ø½Ä ÆäÀÌÁö¸¦ ¿±´Ï´Ù. ¹«·á Ã¼Çè ±â°£ÀÌ ³¡³ª¸é °áÁ¦°¡ ÇÊ¿äÇÒ ¼ö ÀÖÀ¸´Ï È®ÀÎÇÑ µÚ ¹ÞÀ¸¼¼¿ä.
start "" "https://typora.io/"
echo.
pause
goto DO_MDVIEW

:MD_VSCODE
cls
echo.
echo  ---------------------------------------------------
echo  [VS Code ·Î ¸¶Å©´Ù¿î ¹Ì¸®º¸±â]  [º°µµ ¼³Ä¡ ÇÊ¿ä ¾øÀ½]
echo  ---------------------------------------------------
echo   1. VS Code ¸¦ ¿±´Ï´Ù.  [¾øÀ¸¸é ¸ÞÀÎ ¸Þ´º [1] ¿ÕÃÊº¸ ¼³Ä¡¿¡ µé¾î ÀÖ½À´Ï´Ù]
echo   2. ÆÄÀÏ - ÆÄÀÏ ¿­±â ·Î .md ÆÄÀÏÀ» ¿±´Ï´Ù.
echo   3. Ctrl + Shift + V ¸¦ ´©¸£¸é º¸±â ÁÁ°Ô ¹Ù²ï ¸ð½ÀÀÌ ¿­¸³´Ï´Ù.
echo   4. ±Û°ú ¹Ì¸®º¸±â¸¦ ³ª¶õÈ÷ º¸·Á¸é Ctrl + K ¸¦ ´©¸¥ µÚ ¼ÕÀ» ¶¼°í V ¸¦ ´©¸£¼¼¿ä.
echo.
pause
goto DO_MDVIEW

:MD_INSTALL
echo.
echo  [!MD_NAME!] À» ¼³Ä¡ÇÕ´Ï´Ù.  ÀÌ¹Ì ¼³Ä¡µÇ¾î ÀÖÀ¸¸é °Ç³Ê¶Ý´Ï´Ù.
set MD_OK=
set /p MD_OK="  1=¼³Ä¡ ½ÃÀÛ / 2=µÇµ¹¾Æ°¡±â: "
if "!MD_OK!"=="1" set MD_OK=y
if /i "!MD_OK!" NEQ "y" goto DO_MDVIEW
set UPGRADE_MODE=skip
set "LEVEL_NAME=¸¶Å©´Ù¿î ºä¾î"
set DISK_MIN=2
set TOTAL=1
set CURRENT=0
set INSTALL_COUNT=0
set SKIP_COUNT=0
set FAIL_COUNT=0
del "%REPORT_FILE%.tmp" >nul 2>&1
set PRE_CHECK_RETURN=INSTALL_MD
goto PRE_CHECK

:INSTALL_MD
cls
echo.
echo  [!MD_NAME! ¼³Ä¡]
echo.
>> "%LOG_FILE%" echo === ¸¶Å©´Ù¿î ºä¾î ¼³Ä¡ ½ÃÀÛ [!MD_NAME!]: %TIME% ===
call :INSTALL_V "!MD_NAME!" "!MD_ID!" ""
call :MAKE_REPORTS
echo.
echo  ---------------------------------------------------
echo  [!MD_NAME! »ç¿ë ½ÃÀÛ]
echo   1. ½ÃÀÛ ¸Þ´º¿¡¼­ !MD_NAME! À» ¿±´Ï´Ù.
if "!MD_NAME!"=="Obsidian" echo   2. Ã³À½ È­¸é¿¡¼­ [Open folder as vault / Æú´õ¸¦ º¸°üÇÔÀ¸·Î ¿­±â] ¸¦ ´©¸£°í .md ÆÄÀÏÀÌ ÀÖ´Â Æú´õ¸¦ °í¸£¼¼¿ä.
if not "!MD_NAME!"=="Obsidian" echo   2. ¸Þ´º¿¡¼­ ÆÄÀÏ ¶Ç´Â Æú´õ ¿­±â ·Î .md ÆÄÀÏÀ» °í¸£¼¼¿ä.
echo   3. .md ÆÄÀÏÀ» ´õºíÅ¬¸¯ÇØ¼­ ¹Ù·Î ¿­°í ½Í´Ù¸é: ÆÄÀÏ ¸¶¿ì½º ¿À¸¥ÂÊ - ¿¬°á ÇÁ·Î±×·¥ - ´Ù¸¥ ¾Û ¼±ÅÃ - Ç×»ó »ç¿ë
echo  ---------------------------------------------------
echo.
pause
goto DO_MDVIEW

:: ------------------------------------------------------------
:: :PICK - À§/¾Æ·¡ È­»ìÇ¥ + Enter ¶Ç´Â ¹øÈ£·Î ÇÏ³ª °í¸£±â
:: ÀÔ·Â: PICK_TITLE, PICK_HINT, PICK_COUNT, PICK_1 ~ PICK_n  [¼±ÅÃ: PICK_DEFAULT]
:: Ãâ·Â: PICK_RESULT = 1~n,  0 = µÚ·Î [Esc / 0 / ºó Enter]
:: È­»ìÇ¥ È­¸éÀ» ¾µ ¼ö ¾ø´Â È¯°æÀÌ¸é ¹øÈ£ ÀÔ·Â ¹æ½ÄÀ¸·Î ÀÚµ¿ ÀüÈ¯ÇÕ´Ï´Ù.
:: ------------------------------------------------------------
:PICK
set PICK_RESULT=
:: È­»ìÇ¥ È­¸éÀÌ Àß ¾È µÇ´Â PC ¿¡¼­´Â KIT_NO_ARROW=1 ·Î ÄÑ µÎ¸é ¹øÈ£ ÀÔ·Â¸¸ ¾´´Ù
if defined KIT_NO_ARROW goto PICK_NUM
powershell -NoProfile -ExecutionPolicy Bypass -Command "$s = (Get-Content -LiteralPath $env:KIT_SELF | Where-Object { $_ -like '::PS:*' } | ForEach-Object { $_.Substring(5) }) -join [Environment]::NewLine; Invoke-Expression $s"
set PICK_RC=!errorlevel!
if !PICK_RC! GEQ 0 if !PICK_RC! LEQ !PICK_COUNT! (
    set PICK_RESULT=!PICK_RC!
    goto :eof
)
:PICK_NUM
echo.
echo   !PICK_TITLE!
for /l %%i in (1,1,!PICK_COUNT!) do echo     [%%i] !PICK_%%i!
echo     [0] µÚ·Î
set PICK_IN=
set /p PICK_IN="  ¹øÈ£: "
if "!PICK_IN!"=="" (
    set PICK_RESULT=0
    goto :eof
)
for /l %%i in (0,1,!PICK_COUNT!) do if "!PICK_IN!"=="%%i" set PICK_RESULT=%%i
if not defined PICK_RESULT (
    echo.
    echo  [¾È³»] 0 ºÎÅÍ !PICK_COUNT! »çÀÌÀÇ ¹øÈ£¸¸ ÀÔ·ÂÇÏ¼¼¿ä.
    goto PICK_NUM
)
goto :eof

:: È­»ìÇ¥ ¼±ÅÃ È­¸é [PowerShell]. À§ :PICK ÀÌ ÀÌ ÆÄÀÏ¿¡¼­ ::PS: ·Î ½ÃÀÛÇÏ´Â ÁÙ¸¸ ÀÐ¾î ½ÇÇàÇÕ´Ï´Ù.
:: ÀÌ ÁÙµéÀº ¹èÄ¡ ÆÄÀÏ¿¡¼­´Â ÁÖ¼®À¸·Î ¹«½ÃµË´Ï´Ù. ¿µ¹®°ú ¼ýÀÚ¸¸ »ç¿ëÇÕ´Ï´Ù.
::PS:function Wid([string]$s) { $w = 0; foreach ($c in $s.ToCharArray()) { if ([int]$c -gt 0x2E7F) { $w += 2 } else { $w += 1 } }; return $w }
::PS:function Fit([string]$s, [int]$max) { while ((Wid $s) -gt $max) { $s = $s.Substring(0, $s.Length - 1) }; return $s }
::PS:function Show([int]$cur) {
::PS:  for ($i = 0; $i -lt $n; $i++) {
::PS:    if ($i -eq $cur) { $mark = ' > ' } else { $mark = '   ' }
::PS:    $line = Fit ($mark + [string]($i + 1) + '  ' + $items[$i]) ($maxw - 1)
::PS:    $pad = ' ' * ($maxw - 1 - (Wid $line))
::PS:    if ($i -eq $cur) { Write-Host ($line + $pad) -ForegroundColor Black -BackgroundColor Cyan } else { Write-Host ($line + $pad) }
::PS:  }
::PS:}
::PS:try {
::PS:  $test = $env:KIT_PICK_KEYS
::PS:  if (-not $test -and [Console]::IsInputRedirected) { exit 99 }
::PS:  $n = [int]$env:PICK_COUNT
::PS:  $items = @(); for ($i = 1; $i -le $n; $i++) { $items += [Environment]::GetEnvironmentVariable('PICK_' + $i) }
::PS:  $q = New-Object System.Collections.Queue
::PS:  if ($test) { foreach ($t in ($test -split ',')) { $q.Enqueue($t.Trim()) } }
::PS:  $maxw = 79
::PS:  if (-not $test) { $maxw = [Console]::WindowWidth }
::PS:  Write-Host ''
::PS:  Write-Host ('  ' + $env:PICK_TITLE)
::PS:  Write-Host ('  ' + $env:PICK_HINT)
::PS:  Write-Host ''
::PS:  $sel = 0
::PS:  if ($env:PICK_DEFAULT) { $d = [int]$env:PICK_DEFAULT - 1; if ($d -ge 0 -and $d -lt $n) { $sel = $d } }
::PS:  Show $sel
::PS:  $top = 0
::PS:  if (-not $test) { $top = [Console]::CursorTop - $n; [Console]::CursorVisible = $false }
::PS:  $result = -1
::PS:  while ($result -lt 0) {
::PS:    if ($test) { if ($q.Count -eq 0) { exit 97 }; $k = [string]$q.Dequeue() }
::PS:    else { $ki = [Console]::ReadKey($true); $k = $ki.Key.ToString(); if ([string]$ki.KeyChar -match '^[0-9]$') { $k = [string]$ki.KeyChar } }
::PS:    switch -Regex ($k) {
::PS:      '^(UpArrow|Up)$' { if ($sel -gt 0) { $sel-- } else { $sel = $n - 1 } }
::PS:      '^(DownArrow|Down)$' { if ($sel -lt $n - 1) { $sel++ } else { $sel = 0 } }
::PS:      '^(Enter|Return)$' { $result = $sel + 1 }
::PS:      '^(Escape|Esc)$' { $result = 0 }
::PS:      '^[0-9]$' { $dg = [int]$k; if ($dg -eq 0) { $result = 0 } elseif ($dg -le $n) { $sel = $dg - 1 } }
::PS:    }
::PS:    if ($result -lt 0 -and -not $test) { [Console]::SetCursorPosition(0, $top); Show $sel }
::PS:  }
::PS:  if (-not $test) { [Console]::CursorVisible = $true }
::PS:  if ($result -gt 0) { Write-Host ('  > ' + $items[$result - 1]) }
::PS:  exit $result
::PS:} catch { try { [Console]::CursorVisible = $true } catch { }; exit 99 }

:: PostgreSQL ºñ¹Ð¹øÈ£ ÀÔ·Â + ¼³Ä¡ [PowerShell]. :INSTALL_PG °¡ ::PG: ·Î ½ÃÀÛÇÏ´Â ÁÙ¸¸ ÀÐ¾î ½ÇÇàÇÕ´Ï´Ù.
:: Á¾·á ÄÚµå: 0 = ¼º°ø, 98 = ºñ¹Ð¹øÈ£ ÀÔ·Â ½ÇÆÐ [3È¸], ±× ¹Û = winget Á¾·á ÄÚµå
::PG:$ErrorActionPreference = 'Stop'
::PG:try {
::PG:  $pw = $env:KIT_TEST_PGPW
::PG:  if ($pw -and $pw -notmatch '^[A-Za-z0-9]{8,64}$') { $pw = $null }
::PG:  if (-not $pw -and [Console]::IsInputRedirected) { exit 98 }
::PG:  for ($t = 0; $t -lt 3 -and -not $pw; $t++) {
::PG:    $a = Read-Host 'Password' -AsSecureString
::PG:    $b = Read-Host 'Password again' -AsSecureString
::PG:    $pa = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($a))
::PG:    $pb = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($b))
::PG:    if ($pa -eq $pb -and $pa -match '^[A-Za-z0-9]{8,64}$') { $pw = $pa } else { Write-Host '  Not accepted: use letters and digits only, 8+ characters, and type the same twice.' }
::PG:  }
::PG:  if (-not $pw) { exit 98 }
::PG:  $ov = '--mode unattended --unattendedmodeui none --superpassword ' + $pw
::PG:  & winget install --id PostgreSQL.PostgreSQL.17 --source winget --accept-source-agreements --accept-package-agreements --override $ov | Out-Null
::PG:  exit $LASTEXITCODE
::PG:} catch { exit 98 }

:: ¼³Ä¡ »óÅÂ È®ÀÎ¿ë: winget ¸ñ·Ï¿¡ ÀÖ´ÂÁö·Î È®ÀÎ [PATH ¿¡ ¾ø´Â ÇÁ·Î±×·¥¿ë]. %~1 = Ç¥½Ã ÀÌ¸§, %~2 = winget ID
:CHECK_WG
winget list --id %~2 --source winget --accept-source-agreements >nul 2>&1
if not "!errorlevel!"=="0" (
    echo    [X] %~1
) else (
    echo    [O] %~1
)
goto :eof

:CHECK_BUILD
call :HAS_VCTOOLS
if defined HAS_VC (
    echo    [O] C++ ºôµå µµ±¸
) else (
    echo    [X] C++ ºôµå µµ±¸
)
goto :eof

:: ============================================================
:: ¼³Ä¡ ¼º°ø ½ÇÁ¦ È®ÀÎ [ºÐ¾ßº° ¼³Ä¡ / ¸¶Å©´Ù¿î ºä¾î Àü¿ë]
:: winget ÀÌ ¼º°øÀÌ¶ó°í ÇØµµ ½ÇÁ¦·Î ¼³Ä¡µÆ´ÂÁö ÇÑ ¹ø ´õ º»´Ù. È®ÀÎÇÏÁö ¸øÇÏ¸é ¼º°øÀ¸·Î ¼¼Áö ¾Ê´Â´Ù.
:: ============================================================
:: %~1 = Ç¥½Ã ÀÌ¸§, %~2 = winget ID, %~3 = È®ÀÎ ¹æ¹ý [ºó °ª=winget ¸ñ·Ï / FILE:ÆÄÀÏ°æ·Î / SVC:¼­ºñ½ºÀÌ¸§]
:INSTALL_V
set V_BEFORE=!INSTALL_COUNT!
call :INSTALL %1 %2
if !INSTALL_COUNT! GTR !V_BEFORE! call :VERIFY %1 %2 %3
goto :eof

:VERIFY
set V_OK=
set "VK=%~3"
if "!VK!"=="" (
    winget list --id %~2 --source winget --accept-source-agreements >nul 2>&1
    if "!errorlevel!"=="0" set V_OK=1
) else if "!VK:~0,5!"=="FILE:" (
    set "VP=!VK:~5!"
    if exist "!VP!" set V_OK=1
) else if "!VK:~0,4!"=="SVC:" (
    sc query "!VK:~4!" >nul 2>&1
    if not errorlevel 1 set V_OK=1
)
if defined V_OK (
    echo         [È®ÀÎ] %~1 ¼³Ä¡µÈ °ÍÀ» È®ÀÎÇß½À´Ï´Ù
    >> "%LOG_FILE%" echo   È®ÀÎ: %~1 OK
    goto :eof
)
echo         [ÁÖÀÇ] %~1 : ¼³Ä¡´Â ³¡³µ´Ù°í ³ª¿ÔÁö¸¸ ½ÇÁ¦·Î È®ÀÎÇÏÁö ¸øÇß½À´Ï´Ù.
echo                »õ ÅÍ¹Ì³ÎÀ» ¿­°í ¸ÞÀÎ ¸Þ´º [9] ¼³Ä¡ È®ÀÎÀ¸·Î ´Ù½Ã È®ÀÎÇØ º¸¼¼¿ä.
>> "%LOG_FILE%" echo   È®ÀÎ ½ÇÆÐ: %~1
set /a INSTALL_COUNT-=1
set /a FAIL_COUNT+=1
>> "%REPORT_FILE%.tmp" echo   [È®ÀÎ½ÇÆÐ] %~1 : ¼³Ä¡ ÇÁ·Î±×·¥Àº ¼º°øÀÌ¶ó°í ÇßÁö¸¸ ½ÇÁ¦·Î È®ÀÎÇÏÁö ¸øÇÔ
goto :eof

:: ============================================================
:: Á¦°Å: PostgreSQL [µ¥ÀÌÅÍ¸¦ ³²±æÁö Áö¿ïÁö Á÷Á¢ °í¸§]
:: ============================================================
:REMOVE_PG
set "PG_DATA=%ProgramFiles%\PostgreSQL\17\data"
if defined KIT_PG_DATA_DIR set "PG_DATA=!KIT_PG_DATA_DIR!"
cls
echo.
echo  ---------------------------------------------------
echo  [PostgreSQL Á¦°Å - ²À ÀÐ¾î ÁÖ¼¼¿ä]
echo  ---------------------------------------------------
echo   - PostgreSQL ÇÁ·Î±×·¥À» Á¦°ÅÇÕ´Ï´Ù. ³»°¡ ¸¸µç DB ³»¿ë[µ¥ÀÌÅÍ]Àº ¾Æ·¡ Æú´õ¿¡ µé¾î ÀÖ½À´Ï´Ù.
echo       !PG_DATA!
echo   - [ÇÁ·Î±×·¥¸¸ Á¦°Å]¸¦ °í¸£¸é µ¥ÀÌÅÍ Æú´õ´Â ±×´ë·Î ³²½À´Ï´Ù. ³ªÁß¿¡ ´Ù½Ã ¼³Ä¡ÇØµµ ±× µ¥ÀÌÅÍ¸¦ ¾µ ¼ö ÀÖ½À´Ï´Ù.
echo   - [µ¥ÀÌÅÍ±îÁö Á¦°Å]¸¦ °í¸£¸é DB ³»¿ëÀÌ ¸ðµÎ »ç¶óÁö°í µÇµ¹¸± ¼ö ¾ø½À´Ï´Ù.
echo.
echo    [1] ÇÁ·Î±×·¥¸¸ Á¦°Å   [µ¥ÀÌÅÍ´Â ³²±è / ÃßÃµ]
echo    [2] ÇÁ·Î±×·¥°ú µ¥ÀÌÅÍ ¸ðµÎ Á¦°Å   [µÇµ¹¸± ¼ö ¾øÀ½]
echo    [0] Ãë¼Ò
echo.
set PG_RM=
set /p PG_RM="  ¹øÈ£: "
if not "!PG_RM!"=="1" if not "!PG_RM!"=="2" (
    set REM_CANCEL=1
    goto :eof
)
if "!PG_RM!"=="2" (
    echo.
    echo  [¸¶Áö¸· È®ÀÎ] DB ³»¿ëÀÌ ¸ðµÎ »ç¶óÁö°í µÇµ¹¸± ¼ö ¾ø½À´Ï´Ù.
    set PG_RM2=
    set /p PG_RM2="  1=Á¤¸» µ¥ÀÌÅÍ±îÁö Á¦°Å / 2=Ãë¼Ò: "
    if not "!PG_RM2!"=="1" (
        set REM_CANCEL=1
        goto :eof
    )
)
winget uninstall --id PostgreSQL.PostgreSQL.17 -e --source winget --silent
set "PG_UN_RC=!errorlevel!"
set PG_GONE=
if "!PG_UN_RC!"=="0" set PG_GONE=1
if not defined PG_GONE (
    winget list --id PostgreSQL.PostgreSQL.17 -e --source winget >nul 2>&1
    if "!errorlevel!"=="-1978335212" set PG_GONE=1
)
if not defined PG_GONE (
    echo  [½ÇÆÐ] PostgreSQL À» Á¦°ÅÇÏÁö ¸øÇØ µ¥ÀÌÅÍ´Â Áö¿ìÁö ¾Ê¾Ò½À´Ï´Ù.
    set "REM_FAIL=1"
    goto :eof
)
if "!PG_RM!"=="2" (
    call :PG_DELETE_DATA
) else (
    if exist "!PG_DATA!\PG_VERSION" echo  [¾È³»] µ¥ÀÌÅÍ Æú´õ¸¦ ³²°å½À´Ï´Ù: !PG_DATA!
)
goto :eof

:: ¾ÈÀüÀåÄ¡: ¸¶Áö¸· Æú´õ ÀÌ¸§ÀÌ data ÀÌ°í PG_VERSION ÆÄÀÏÀÌ ÀÖ´Â PostgreSQL µ¥ÀÌÅÍ Æú´õÀÏ ¶§¸¸ Áö¿î´Ù
:PG_DELETE_DATA
for %%d in ("!PG_DATA!") do set "PG_LAST=%%~nxd"
if /i not "!PG_LAST!"=="data" (
    echo  [¾È³»] µ¥ÀÌÅÍ Æú´õ ÀÌ¸§ÀÌ ¿¹»ó°ú ´Þ¶ó ÀÚµ¿À¸·Î Áö¿ìÁö ¾Ê¾Ò½À´Ï´Ù: !PG_DATA!
    goto :eof
)
if not exist "!PG_DATA!\PG_VERSION" (
    echo  [¾È³»] Áö¿ï PostgreSQL µ¥ÀÌÅÍ Æú´õ¸¦ Ã£Áö ¸øÇß½À´Ï´Ù: !PG_DATA!
    goto :eof
)
rmdir /s /q "!PG_DATA!"
if exist "!PG_DATA!" (
    echo  [ÁÖÀÇ] µ¥ÀÌÅÍ Æú´õ¸¦ ¿ÏÀüÈ÷ Áö¿ìÁö ¸øÇß½À´Ï´Ù. Á÷Á¢ »èÁ¦ÇÏ¼¼¿ä: !PG_DATA!
    set "REM_FAIL=1"
) else (
    echo  [¿Ï·á] µ¥ÀÌÅÍ Æú´õ¸¦ »èÁ¦Çß½À´Ï´Ù.
)
goto :eof

:: Á¦°Å: C++ ºôµå µµ±¸ [´Ù¸¥ °³¹ß µµ±¸µµ ¾µ ¼ö ÀÖ¾î¼­ ÇÑ ¹ø ´õ È®ÀÎ]
:REMOVE_BUILDTOOLS
winget list --id Microsoft.VisualStudio.2022.BuildTools -e --source winget --accept-source-agreements >nul 2>&1
if "!errorlevel!"=="-1978335212" (
    echo.
    echo  [¾È³»] C++ ºôµå µµ±¸´Â ¼³Ä¡µÇ¾î ÀÖÁö ¾Ê¾Æ¿ä. Áö¿ï °ÍÀÌ ¾ø¾î¿ä.
    rem µÚÀÇ ¿Ï·á ¾È³» ÁÙÀÌ ³ª¿ÀÁö ¾Ê°Ô ÇÔ
    set "REM_FAIL=1"
    goto :eof
)
echo.
echo  [¾È³»] C++ ºôµå µµ±¸´Â Rust ¸»°í ´Ù¸¥ °³¹ß µµ±¸ [Visual Studio µî] µµ ¾µ ¼ö ÀÖ½À´Ï´Ù.
echo  Áö¿ì¸é µÇµ¹¸± ¼ö ¾ø¾î¿ä. Áö¿ì·Á¸é  »èÁ¦  ¶ó°í ÀÔ·ÂÇÏ¼¼¿ä. ±× ¹ÛÀÇ ÀÔ·ÂÀº Ãë¼ÒÀÔ´Ï´Ù.
set "BT_RM="
set /p BT_RM="  ÀÔ·Â: "
if not "!BT_RM!"=="»èÁ¦" (
    set REM_CANCEL=1
    goto :eof
)
winget uninstall --id Microsoft.VisualStudio.2022.BuildTools -e --source winget --silent
winget list --id Microsoft.VisualStudio.2022.BuildTools -e --source winget --accept-source-agreements >nul 2>&1
if not "!errorlevel!"=="-1978335212" (
    echo  [³²¾Æ ÀÖÀ½] C++ ºôµå µµ±¸°¡ ³²¾Æ ÀÖ°Å³ª Áö¿öÁ³´ÂÁö È®ÀÎÇÏÁö ¸øÇß¾î¿ä. ½ÃÀÛ ¸Þ´ºÀÇ Visual Studio Installer ¿¡¼­ È®ÀÎÇØ ÁÖ¼¼¿ä.
    set "REM_FAIL=1"
)
goto :eof

:: ============================================================
:: scoop ¼³Ä¡ ÇïÆÛ (winget ¹ÌÁö¿ø -> °ø½Ä ¼³Ä¡ ½ºÅ©¸³Æ®). ·¹º§/[S] °ø¿ë, ºñ´ëÈ­Çü
:: ============================================================
:INSTALL_SCOOP
set /a CURRENT+=1
echo  [!CURRENT!/!TOTAL!] scoop ¼³Ä¡ Áß...
>> "%LOG_FILE%" echo [!CURRENT!/!TOTAL!] scoop ½ÃÀÛ: %TIME%
set "SCOOP_SHIM=%USERPROFILE%\scoop\shims\scoop.cmd"
if defined SCOOP set "SCOOP_SHIM=%SCOOP%\shims\scoop.cmd"
if exist "!SCOOP_SHIM!" (
    echo         [°Ç³Ê¶Ü] scoop [ÀÌ¹Ì ¼³Ä¡µÊ]
    >> "%LOG_FILE%" echo   °á°ú: °Ç³Ê¶Ü [scoop ÀÌ¹Ì ¼³Ä¡µÊ]
    set /a SKIP_COUNT+=1
    >> "%REPORT_FILE%.tmp" echo   [°Ç³Ê¶Ü] scoop
    goto :eof
)
where scoop >nul 2>&1
if not errorlevel 1 (
    echo         [°Ç³Ê¶Ü] scoop [ÀÌ¹Ì ¼³Ä¡µÊ]
    >> "%LOG_FILE%" echo   °á°ú: °Ç³Ê¶Ü [scoop PATH]
    set /a SKIP_COUNT+=1
    >> "%REPORT_FILE%.tmp" echo   [°Ç³Ê¶Ü] scoop
    goto :eof
)
call :SCOOP_RUN
if "!SCOOP_RC!"=="0" (
    echo         [¿Ï·á] scoop
    >> "%LOG_FILE%" echo   °á°ú: ¼º°ø [scoop]
    set /a INSTALL_COUNT+=1
    >> "%REPORT_FILE%.tmp" echo   [¼³Ä¡] scoop
) else if "!SCOOP_RC!"=="11" (
    echo         [°Ç³Ê¶Ü] scoop [scoop Æú´õ°¡ ÀÌ¹Ì ÀÖ¾î ±×´ë·Î µÒ]
    >> "%LOG_FILE%" echo   °á°ú: °Ç³Ê¶Ü [scoop Æú´õ º¸Á¸]
    set /a SKIP_COUNT+=1
    >> "%REPORT_FILE%.tmp" echo   [°Ç³Ê¶Ü] scoop
) else (
    echo         [½ÇÆÐ] scoop ¼³Ä¡ ½ÇÆÐ - !SCOOP_WHY!
    echo                ³ªÁß¿¡ [S] ¸Þ´º¿¡¼­ ´Ù½Ã ½ÃµµÇÒ ¼ö ÀÖ½À´Ï´Ù. ÀÚ¼¼ÇÑ ÀÌÀ¯´Â install-log ÆÄÀÏ¿¡ ÀÖ½À´Ï´Ù.
    >> "%LOG_FILE%" echo   °á°ú: ½ÇÆÐ [scoop, ÄÚµå !SCOOP_RC!]
    set /a FAIL_COUNT+=1
    >> "%REPORT_FILE%.tmp" echo   [½ÇÆÐ] scoop
)
goto :eof

:: ============================================================
:: scoop ¼³Ä¡ ½ÇÇà±â [INSTALL_SCOOP ¿Í DO_SCOOP °¡ ÇÔ²² ¾¸]. °á°ú ¹øÈ£´Â SCOOP_RC, ÀÌÀ¯ ¹®ÀåÀº SCOOP_WHY ¿¡ ´ã±è
::   0=¼³Ä¡µÊ  11=scoop Æú´õ°¡ ÀÌ¹Ì ÀÖ¾î ±×´ë·Î µÒ  20=¼³Ä¡ ÆÄÀÏÀ» ¸ø ¹ÞÀ½  21=¼³Ä¡ ÆÄÀÏÀÌ ¼³Ä¡ ¾øÀÌ ³¡³²
::   22=10ºÐ ¾È¿¡ ¾È ³¡³²  23=¸ØÃá ÈçÀû Æú´õ¸¦ ¿Å±âÁö ¸øÇÔ  ±× ¹Û=¿¹±âÄ¡ ¸øÇÑ ¿À·ù
:: ¿¹Àü¿¡´Â Bypass ·Î ¿¬ PowerShell ¾È¿¡¼­ ½ÇÇà Á¤Ã¥À» ¹Ù²Ù·Á´Ù Ç×»ó ¿À·ù°¡ ³µ°í, ±× ¿À·ù°¡ ¼û°ÜÁ® ¼³Ä¡ ÆÄÀÏÀÌ ½ÃÀÛÁ¶Â÷ ¸ø ÇßÀ½
:: ============================================================
:SCOOP_RUN
set "SCOOP_RC="
set "SCOOP_WHY="
:: »õ ÅÍ¹Ì³Î¿¡¼­µµ scoop ÀÌ ¸·È÷Áö ¾Ê°Ô ½ÇÇà Á¤Ã¥ÀÌ Restricted ÀÏ ¶§¸¸ RemoteSigned ·Î ¹Ù²Þ [ÀÌ¹Ì Á¤ÇÑ °ªÀº °Çµå¸®Áö ¾ÊÀ½]
powershell -NoProfile -Command "try { if ([string](Get-ExecutionPolicy) -eq 'Restricted') { Set-ExecutionPolicy RemoteSigned -Scope CurrentUser -Force } } catch { exit 1 }" >nul 2>&1
if errorlevel 1 >> "%LOG_FILE%" echo   [scoop] Âü°í: ½ÇÇà Á¤Ã¥À» ¹Ù²ÙÁö ¸øÇß½À´Ï´Ù. »õ ÅÍ¹Ì³Î¿¡¼­ scoop ÀÌ ¸·È÷¸é PowerShell ¿¡¼­ Set-ExecutionPolicy RemoteSigned -Scope CurrentUser ¸¦ ½ÇÇàÇÏ¼¼¿ä.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$s = (Get-Content -LiteralPath $env:KIT_SELF | Where-Object { $_ -like '::SC:*' } | ForEach-Object { $_.Substring(5) }) -join [Environment]::NewLine; Invoke-Expression $s"
set SCOOP_RC=!errorlevel!
if "!SCOOP_RC!"=="0" if not exist "!SCOOP_SHIM!" set SCOOP_RC=21
if "!SCOOP_RC!"=="20" set "SCOOP_WHY=¼³Ä¡ ÆÄÀÏÀ» ÀÎÅÍ³Ý¿¡¼­ ¹ÞÁö ¸øÇß½À´Ï´Ù. ÀÎÅÍ³Ý ¿¬°áÀÌ³ª º¸¾È ÇÁ·Î±×·¥À» È®ÀÎÇØ ÁÖ¼¼¿ä."
if "!SCOOP_RC!"=="21" set "SCOOP_WHY=scoop ¼³Ä¡ ÆÄÀÏÀÌ ¼³Ä¡ ¾øÀÌ ³¡³µ½À´Ï´Ù. ÀÌÀ¯´Â install-log ÆÄÀÏ¿¡ Àû¾î µÎ¾ú½À´Ï´Ù."
if "!SCOOP_RC!"=="22" set "SCOOP_WHY=10ºÐ ¾È¿¡ ³¡³ªÁö ¾Ê¾Æ ¸ØÃè½À´Ï´Ù. ÀÎÅÍ³ÝÀÌ ´À¸°Áö È®ÀÎÇØ ÁÖ¼¼¿ä."
if "!SCOOP_RC!"=="23" set "SCOOP_WHY=ÀÌÀü¿¡ ¸ØÃá scoop Æú´õ¸¦ ¿Å±âÁö ¸øÇß½À´Ï´Ù. ´Ù¸¥ ÇÁ·Î±×·¥ÀÌ ¾²°í ÀÖ´ÂÁö È®ÀÎÇØ ÁÖ¼¼¿ä."
if not "!SCOOP_RC!"=="0" if not "!SCOOP_RC!"=="11" if not defined SCOOP_WHY set "SCOOP_WHY=¿¹±âÄ¡ ¸øÇÑ ¿À·ùÀÔ´Ï´Ù. install-log ÆÄÀÏÀ» È®ÀÎÇØ ÁÖ¼¼¿ä."
>> "%LOG_FILE%" echo   [scoop] ½ÇÇà±â °á°ú ÄÚµå !SCOOP_RC!
goto :eof

:: scoop ¼³Ä¡ PowerShell ºí·Ï. :SCOOP_RUN ÀÌ ÀÌ ÆÄÀÏ¿¡¼­ ::SC: ·Î ½ÃÀÛÇÏ´Â ÁÙ¸¸ ÀÐ¾î ½ÇÇàÇÕ´Ï´Ù. ±ÛÀÚ´Â ¿µ¾î¸¸ ¾¹´Ï´Ù.
::SC:$ErrorActionPreference = 'Stop'
::SC:$log = $env:LOG_FILE
::SC:function Note([string]$m) { try { Add-Content -LiteralPath $log -Value ('   [scoop] ' + $m) } catch { } }
::SC:function Get-Installer([string]$url, [string]$to) {
::SC:  [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
::SC:  Invoke-WebRequest -Uri $url -OutFile $to -UseBasicParsing -TimeoutSec 60
::SC:}
::SC:function Install-Scoop([string]$tmp) {
::SC:  $root = $env:SCOOP
::SC:  if ([string]::IsNullOrEmpty($root)) { $root = Join-Path $env:USERPROFILE 'scoop' }
::SC:  $shim = Join-Path $root 'shims\scoop.cmd'
::SC:  $core = Join-Path $root 'apps\scoop\current\bin\scoop.ps1'
::SC:  if ((Test-Path -LiteralPath $root -PathType Container) -and (Get-ChildItem -LiteralPath $root -Force | Select-Object -First 1)) {
::SC:    if (Test-Path -LiteralPath $core) { Note ('kept: the folder already holds scoop but its shim is missing: ' + $root); return 11 }
::SC:    $other = @(Get-ChildItem -LiteralPath $root -Force | Where-Object { @('apps','buckets','cache','persist','shims','modules','workspace') -notcontains $_.Name })
::SC:    if ($other.Count -gt 0) { Note ('kept: the folder holds other files and was not touched: ' + $root); return 11 }
::SC:    $moved = $root + '.broken-' + (Get-Date -Format 'yyyyMMdd-HHmmss')
::SC:    try { Rename-Item -LiteralPath $root -NewName (Split-Path -Leaf $moved) } catch { Note ('could not move the leftover folder: ' + $_.Exception.Message); return 23 }
::SC:    Note ('moved a leftover folder from an earlier stopped install to: ' + $moved)
::SC:  }
::SC:  New-Item -ItemType Directory -Path $tmp -Force | Out-Null
::SC:  $inst = Join-Path $tmp 'install.ps1'
::SC:  $url = 'https://get.scoop.sh'
::SC:  try { Get-Installer $url $inst } catch { Note ('download failed: ' + $_.Exception.Message); return 20 }
::SC:  $al = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', ('"' + $inst + '"'))
::SC:  $admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
::SC:  if ($admin) { $al += '-RunAsAdmin'; Note 'running as administrator: the installer is started with -RunAsAdmin' }
::SC:  $o = Join-Path $tmp 'out.txt'
::SC:  $e = Join-Path $tmp 'err.txt'
::SC:  $p = Start-Process -FilePath 'powershell.exe' -ArgumentList $al -NoNewWindow -PassThru -RedirectStandardOutput $o -RedirectStandardError $e
::SC:  if (-not $p.WaitForExit(600000)) { try { $p.Kill() } catch { }; Note 'stopped: the installer did not finish in 10 minutes'; return 22 }
::SC:  foreach ($f in @($o, $e)) { if (Test-Path -LiteralPath $f) { Get-Content -LiteralPath $f | ForEach-Object { Note ('| ' + $_) } } }
::SC:  if (Test-Path -LiteralPath $shim) { return 0 }
::SC:  return 21
::SC:}
::SC:$rc = 99
::SC:$work = Join-Path $env:TEMP ('kit-scoop-' + [Guid]::NewGuid().ToString('N'))
::SC:try { $rc = [int](@(Install-Scoop $work)[-1]) } catch { Note ('unexpected error: ' + $_.Exception.Message); $rc = 99 } finally { foreach ($f in @((Join-Path $work 'install.ps1'), (Join-Path $work 'out.txt'), (Join-Path $work 'err.txt'), $work)) { Remove-Item -LiteralPath $f -Force -ErrorAction SilentlyContinue } }
::SC:exit $rc

:DO_SCOOP
cls
echo.
echo  [scoop ¼³Ä¡]
echo  ---------------------------------------------------
echo.
echo   scoop Àº °³¹ß¿ë ¸í·ÉÁÙ ÆÐÅ°Áö ¸Å´ÏÀúÀÔ´Ï´Ù.
echo   winget ¸ñ·Ï¿¡ ¾ø¾î¼­ scoop °ø½Ä ¼³Ä¡ ½ºÅ©¸³Æ®¸¦ »ç¿ëÇÕ´Ï´Ù.
echo.
echo   [º¸¾È ¾È³»] get.scoop.sh ÀÇ °ø½Ä ¼³Ä¡ ½ºÅ©¸³Æ®¸¦ ÀÎÅÍ³Ý¿¡¼­ ¹Þ¾Æ ½ÇÇàÇÕ´Ï´Ù.
echo               winget °ú ´Þ¸® ¼­¸í °ËÁõÀº ¾øÀ¸¸ç, °ø½Ä ÃâÃ³¸¸ »ç¿ëÇÕ´Ï´Ù.
echo.
set "SCOOP_SHIM=%USERPROFILE%\scoop\shims\scoop.cmd"
if defined SCOOP set "SCOOP_SHIM=%SCOOP%\shims\scoop.cmd"
if exist "!SCOOP_SHIM!" (
    echo   [°Ç³Ê¶Ü] scoop Àº ÀÌ¹Ì ¼³Ä¡µÇ¾î ÀÖ½À´Ï´Ù.
    echo.
    pause
    goto MAIN_MENU
)
where scoop >nul 2>&1
if not errorlevel 1 (
    echo   [°Ç³Ê¶Ü] scoop Àº ÀÌ¹Ì ¼³Ä¡µÇ¾î ÀÖ½À´Ï´Ù.
    echo.
    pause
    goto MAIN_MENU
)
set SCOOP_OK=
set /p SCOOP_OK="  scoop À» Áö±Ý ¼³Ä¡ÇÒ±î¿ä? 1=¿¹ / 2=¾Æ´Ï¿À: "
if "!SCOOP_OK!"=="1" set SCOOP_OK=y
if /i "!SCOOP_OK!" NEQ "y" goto MAIN_MENU
echo.
echo   scoop ¼³Ä¡ Áß... 1~2ºÐ °É¸®¸ç ÀÎÅÍ³ÝÀÌ ÇÊ¿äÇÕ´Ï´Ù.
>> "%LOG_FILE%" echo scoop ¼³Ä¡ ½ÃÀÛ: %TIME%
call :SCOOP_RUN
if "!SCOOP_RC!"=="0" (
    echo   [¿Ï·á] scoop ¼³Ä¡ ¼º°ø. »õ ÅÍ¹Ì³ÎÀ» ¿­¸é scoop ¸í·ÉÀ» ¾µ ¼ö ÀÖ½À´Ï´Ù.
    >> "%LOG_FILE%" echo scoop ¼³Ä¡ ¼º°ø: %TIME%
) else if "!SCOOP_RC!"=="11" (
    echo   [°Ç³Ê¶Ü] scoop Æú´õ°¡ ÀÌ¹Ì ÀÖ¾î ±×´ë·Î µÎ¾ú½À´Ï´Ù. Áö¿ì°Å³ª ¿Å±âÁö ¾Ê¾Ò½À´Ï´Ù.
    >> "%LOG_FILE%" echo scoop °Ç³Ê¶Ü [Æú´õ º¸Á¸]: %TIME%
) else (
    echo   [½ÇÆÐ] scoop ¼³Ä¡¿¡ ½ÇÆÐÇß½À´Ï´Ù.
    echo          - !SCOOP_WHY!
    echo          - ÀÚ¼¼ÇÑ ±â·ÏÀº ÀÌ ÆÄÀÏ ¿·ÀÇ install-log ÆÄÀÏ¿¡ ÀÖ½À´Ï´Ù.
    echo          - °ø½Ä ¾È³»: https://scoop.sh
    >> "%LOG_FILE%" echo scoop ¼³Ä¡ ½ÇÆÐ [ÄÚµå !SCOOP_RC!]: %TIME%
)
echo.
pause
goto MAIN_MENU

:DO_EXIT
echo.
echo  ¹ÙÀÌºêÄÚµù È¯°æ Å°Æ®¸¦ Á¾·áÇÕ´Ï´Ù.
echo  ÁÁÀº ¹ÙÀÌºêÄÚµù µÇ¼¼¿ä!
echo.
pause
exit /b 0

:: ============================================================
:: ÀÚµ¿ ½ÇÇà ÀÔ±¸ [´ë½Ãº¸µå È­¸éÀÌ ºÎ¸§]: dev-one-click-setting-kit.bat --gui-run 1|2|3|4|easy|check [1|2]
:: Áú¹® ¾øÀÌ ±âº»°ªÀ¸·Î ÁøÇàÇÏ°í [1=ÀÌ¹Ì ÀÖ´Â °Ç ±×´ë·Î / 2=ÃÖ½ÅÀ¸·Î], ³¡³ª¸é ¸Þ´º·Î µ¹¾Æ°¡Áö ¾Ê°í Á¾·áÇÕ´Ï´Ù.
:: ============================================================
:GUI_RUN
set "KIT_GUI=1"
set "GUI_RC=0"
set "GUI_ACT=%~2"
set "GUI_UPG=%~3"
if not "!GUI_UPG!"=="2" set "GUI_UPG=1"
if "!GUI_ACT!"=="1" goto DO_LEVEL_1
if "!GUI_ACT!"=="2" goto DO_LEVEL_2
if "!GUI_ACT!"=="3" goto DO_LEVEL_3
if "!GUI_ACT!"=="4" goto DO_LEVEL_4
if /i "!GUI_ACT!"=="easy" goto DO_EASY
if /i "!GUI_ACT!"=="check" goto DO_CHECK
exit /b 9

:: ============================================================
:: ´ë½Ãº¸µå ½ÃÀÛ [À¥ È­¸éÀ» ÁÖ¼ÒÃ¢ ¾ø´Â ¾Û Ã¢À¸·Î ¿®]
:: È­¸é ¼­¹ö ÄÚµå¿Í È­¸é ¸ð¾çÀº ÀÌ ÆÄÀÏ ¸Ç ¾Æ·¡ ::DB: / ::HT: ÁÙ¿¡ µé¾î ÀÖ½À´Ï´Ù.
:: ¿­Áö ¸øÇÏ¸é ¾Æ¹«°Íµµ ¹Ù²ÙÁö ¾Ê°í ¿¹Àü °ËÀº Ã¢ ¸Þ´º·Î ÀÌ¾îÁý´Ï´Ù.
:: ============================================================
:DASH_TRY
set "DASH_DIR=%TEMP%\devkit-dash-%RANDOM%%RANDOM%"
md "%DASH_DIR%" >nul 2>&1
if not exist "%DASH_DIR%" goto DASH_BACK
echo.
echo   ´ë½Ãº¸µå Ã¢À» ¿©´Â ÁßÀÔ´Ï´Ù. Àá½Ã¸¸ ±â´Ù·Á ÁÖ¼¼¿ä...
start "" /min powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -Command "$e=[Text.Encoding]::GetEncoding(949); $s=([IO.File]::ReadAllLines($env:KIT_SELF,$e) | Where-Object { $_.StartsWith('::DB:') } | ForEach-Object { $_.Substring(5) }) -join [Environment]::NewLine; Invoke-Expression $s"
set /a DASH_N=0
:DASH_WAIT
if exist "%DASH_DIR%\ready" exit /b 0
if not exist "%DASH_DIR%" goto DASH_FAIL
if exist "%DASH_DIR%\fail" goto DASH_FAIL
set /a DASH_N+=1
if !DASH_N! GEQ 30 goto DASH_FAIL
ping -n 2 127.0.0.1 >nul
goto DASH_WAIT
:DASH_FAIL
if exist "%DASH_DIR%" > "%DASH_DIR%\abort" echo x
echo   ´ë½Ãº¸µå¸¦ ¿­Áö ¸øÇØ ¿¹Àü ¹æ½Ä[°ËÀº Ã¢]À¸·Î ¿±´Ï´Ù.
echo.
goto DASH_BACK

:: [´ë½Ãº¸µå ³»Àå ÄÚµå] ¾Æ·¡ ::DB: ÁÙÀº È­¸é ¼­¹ö, ::HT: ÁÙÀº È­¸é ¸ð¾ç, ::IC: ÁÙÀº ¹ÙÅÁÈ­¸é ¾ÆÀÌÄÜ ±×¸²ÀÔ´Ï´Ù. ½ÇÇàµÇÁö ¾Ê´Â ÁÙÀÌ¸ç À§ DASH_TRY ¿Í ¼­¹ö°¡ ÀÐ¾î °©´Ï´Ù. Á÷Á¢ °íÄ¡Áö ¸¶¼¼¿ä.
::DB:# Dashboard server for dev-one-click-setting-kit.bat. ASCII only (it is embedded in the bat as ::DB: lines).
::DB:# Started by the bat with env DASH_DIR (work folder) and KIT_SELF (full path of the bat).
::DB:$ErrorActionPreference = 'Stop'
::DB:$dir = $env:DASH_DIR
::DB:$bat = $env:KIT_SELF
::DB:$batDir = Split-Path -Parent $bat
::DB:$enc = [Text.Encoding]::GetEncoding(949)
::DB:$script:child = $null
::DB:$script:childLog = $null
::DB:$script:runSeq = 0
::DB:$script:exportProc = $null
::DB:$script:exportRun = 0
::DB:$script:exportFile = Join-Path $dir 'export.json'
::DB:$script:lastPing = Get-Date
::DB:$script:byeAt = $null
::DB:$script:browser = $null
::DB:$script:quit = $false
::DB:$script:listener = $null
::DB:
::DB:function Write-Mark([string]$name, [string]$text) {
::DB:  try { [IO.File]::WriteAllText((Join-Path $dir $name), $text) } catch {}
::DB:}
::DB:
::DB:function Get-FreshPath {
::DB:  $m = [Environment]::ExpandEnvironmentVariables([string][Environment]::GetEnvironmentVariable('Path', 'Machine'))
::DB:  $u = [Environment]::ExpandEnvironmentVariables([string][Environment]::GetEnvironmentVariable('Path', 'User'))
::DB:  $all = New-Object System.Collections.ArrayList
::DB:  foreach ($part in (($m + ';' + $u + ';' + $env:Path) -split ';')) {
::DB:    if ($part -and (-not $all.Contains($part))) { [void]$all.Add($part) }
::DB:  }
::DB:  return ($all -join ';')
::DB:}
::DB:
::DB:function Find-Browser {
::DB:  $c = @(
::DB:    ($env:ProgramFiles + '\Microsoft\Edge\Application\msedge.exe'),
::DB:    (${env:ProgramFiles(x86)} + '\Microsoft\Edge\Application\msedge.exe'),
::DB:    ($env:LOCALAPPDATA + '\Microsoft\Edge\Application\msedge.exe'),
::DB:    ($env:ProgramFiles + '\Google\Chrome\Application\chrome.exe'),
::DB:    (${env:ProgramFiles(x86)} + '\Google\Chrome\Application\chrome.exe'),
::DB:    ($env:LOCALAPPDATA + '\Google\Chrome\Application\chrome.exe')
::DB:  )
::DB:  foreach ($p in $c) { if ($p -and (Test-Path -LiteralPath $p)) { return $p } }
::DB:  return $null
::DB:}
::DB:
::DB:function Find-Winget {
::DB:  $g = Get-Command winget -ErrorAction SilentlyContinue
::DB:  if ($g) { return $g.Source }
::DB:  $p = $env:LOCALAPPDATA + '\Microsoft\WindowsApps\winget.exe'
::DB:  if (Test-Path -LiteralPath $p) { return $p }
::DB:  return $null
::DB:}
::DB:
::DB:function Test-Admin {
::DB:  return ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
::DB:}
::DB:
::DB:function Child-Running { return ($script:child -ne $null -and -not $script:child.HasExited) }
::DB:
::DB:function To-Json($o) { return (ConvertTo-Json -InputObject $o -Compress -Depth 6) }
::DB:
::DB:function Send-Reply($ctx, [string]$body, [string]$type, [int]$code, [string]$csp) {
::DB:  $b = [Text.Encoding]::UTF8.GetBytes($body)
::DB:  $r = $ctx.Response
::DB:  $r.StatusCode = $code
::DB:  $r.ContentType = $type + '; charset=utf-8'
::DB:  $r.Headers.Add('Cache-Control', 'no-store')
::DB:  $r.Headers.Add('X-Content-Type-Options', 'nosniff')
::DB:  if ($csp) { $r.Headers.Add('Content-Security-Policy', $csp) }
::DB:  $r.ContentLength64 = $b.Length
::DB:  $r.OutputStream.Write($b, 0, $b.Length)
::DB:  $r.OutputStream.Close()
::DB:}
::DB:
::DB:function Read-Body($req) {
::DB:  $sr = New-Object IO.StreamReader($req.InputStream, [Text.Encoding]::UTF8)
::DB:  $t = $sr.ReadToEnd()
::DB:  if ($t) { return (ConvertFrom-Json -InputObject $t) }
::DB:  return $null
::DB:}
::DB:
::DB:function Read-Log([long]$from) {
::DB:  $text = ''
::DB:  $off = $from
::DB:  $running = Child-Running
::DB:  if ($script:childLog -and (Test-Path -LiteralPath $script:childLog)) {
::DB:    $fs = New-Object IO.FileStream($script:childLog, [IO.FileMode]::Open, [IO.FileAccess]::Read, [IO.FileShare]::ReadWrite)
::DB:    try {
::DB:      if ($from -lt $fs.Length) {
::DB:        [void]$fs.Seek($from, [IO.SeekOrigin]::Begin)
::DB:        $n = [int]($fs.Length - $from)
::DB:        $buf = New-Object byte[] $n
::DB:        $read = $fs.Read($buf, 0, $n)
::DB:        $end = $read
::DB:        if ($running -and $read -gt 0) { $end = [Array]::LastIndexOf($buf, [byte]10, $read - 1) + 1 }
::DB:        if ($end -gt 0) { $text = $enc.GetString($buf, 0, $end); $off = $from + $end }
::DB:      }
::DB:    } finally { $fs.Close() }
::DB:  }
::DB:  $rc = $null
::DB:  if ($script:child -ne $null -and $script:child.HasExited) { $rc = $script:child.ExitCode }
::DB:  return @{ off = $off; text = $text; running = $running; rc = $rc }
::DB:}
::DB:
::DB:function Start-Run([string]$act, [string]$upg) {
::DB:  if (Child-Running) { return $false }
::DB:  $env:Path = Get-FreshPath
::DB:  $script:runSeq++
::DB:  $script:childLog = Join-Path $dir ('run-' + $script:runSeq + '.log')
::DB:  $psi = New-Object System.Diagnostics.ProcessStartInfo
::DB:  $psi.FileName = $env:ComSpec
::DB:  $psi.Arguments = '/c ""' + $bat + '" --gui-run ' + $act + ' ' + $upg + ' >"' + $script:childLog + '" 2>&1"'
::DB:  $psi.UseShellExecute = $false
::DB:  $psi.CreateNoWindow = $true
::DB:  $psi.RedirectStandardInput = $true
::DB:  $psi.WorkingDirectory = $batDir
::DB:  $p = [System.Diagnostics.Process]::Start($psi)
::DB:  $p.StandardInput.Close()
::DB:  $script:child = $p
::DB:  return $true
::DB:}
::DB:
::DB:function Stop-Tree($p) {
::DB:  if ($p -ne $null -and -not $p.HasExited) {
::DB:    try { & "$env:SystemRoot\System32\taskkill.exe" /PID $p.Id /T /F | Out-Null } catch {}
::DB:  }
::DB:}
::DB:
::DB:function Get-Installed {
::DB:  if ($script:exportProc -and $script:exportProc.HasExited -and $script:exportRun -ne $script:runSeq -and -not (Child-Running)) { $script:exportProc = $null }
::DB:  if (-not $script:exportProc) {
::DB:    $script:exportRun = $script:runSeq
::DB:    Remove-Item -LiteralPath $script:exportFile -Force -ErrorAction SilentlyContinue
::DB:    $wg = Find-Winget
::DB:    if (-not $wg) { return @{ ready = $true; ids = @(); fail = $true } }
::DB:    try {
::DB:      $script:exportProc = Start-Process -FilePath $wg -ArgumentList @('export', '-o', ('"' + $script:exportFile + '"'), '--source', 'winget', '--accept-source-agreements') -WindowStyle Hidden -PassThru
::DB:    } catch { return @{ ready = $true; ids = @(); fail = $true } }
::DB:  }
::DB:  if (-not $script:exportProc.HasExited) { return @{ ready = $false } }
::DB:  $ids = @()
::DB:  if (Test-Path -LiteralPath $script:exportFile) {
::DB:    try {
::DB:      $j = ConvertFrom-Json -InputObject (Get-Content -LiteralPath $script:exportFile -Raw)
::DB:      foreach ($s in $j.Sources) { foreach ($p in $s.Packages) { $ids += [string]$p.PackageIdentifier } }
::DB:    } catch {}
::DB:  }
::DB:  $env:Path = Get-FreshPath
::DB:  $flutter = [bool](Get-Command flutter -ErrorAction SilentlyContinue)
::DB:  $scoop = [bool](Get-Command scoop -ErrorAction SilentlyContinue)
::DB:  return @{ ready = $true; ids = $ids; flutter = $flutter; scoop = $scoop; fail = (@($ids).Count -eq 0 -and $script:exportProc.ExitCode -ne 0) }
::DB:}
::DB:
::DB:function Test-Net {
::DB:  try {
::DB:    $ping = New-Object System.Net.NetworkInformation.Ping
::DB:    $r = $ping.Send('8.8.8.8', 2500)
::DB:    return ($r.Status -eq [System.Net.NetworkInformation.IPStatus]::Success)
::DB:  } catch { return $false }
::DB:}
::DB:
::DB:# desktop shortcut: the icon is stored inside the bat itself as ::IC: lines (base64 of a .ico)
::DB:function Get-ShortcutPath {
::DB:  $n = [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String('6rCc67CcIO2ZmOqyvSDshKTsuZgg64+E7Jqw66+4')) + '.lnk'
::DB:  return (Join-Path ([Environment]::GetFolderPath('Desktop')) $n)
::DB:}
::DB:
::DB:function Test-ShortcutExists {
::DB:  try { return [bool](Test-Path -LiteralPath (Get-ShortcutPath)) } catch { return $false }
::DB:}
::DB:
::DB:function Make-Shortcut {
::DB:  try {
::DB:    $rows = @([IO.File]::ReadAllLines($bat, [Text.Encoding]::GetEncoding(949)) | Where-Object { $_.StartsWith('::IC:') })
::DB:    if ($rows.Count -eq 0) { return 'noicon' }
::DB:    $bytes = [Convert]::FromBase64String((($rows | ForEach-Object { $_.Substring(5) }) -join ''))
::DB:    $icoDir = Join-Path $env:LOCALAPPDATA 'DevOneClickKit'
::DB:    New-Item -ItemType Directory -Path $icoDir -Force | Out-Null
::DB:    $ico = Join-Path $icoDir 'devkit.ico'
::DB:    [IO.File]::WriteAllBytes($ico, $bytes)
::DB:    $lnk = Get-ShortcutPath
::DB:    $sh = (New-Object -ComObject WScript.Shell).CreateShortcut($lnk)
::DB:    $sh.TargetPath = $bat
::DB:    $sh.WorkingDirectory = $batDir
::DB:    $sh.IconLocation = $ico + ',0'
::DB:    $sh.Description = 'Dev One-Click Setting Kit'
::DB:    $sh.Save()
::DB:    if (Test-Path -LiteralPath $lnk) { return '' }
::DB:    return 'save'
::DB:  } catch { return 'fail' }
::DB:}
::DB:
::DB:function Handle-Api($ctx, [string]$path, $req) {
::DB:  $method = $req.HttpMethod
::DB:  if ($path -eq '/api/ping') { $script:lastPing = Get-Date; $script:byeAt = $null; Send-Reply $ctx '{"ok":true}' 'application/json' 200 ''; return }
::DB:  if ($path -eq '/api/bye') { $script:byeAt = Get-Date; Send-Reply $ctx '{"ok":true}' 'application/json' 200 ''; return }
::DB:  if ($path -eq '/api/info') {
::DB:    $free = -1
::DB:    try { $free = [int][math]::Floor((New-Object System.IO.DriveInfo($env:SystemDrive.Substring(0, 1))).AvailableFreeSpace / 1GB) } catch {}
::DB:    $rs = [string]$env:KIT_RESUME
::DB:    if ($rs -notmatch '^(1|2|3|4|easy)\z') { $rs = '' }
::DB:    $ru = [string]$env:KIT_RESUME_UPG
::DB:    if ($ru -notmatch '^(1|2)\z') { $ru = '1' }
::DB:    $o = @{ admin = (Test-Admin); build = [Environment]::OSVersion.Version.Build; freeGB = $free; winget = [bool](Find-Winget); batDir = $batDir; running = (Child-Running); shortcut = (Test-ShortcutExists); resume = $rs; resumeUpg = $ru }
::DB:    Send-Reply $ctx (To-Json $o) 'application/json' 200 ''; return
::DB:  }
::DB:  if ($path -eq '/api/net') { Send-Reply $ctx (To-Json @{ net = (Test-Net) }) 'application/json' 200 ''; return }
::DB:  if ($path -eq '/api/installed') { Send-Reply $ctx (To-Json (Get-Installed)) 'application/json' 200 ''; return }
::DB:  if ($path -eq '/api/log') {
::DB:    $from = 0
::DB:    $q = $req.QueryString['from']
::DB:    if ($q) { $from = [long]$q }
::DB:    Send-Reply $ctx (To-Json (Read-Log $from)) 'application/json' 200 ''; return
::DB:  }
::DB:  if ($method -ne 'POST') { Send-Reply $ctx '{"err":"method"}' 'application/json' 405 ''; return }
::DB:  $body = Read-Body $req
::DB:  if ($path -eq '/api/run') {
::DB:    $act = [string]$body.act
::DB:    $upg = [string]$body.upg
::DB:    if ($act -notmatch '^(1|2|3|4|easy|check)\z') { Send-Reply $ctx '{"err":"act"}' 'application/json' 400 ''; return }
::DB:    if ($upg -notmatch '^(1|2)\z') { $upg = '1' }
::DB:    if (Start-Run $act $upg) { Send-Reply $ctx '{"ok":true}' 'application/json' 200 '' } else { Send-Reply $ctx '{"err":"busy"}' 'application/json' 409 '' }
::DB:    return
::DB:  }
::DB:  if ($path -eq '/api/stop') { Stop-Tree $script:child; Send-Reply $ctx '{"ok":true}' 'application/json' 200 ''; return }
::DB:  if ($path -eq '/api/menu') {
::DB:    $go = [string]$body.go
::DB:    if ($go -notmatch '^(5|6|7|8|V|S|M|D)?\z') { Send-Reply $ctx '{"err":"go"}' 'application/json' 400 ''; return }
::DB:    $mArg = '/k ""' + $bat + '" --menu'
::DB:    if ($go) { $mArg += ' ' + $go }
::DB:    Start-Process -FilePath $env:ComSpec -ArgumentList ($mArg + '"')
::DB:    Send-Reply $ctx '{"ok":true}' 'application/json' 200 ''; return
::DB:  }
::DB:  if ($path -eq '/api/open') {
::DB:    $kind = [string]$body.kind
::DB:    if ($kind -eq 'url') {
::DB:      $u = [string]$body.url
::DB:      if ($u -match '^https://[A-Za-z0-9._~:/?#@!$&+,;=%-]+$') { Start-Process -FilePath $u; Send-Reply $ctx '{"ok":true}' 'application/json' 200 '' }
::DB:      else { Send-Reply $ctx '{"err":"url"}' 'application/json' 400 '' }
::DB:      return
::DB:    }
::DB:    if ($kind -eq 'dir') { Start-Process -FilePath 'explorer.exe' -ArgumentList ('"' + $batDir + '"'); Send-Reply $ctx '{"ok":true}' 'application/json' 200 ''; return }
::DB:    if ($kind -eq 'report') {
::DB:      $f = Get-ChildItem -LiteralPath $batDir -Filter 'install-report-*.txt' -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1
::DB:      if ($f) { Start-Process -FilePath 'notepad.exe' -ArgumentList ('"' + $f.FullName + '"'); Send-Reply $ctx '{"ok":true}' 'application/json' 200 '' }
::DB:      else { Send-Reply $ctx '{"err":"none"}' 'application/json' 404 '' }
::DB:      return
::DB:    }
::DB:    if ($kind -eq 'code') {
::DB:      $env:Path = Get-FreshPath
::DB:      if (Get-Command code -ErrorAction SilentlyContinue) {
::DB:        Start-Process -FilePath $env:ComSpec -ArgumentList '/c start "" code' -WindowStyle Hidden
::DB:        Send-Reply $ctx '{"ok":true}' 'application/json' 200 ''
::DB:      } else { Send-Reply $ctx '{"err":"none"}' 'application/json' 404 '' }
::DB:      return
::DB:    }
::DB:    Send-Reply $ctx '{"err":"kind"}' 'application/json' 400 ''; return
::DB:  }
::DB:  if ($path -eq '/api/elevate') {
::DB:    # keep the chosen plan across the UAC prompt (environment variables do not cross it)
::DB:    $act = [string]$body.act
::DB:    $upg = [string]$body.upg
::DB:    $more = ''
::DB:    if ($act -match '^(1|2|3|4|easy)\z') {
::DB:      if ($upg -notmatch '^(1|2)\z') { $upg = '1' }
::DB:      $more = ' --resume ' + $act + ' ' + $upg
::DB:    }
::DB:    try {
::DB:      Start-Process -FilePath $env:ComSpec -ArgumentList ('/c ""' + $bat + '"' + $more + '"') -Verb RunAs
::DB:      $script:quit = $true
::DB:      Send-Reply $ctx '{"ok":true}' 'application/json' 200 ''
::DB:    } catch { Send-Reply $ctx '{"err":"cancel"}' 'application/json' 200 '' }
::DB:    return
::DB:  }
::DB:  if ($path -eq '/api/shortcut') {
::DB:    $e = Make-Shortcut
::DB:    if ($e) { Send-Reply $ctx (To-Json @{ err = $e }) 'application/json' 500 '' } else { Send-Reply $ctx '{"ok":true}' 'application/json' 200 '' }
::DB:    return
::DB:  }
::DB:  if ($path -eq '/api/quit') { $script:quit = $true; Send-Reply $ctx '{"ok":true}' 'application/json' 200 ''; return }
::DB:  Send-Reply $ctx '{"err":"route"}' 'application/json' 404 ''
::DB:}
::DB:
::DB:function Test-Exit {
::DB:  if (Test-Path -LiteralPath (Join-Path $dir 'abort')) { return $true }
::DB:  if (Child-Running) { return $false }
::DB:  if ($script:quit) { return $true }
::DB:  $now = Get-Date
::DB:  if ($script:byeAt -and (($now - $script:byeAt).TotalSeconds -gt 6)) { return $true }
::DB:  if ($script:browser -and $script:browser.HasExited -and (($now - $script:lastPing).TotalSeconds -gt 15)) { return $true }
::DB:  if (($now - $script:lastPing).TotalSeconds -gt 300) { return $true }
::DB:  return $false
::DB:}
::DB:
::DB:try {
::DB:  $lines = [IO.File]::ReadAllLines($bat, $enc)
::DB:  $page = (($lines | Where-Object { $_.StartsWith('::HT:') } | ForEach-Object { $_.Substring(5) }) -join "`n")
::DB:  if ($page.Length -lt 500) { throw 'page-missing' }
::DB:  $exe = Find-Browser
::DB:  if (-not $exe) { throw 'no-browser' }
::DB:  $rng = [Security.Cryptography.RandomNumberGenerator]::Create()
::DB:  $tb = New-Object byte[] 16
::DB:  $rng.GetBytes($tb)
::DB:  $token = -join ($tb | ForEach-Object { $_.ToString('x2') })
::DB:  $port = 0
::DB:  for ($i = 0; $i -lt 40 -and -not $script:listener; $i++) {
::DB:    $try = Get-Random -Minimum 20000 -Maximum 60000
::DB:    $l = New-Object System.Net.HttpListener
::DB:    $l.Prefixes.Add('http://127.0.0.1:' + $try + '/')
::DB:    try { $l.Start(); $script:listener = $l; $port = $try } catch { $l.Close() }
::DB:  }
::DB:  if (-not $script:listener) { throw 'no-port' }
::DB:  $env:Path = Get-FreshPath
::DB:  $prof = Join-Path $dir 'profile'
::DB:  $argStr = '--app=http://127.0.0.1:' + $port + '/?k=' + $token + ' --user-data-dir="' + $prof + '" --no-first-run --no-default-browser-check --window-size=1200,900'
::DB:  if (Test-Path -LiteralPath (Join-Path $dir 'abort')) { throw 'aborted' }
::DB:  $script:browser = Start-Process -FilePath $exe -ArgumentList $argStr -PassThru
::DB:  Write-Mark 'ready' ([string]$port + ' ' + $token)
::DB:
::DB:  while ($true) {
::DB:    $ar = $script:listener.BeginGetContext($null, $null)
::DB:    $got = $false
::DB:    while (-not $got) {
::DB:      $got = $ar.AsyncWaitHandle.WaitOne(500)
::DB:      if (-not $got -and (Test-Exit)) { break }
::DB:    }
::DB:    if (-not $got) { break }
::DB:    $ctx = $script:listener.EndGetContext($ar)
::DB:    try {
::DB:      $req = $ctx.Request
::DB:      $path = $req.Url.AbsolutePath
::DB:      $okHost = ($req.Headers['Host'] -eq ('127.0.0.1:' + $port))
::DB:      $k = $req.QueryString['k']
::DB:      if (-not $k) { $k = $req.Headers['X-Kit-Token'] }
::DB:      if (-not $okHost -or $k -ne $token) {
::DB:        Send-Reply $ctx '{"err":"auth"}' 'application/json' 403 ''
::DB:      } elseif ($path -eq '/') {
::DB:        $nonce = [Guid]::NewGuid().ToString('N')
::DB:        $html = $page.Replace('__KIT_TOKEN__', $token).Replace('__KIT_NONCE__', $nonce)
::DB:        $csp = "default-src 'none'; script-src 'nonce-" + $nonce + "'; style-src 'unsafe-inline'; img-src data:; connect-src 'self'; base-uri 'none'; form-action 'none'"
::DB:        Send-Reply $ctx $html 'text/html' 200 $csp
::DB:      } elseif ($path.StartsWith('/api/')) {
::DB:        Handle-Api $ctx $path $req
::DB:      } else {
::DB:        Send-Reply $ctx '' 'text/plain' 404 ''
::DB:      }
::DB:    } catch {
::DB:      try { Send-Reply $ctx '{"err":"server"}' 'application/json' 500 '' } catch {}
::DB:    }
::DB:    if ($script:quit -and -not (Child-Running)) { break }
::DB:  }
::DB:} catch {
::DB:  Write-Mark 'fail' ([string]$_.Exception.Message)
::DB:} finally {
::DB:  try { if ($script:listener) { $script:listener.Stop(); $script:listener.Close() } } catch {}
::DB:  try { Stop-Tree $script:child } catch {}
::DB:  try { Stop-Tree $script:browser } catch {}
::DB:  try { Start-Sleep -Milliseconds 800; Remove-Item -LiteralPath $dir -Recurse -Force -ErrorAction SilentlyContinue } catch {}
::DB:}
::HT:<!doctype html>
::HT:<html lang="ko">
::HT:<head>
::HT:<meta charset="utf-8">
::HT:<meta name="viewport" content="width=device-width,initial-scale=1">
::HT:<title>&#xac1c;&#xbc1c; &#xd658;&#xacbd; &#xc124;&#xce58; &#xb3c4;&#xc6b0;&#xbbf8;</title>
::HT:<link rel="icon" href="data:image/svg+xml,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20256%20256%22%3E%3Cdefs%3E%3ClinearGradient%20id%3D%22a%22%20x1%3D%220%22%20y1%3D%220%22%20x2%3D%220%22%20y2%3D%221%22%3E%3Cstop%20offset%3D%220%22%20stop-color%3D%22%231B2D66%22%2F%3E%3Cstop%20offset%3D%221%22%20stop-color%3D%22%230A1330%22%2F%3E%3C%2FlinearGradient%3E%3ClinearGradient%20id%3D%22b%22%20x1%3D%220%22%20y1%3D%220%22%20x2%3D%220%22%20y2%3D%221%22%3E%3Cstop%20offset%3D%220%22%20stop-color%3D%22%235B87FF%22%2F%3E%3Cstop%20offset%3D%221%22%20stop-color%3D%22%232B59FF%22%2F%3E%3C%2FlinearGradient%3E%3C%2Fdefs%3E%3Crect%20x%3D%228%22%20y%3D%228%22%20width%3D%22240%22%20height%3D%22240%22%20rx%3D%2256%22%20fill%3D%22url%28%23a%29%22%2F%3E%3Crect%20x%3D%2252%22%20y%3D%2248%22%20width%3D%22152%22%20height%3D%22152%22%20rx%3D%2238%22%20fill%3D%22url%28%23b%29%22%2F%3E%3Cpath%20d%3D%22M88%20126l30%2030%2050-60%22%20fill%3D%22none%22%20stroke%3D%22%23fff%22%20stroke-width%3D%2222%22%20stroke-linecap%3D%22round%22%20stroke-linejoin%3D%22round%22%2F%3E%3Cpath%20d%3D%22M158%20148v56l15-13%2011%2025%2012-6-11-24h19z%22%20fill%3D%22%23fff%22%20stroke%3D%22%230E1A38%22%20stroke-width%3D%228%22%20stroke-linejoin%3D%22round%22%20paint-order%3D%22stroke%22%2F%3E%3C%2Fsvg%3E">
::HT:<style>
::HT::root{--bg:#F2F4FA;--surf:#fff;--ink:#0E1A38;--ink2:#46527A;--ink3:#5F6A8C;--pri:#2B59FF;--pri-d:#1E45D6;--pri-t:#EAF0FF;--pri-l:#C9D6FF;--line:#E3E7F1;--line2:#D2D8E8;--ok:#0F7A55;--okbg:#E2F5EC;--warn:#8A5200;--warnbg:#FFF3D3;--warnln:#F0D9A0;--bad:#B42318;--badbg:#FEECEA;--badln:#F5C2BD;--r1:12px;--r2:18px;--r3:26px;--sh1:0 1px 2px rgba(14,26,56,.05),0 0 0 1px rgba(14,26,56,.05);--sh2:0 16px 32px -16px rgba(14,26,56,.26),0 2px 6px rgba(14,26,56,.06),0 0 0 1px rgba(14,26,56,.05);--font:'Segoe UI Variable Text','Segoe UI','Malgun Gothic',system-ui,sans-serif;--disp:'Segoe UI Variable Display','Segoe UI','Malgun Gothic',system-ui,sans-serif}
::HT:*{box-sizing:border-box;scrollbar-width:thin;scrollbar-color:#C3CBE0 transparent}
::HT:html{background:var(--bg)}
::HT:html,body{margin:0;padding:0}
::HT:body{font-family:var(--font);background:linear-gradient(#FBFCFF,var(--bg) 440px) no-repeat,var(--bg);color:var(--ink);font-size:16px;line-height:1.6;-webkit-font-smoothing:antialiased;min-height:100vh;word-break:keep-all;overflow-wrap:break-word}
::HT:[hidden]{display:none!important}
::HT:button{font-family:inherit;cursor:pointer}
::HT:a{color:var(--pri)}
::HT:::selection{background:#CFDBFF}
::HT::focus-visible{outline:3px solid rgba(43,89,255,.4);outline-offset:2px}
::HT:.ic{width:1em;height:1em;flex:none;fill:none;stroke:currentColor;stroke-width:2;stroke-linecap:round;stroke-linejoin:round}
::HT:.dot{display:inline-block;flex:none;width:8px;height:8px;border-radius:50%;background:#AEB8D3}
::HT:.dot.ok{background:#1BA672}
::HT:.dot.warn{background:#E39B14}
::HT:.dot.bad{background:#D6372B}
::HT:.top{position:sticky;top:0;z-index:8;height:60px;display:flex;align-items:center;justify-content:space-between;padding:0 28px;background:rgba(255,255,255,.82);-webkit-backdrop-filter:saturate(1.5) blur(14px);backdrop-filter:saturate(1.5) blur(14px);border-bottom:1px solid rgba(14,26,56,.07)}
::HT:.brand{display:flex;align-items:center;gap:11px;font-size:15px;font-weight:700;letter-spacing:-.01em}
::HT:.logo{width:32px;height:32px;display:flex;filter:drop-shadow(0 4px 8px rgba(14,26,56,.28))}.logo svg{width:100%;height:100%}
::HT:.tools{display:flex;gap:8px}
::HT:.pill{display:inline-flex;align-items:center;gap:7px;height:38px;padding:0 15px 0 12px;border-radius:999px;background:#fff;color:var(--ink);border:1px solid var(--line2);font-size:14px;font-weight:600;transition:background .15s,border-color .15s}
::HT:.pill .ic{width:17px;height:17px;color:var(--ink3)}
::HT:.pill:hover{background:#F5F7FC;border-color:#B8C1DA}
::HT:main{max-width:1080px;margin:0 auto;padding:38px 32px 120px}
::HT:h1{margin:0;font-family:var(--disp);font-size:36px;line-height:1.22;font-weight:700;letter-spacing:-.03em}
::HT:h2{margin:0;font-size:20px;line-height:1.35;font-weight:700;letter-spacing:-.02em}
::HT:h3{letter-spacing:-.01em}
::HT:.sub{margin:10px 0 0;font-size:17px;line-height:1.6;color:var(--ink2)}
::HT:.sub b{color:var(--pri)}
::HT:.stack{display:flex;flex-direction:column;gap:18px}
::HT:.stack>h2{margin-top:12px;margin-bottom:-6px}
::HT:.stack>div:empty{display:none}
::HT:.grow{flex:1}
::HT:.status{display:flex;align-items:center;flex-wrap:wrap;gap:10px 8px;margin-top:2px}
::HT:.stt{font-size:15px;font-weight:700;margin-right:6px}
::HT:.chip{display:inline-flex;align-items:center;gap:8px;height:32px;padding:0 13px 0 11px;border-radius:999px;background:#fff;border:1px solid var(--line);font-size:14px;font-weight:600;color:var(--ink2)}
::HT:.chip.warn{background:var(--warnbg);border-color:var(--warnln);color:var(--warn)}
::HT:.chip.bad{background:var(--badbg);border-color:var(--badln);color:var(--bad)}
::HT:.note{display:flex;gap:14px;align-items:center;border-radius:var(--r1);padding:13px 18px 13px 14px;font-size:15px;line-height:1.55;border:1px solid}
::HT:.note .ni{flex:none;width:30px;height:30px;border-radius:50%;display:flex;align-items:center;justify-content:center;font-style:normal}
::HT:.note .ni .ic{width:17px;height:17px}
::HT:.note .nt{flex:1;min-width:0}
::HT:.note.warn{background:#FFF9E8;border-color:var(--warnln);color:#4B2F00}
::HT:.note.warn .ni{background:#FFE6A3;color:var(--warn)}
::HT:.note.bad{background:#FFF7F6;border-color:var(--badln);color:#6B1410}
::HT:.note.bad .ni{background:#FBD3CF;color:var(--bad)}
::HT:.note.info{background:#F3F6FF;border-color:#D3DEFF;color:#1D2F6B}
::HT:.note.info .ni{background:#DCE6FF;color:var(--pri-d)}
::HT:.band{position:relative;overflow:hidden;border-radius:var(--r3);padding:36px 38px;color:#fff;display:grid;grid-template-columns:minmax(0,1fr) 320px;gap:36px;align-items:center;background:radial-gradient(880px 340px at 94% -12%,rgba(86,132,255,.55),transparent 62%),radial-gradient(560px 300px at 0% 125%,rgba(126,96,255,.3),transparent 62%),linear-gradient(160deg,#10204A,#0A1330);box-shadow:0 34px 56px -30px rgba(11,21,48,.75),inset 0 0 0 1px rgba(255,255,255,.06)}
::HT:.band::before{content:"";position:absolute;inset:0;background-image:radial-gradient(rgba(255,255,255,.16) 1.1px,transparent 1.7px);background-size:22px 22px;-webkit-mask-image:linear-gradient(100deg,#000 0%,transparent 58%);mask-image:linear-gradient(100deg,#000 0%,transparent 58%);pointer-events:none}
::HT:.band>*{position:relative}
::HT:.badge-rec{display:inline-flex;align-items:center;gap:7px;height:30px;padding:0 14px 0 11px;border-radius:999px;background:rgba(255,255,255,.1);border:1px solid rgba(255,255,255,.16);color:#C9D7FF;font-size:13.5px;font-weight:700}
::HT:.badge-rec .ic{width:15px;height:15px;fill:#C9D7FF;stroke:#C9D7FF;stroke-width:1.5}
::HT:.band .t{margin-top:16px;font-family:var(--disp);font-size:32px;line-height:1.25;font-weight:700;letter-spacing:-.03em}
::HT:.band .d{margin-top:8px;font-size:16.5px;color:#C5D0F0}
::HT:.ticks{list-style:none;margin:0;padding:16px 4px 0;border-top:1px solid rgba(255,255,255,.12);display:flex;flex-direction:column;gap:9px;font-size:14.5px;color:#E3EAFF}
::HT:.ticks li{display:flex;align-items:center;gap:8px}
::HT:.ticks .ic{width:16px;height:16px;color:#6FE0B0;stroke-width:2.6}
::HT:.kit{display:flex;flex-wrap:wrap;gap:8px;margin-top:24px}
::HT:.kit-i{display:inline-flex;align-items:center;gap:8px;height:32px;padding:0 13px 0 4px;border-radius:999px;background:rgba(255,255,255,.08);border:1px solid rgba(255,255,255,.13);font-size:14px;font-weight:600;color:#fff}
::HT:.kit-i i{width:24px;height:24px;border-radius:50%;background:rgba(255,255,255,.16);display:flex;align-items:center;justify-content:center;font-style:normal;font-size:12.5px;font-weight:700;color:#DCE5FF}
::HT:.band .act{display:flex;flex-direction:column;gap:16px;align-self:stretch;justify-content:center}
::HT:.mini{list-style:none;margin:0;padding:0;display:flex;align-items:center;justify-content:center;font-size:13.5px;color:#AFBDE6}
::HT:.mini li{display:flex;align-items:center}
::HT:.mini li+li::before{content:"";width:18px;height:1px;background:rgba(255,255,255,.3);margin:0 9px}
::HT:.btn{display:inline-flex;align-items:center;justify-content:center;gap:9px;height:48px;padding:0 22px;border-radius:14px;font-size:16px;font-weight:700;letter-spacing:-.005em;border:1px solid transparent;transition:background .15s,border-color .15s,color .15s,box-shadow .15s}
::HT:.btn .ic{width:18px;height:18px}
::HT:.btn.big{height:66px;font-size:20px;border-radius:18px;padding:0 26px}
::HT:.btn.big .ic{width:22px;height:22px;stroke-width:2.4}
::HT:.btn.sm{height:38px;padding:0 16px;font-size:14px;border-radius:11px}
::HT:.btn.pri{color:#fff;background:linear-gradient(180deg,#4B7AFF,#2B59FF);box-shadow:0 10px 22px -8px rgba(43,89,255,.75),inset 0 1px 0 rgba(255,255,255,.28)}
::HT:.btn.pri:hover{background:linear-gradient(180deg,#3F6FFA,#224FF0);box-shadow:0 12px 26px -8px rgba(43,89,255,.85),inset 0 1px 0 rgba(255,255,255,.28)}
::HT:.btn.pri:active{transform:translateY(1px)}
::HT:.btn.soft{background:var(--pri-t);color:var(--pri-d)}
::HT:.btn.soft:hover{background:var(--pri);color:#fff}
::HT:.btn.ghost{background:#fff;color:var(--ink);border-color:var(--line2);font-weight:600}
::HT:.btn.ghost .ic{color:var(--ink3)}
::HT:.btn.ghost:hover{background:#F5F7FC;border-color:#B8C1DA}
::HT:.btn[disabled]{opacity:.5;cursor:not-allowed}
::HT:.sech{display:flex;align-items:baseline;gap:14px;flex-wrap:wrap;margin-top:14px}
::HT:.sech .m{font-size:15px;color:var(--ink3)}
::HT:.cards{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:16px}
::HT:.card{background:var(--surf);border-radius:var(--r2);padding:22px 20px 20px;display:flex;flex-direction:column;gap:14px;box-shadow:var(--sh1);transition:box-shadow .2s}
::HT:.card:hover{box-shadow:var(--sh2)}
::HT:.card .ch{display:flex;align-items:flex-start;justify-content:space-between;gap:8px}
::HT:.card .ln{display:flex;align-items:center;gap:8px}
::HT:.card .lv{display:block;font-family:var(--disp);font-size:23px;line-height:1.25;font-weight:700;letter-spacing:-.025em}
::HT:.card .who{display:block;margin-top:2px;font-size:14px;color:var(--ink3)}
::HT:.card .st{flex:none;font-size:12.5px;font-weight:700;color:var(--pri-d);background:var(--pri-t);border-radius:999px;padding:1px 9px}
::HT:.card .cn{flex:none;font-size:14px;font-weight:600;color:var(--ink2);white-space:nowrap}
::HT:.card .cn b{font-family:var(--disp);font-size:30px;line-height:1;color:var(--ink);letter-spacing:-.03em;font-variant-numeric:tabular-nums;margin-right:2px}
::HT:.pips{display:grid;grid-template-columns:repeat(19,1fr);gap:3px}
::HT:.pips i{height:6px;border-radius:3px;background:#E4E8F3}
::HT:.pips i.on{background:var(--pri)}
::HT:.stats{display:flex;align-items:center;flex-wrap:wrap;gap:6px 16px;font-size:14px;color:var(--ink2)}
::HT:.stat{display:inline-flex;align-items:center;gap:6px;font-weight:600}
::HT:.stat .ic{width:16px;height:16px;color:var(--ink3)}
::HT:.card .bl{font-size:15px;color:var(--ink2);min-height:72px}
::HT:.card .have{display:flex;align-items:center;gap:8px;font-size:14px;font-weight:700;color:var(--ok);min-height:22px}
::HT:.card .have.wait{color:var(--ink3);font-weight:500}
::HT:.card .btn{margin-top:auto}
::HT:.peek summary{display:inline-flex;align-items:center;gap:8px;list-style:none;cursor:pointer;font-size:14px;font-weight:600;color:var(--pri-d);border-radius:8px;padding:2px 0}
::HT:.peek summary::-webkit-details-marker{display:none}
::HT:.peek summary::before{content:"";width:7px;height:7px;border-right:2px solid currentColor;border-bottom:2px solid currentColor;transform:rotate(-45deg);transition:transform .15s}
::HT:.peek[open] summary::before{transform:rotate(45deg)}
::HT:.peek .pl{margin:10px 0 2px;padding-left:18px;font-size:13.5px;line-height:1.5;color:var(--ink2);max-height:220px;overflow:auto}
::HT:.peek .pl li{margin-bottom:5px}
::HT:.peek .pl b{color:var(--ink)}
::HT:.tiles{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:14px}
::HT:.tile{display:flex;flex-direction:column;align-items:flex-start;gap:12px;text-align:left;background:var(--surf);border:1px solid var(--line);border-radius:var(--r1);padding:16px 16px 18px;box-shadow:var(--sh1);transition:border-color .15s,box-shadow .2s}
::HT:.tile:hover{border-color:#B8C1DA;box-shadow:var(--sh2)}
::HT:.tile:active{transform:translateY(1px)}
::HT:.tile .ti{flex:none;width:42px;height:42px;border-radius:12px;background:var(--pri-t);color:var(--pri-d);display:flex;align-items:center;justify-content:center;font-style:normal;transition:background .15s,color .15s}
::HT:.tile:hover .ti{background:var(--pri);color:#fff}
::HT:.tile .ti .ic{width:21px;height:21px}
::HT:.tile .tx{display:block;min-width:0;width:100%}
::HT:.tile b{display:block;font-size:16px;letter-spacing:-.01em}
::HT:.tile small{display:block;margin-top:2px;font-size:13.5px;line-height:1.45;color:var(--ink3)}
::HT:.more{display:flex;align-items:center;gap:10px 12px;flex-wrap:wrap;border-top:1px solid var(--line);padding-top:22px;margin-top:10px}
::HT:.more>b{font-size:15px;margin-right:4px}
::HT:.more .small{flex-basis:100%;font-size:14px;color:var(--ink3)}
::HT:.fold>summary{list-style:none;cursor:pointer;display:flex;align-items:center;justify-content:space-between;gap:14px;padding:16px 22px;background:var(--surf);border:1px solid var(--line);border-radius:var(--r2);box-shadow:var(--sh1)}
::HT:.fold>summary:hover{border-color:#B8C1DA}
::HT:.fold>summary::-webkit-details-marker{display:none}
::HT:.fold>summary::after{content:"";flex:none;width:9px;height:9px;border-right:2px solid var(--ink3);border-bottom:2px solid var(--ink3);transform:rotate(45deg);transition:transform .15s}
::HT:.fold[open]>summary::after{transform:rotate(-135deg)}
::HT:.fold>summary b{display:block;font-size:17px}
::HT:.fold>summary small{display:block;font-size:14px;color:var(--ink3)}
::HT:.fold>.stack{padding-top:8px}
::HT:#s-home .more{border-top:0;padding-top:0;margin-top:-4px}
::HT:.danger{display:flex;align-items:center;gap:10px 14px;flex-wrap:wrap;border-top:1px solid var(--line);padding-top:18px;font-size:14px;color:var(--ink3)}
::HT:.danger .btn,.danger .btn .ic{color:var(--bad)}
::HT:.danger .btn{border-color:var(--badln)}
::HT:.danger .btn:hover{background:#FFF7F6;border-color:var(--bad)}
::HT:.how{list-style:none;margin:0;padding:0;counter-reset:how;display:flex;flex-direction:column;gap:10px}
::HT:.how li{counter-increment:how;position:relative;background:#fff;border-radius:var(--r2);box-shadow:var(--sh1);padding:18px 22px 18px 70px}
::HT:.how li::before{content:counter(how);position:absolute;left:22px;top:18px;width:32px;height:32px;border-radius:50%;background:var(--pri);color:#fff;display:flex;align-items:center;justify-content:center;font-weight:700}
::HT:.how b{display:block;font-size:17px}
::HT:.how span{display:block;font-size:15px;color:var(--ink2)}
::HT:.how .next{margin-top:12px}
::HT:.how .say{margin-top:10px;padding:13px 16px;border-radius:var(--r1);background:var(--pri-t);color:var(--ink);font-weight:600;user-select:all}
::HT:.rest{display:flex;align-items:center;justify-content:space-between;gap:14px 20px;flex-wrap:wrap;background:#FFF9E8;border:1px solid var(--warnln);border-radius:var(--r2);padding:18px 22px;color:#4B2F00}
::HT:.rest span{flex:1 1 320px}
::HT:.rest .btn{height:54px;padding:0 28px;font-size:17px;border-radius:16px}
::HT:.steps{display:flex;align-items:center;gap:10px}
::HT:.step{display:flex;align-items:center;gap:8px;font-size:14px;font-weight:600;color:var(--ink3)}
::HT:.step i{box-sizing:border-box;width:26px;height:26px;border-radius:50%;background:#fff;border:1.5px solid var(--line2);display:flex;align-items:center;justify-content:center;font-style:normal;font-weight:700;font-size:13px}
::HT:.step i .ic{width:14px;height:14px;stroke-width:3}
::HT:.step.on{color:var(--ink)}
::HT:.step.on i{background:var(--pri);border-color:var(--pri);color:#fff;box-shadow:0 0 0 4px rgba(43,89,255,.16)}
::HT:.step.did{color:var(--ink2)}
::HT:.step.did i{background:var(--ok);border-color:var(--ok);color:#fff}
::HT:.bar{flex:none;width:36px;height:2px;border-radius:2px;background:var(--line2)}
::HT:.step.did+.bar{background:var(--ok)}
::HT:.list{display:flex;flex-direction:column;background:var(--surf);border-radius:var(--r2);box-shadow:var(--sh1);overflow:hidden}
::HT:.item{display:flex;align-items:center;gap:14px;padding:13px 20px 13px 16px;border-top:1px solid var(--line)}
::HT:.item:first-child{border-top:0}
::HT:.item .n{font-size:16px;font-weight:700;letter-spacing:-.01em}
::HT:.item .d{font-size:14px;color:var(--ink2)}
::HT:.item .tx{flex:1;min-width:0}
::HT:.item .tg{flex:none;font-size:13.5px;font-weight:700;padding:4px 13px;border-radius:999px;background:#EEF1F9;color:var(--ink3)}
::HT:.ico{flex:none;width:40px;height:40px;border-radius:12px;background:#EEF1F9;color:var(--ink2);display:flex;align-items:center;justify-content:center;font-size:16px;font-weight:700}
::HT:.ico .ic{width:20px;height:20px;stroke-width:2.4}
::HT:.ico.run{background:var(--pri-t)}
::HT:.ico.done{background:var(--okbg);color:var(--ok)}
::HT:.ico.skip{background:#EEF1F9;color:var(--ink3)}
::HT:.ico.admin{background:var(--warnbg);color:var(--warn)}
::HT:.ico.fail{background:var(--badbg);color:var(--bad)}
::HT:.spin{width:20px;height:20px;border-radius:50%;border:2.5px solid rgba(43,89,255,.2);border-top-color:var(--pri);animation:sp .8s linear infinite}
::HT:@keyframes sp{to{transform:rotate(360deg)}}
::HT:.item.run{background:#F5F8FF;box-shadow:inset 3px 0 0 var(--pri)}
::HT:.item.run .tg{background:var(--pri);color:#fff}
::HT:.item.done .tg{background:var(--okbg);color:var(--ok)}
::HT:.item.skip .tg{background:#EEF1F9;color:var(--ink2)}
::HT:.item.admin .tg{background:var(--warnbg);color:var(--warn)}
::HT:.item.fail{background:#FFFAF9}
::HT:.item.fail .tg{background:var(--badbg);color:var(--bad)}
::HT:.opts{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(280px,100%),1fr));gap:14px}
::HT:.opt{display:flex;gap:14px;align-items:flex-start;background:#fff;border:1.5px solid var(--line);border-radius:var(--r2);padding:16px 18px;cursor:pointer;transition:border-color .15s,background .15s,box-shadow .15s}
::HT:.opt:hover{border-color:#B8C1DA}
::HT:.opt.sel{border-color:var(--pri);background:#F7F9FF;box-shadow:0 0 0 4px rgba(43,89,255,.1)}
::HT:.opt input{appearance:none;-webkit-appearance:none;flex:none;width:22px;height:22px;margin:2px 0 0;border-radius:50%;border:2px solid #AEB8D3;background:#fff;display:grid;place-content:center;cursor:pointer;transition:border-color .15s,background .15s}
::HT:.opt input::before{content:"";width:8px;height:8px;border-radius:50%;background:#fff;transform:scale(0);transition:transform .15s}
::HT:.opt input:checked{border-color:var(--pri);background:var(--pri)}
::HT:.opt input:checked::before{transform:scale(1)}
::HT:.opt b{display:flex;align-items:center;gap:8px;font-size:16px}
::HT:.opt span{font-size:14px;color:var(--ink2)}
::HT:.opt b .rec{font-size:12.5px;color:var(--pri-d);background:var(--pri-t);border-radius:999px;padding:1px 9px}
::HT:.facts{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:1px;background:var(--line);border-radius:var(--r2);overflow:hidden;box-shadow:var(--sh1)}
::HT:.fact{display:flex;align-items:center;gap:12px;background:#fff;padding:16px 18px}
::HT:.fact .fi{flex:none;width:38px;height:38px;border-radius:50%;background:var(--pri-t);color:var(--pri-d);display:flex;align-items:center;justify-content:center}
::HT:.fact .fi .ic{width:18px;height:18px}
::HT:.fact small{display:block;font-size:13px;color:var(--ink3)}
::HT:.fact b{font-size:15px;line-height:1.35;display:block}
::HT:.foot{display:flex;gap:12px;justify-content:flex-end;align-items:center;flex-wrap:wrap;margin-top:6px}
::HT:.foot .btn.pri{height:54px;padding:0 30px;font-size:17px;border-radius:16px}
::HT:.prog{background:#fff;border-radius:var(--r2);box-shadow:var(--sh1);padding:22px 26px 24px}
::HT:.mrow{display:flex;justify-content:space-between;align-items:flex-end;gap:12px;margin-bottom:14px}
::HT:#r-pct small{display:block;font-size:14px;font-weight:600;color:var(--ink3)}
::HT:#r-pct b{font-family:var(--disp);font-size:44px;line-height:1.05;font-weight:700;letter-spacing:-.03em;font-variant-numeric:tabular-nums}
::HT:#r-pct b i{font-style:normal;font-size:22px;margin-left:2px;color:var(--ink3)}
::HT:#r-left{font-size:15px;font-weight:600;color:var(--ink2);padding-bottom:6px}
::HT:.meter{height:10px;background:#E6EAF5;border-radius:999px;overflow:hidden}
::HT:.meter>div{position:relative;height:100%;background:linear-gradient(90deg,#2B59FF,#6F95FF);border-radius:999px;transition:width .5s ease;overflow:hidden}
::HT:.meter>div::after{content:"";position:absolute;inset:0;background:linear-gradient(100deg,transparent 30%,rgba(255,255,255,.45) 50%,transparent 70%);animation:sh 1.8s ease-in-out infinite}
::HT:@keyframes sh{from{transform:translateX(-100%)}to{transform:translateX(100%)}}
::HT:.log{background:#0B1226;color:#D6DEF5;border-radius:var(--r1);padding:16px 18px;font-family:Consolas,'Malgun Gothic',monospace;font-size:13px;line-height:1.6;max-height:300px;overflow:auto;white-space:pre-wrap;word-break:break-all}
::HT:.hd{display:flex;align-items:center;gap:22px}
::HT:.seal{flex:none;width:68px;height:68px;border-radius:50%;display:flex;align-items:center;justify-content:center;animation:pop .45s cubic-bezier(.2,.9,.3,1.2) both}
::HT:.seal svg{width:34px;height:34px;fill:none;stroke:#fff;stroke-width:3;stroke-linecap:round;stroke-linejoin:round}
::HT:.seal.ok{background:linear-gradient(145deg,#27C38A,#0F8F62);box-shadow:0 14px 26px -10px rgba(15,143,98,.7),inset 0 1px 0 rgba(255,255,255,.35)}
::HT:.seal.bad{background:linear-gradient(145deg,#F2A93A,#D97A06);box-shadow:0 14px 26px -10px rgba(217,122,6,.65),inset 0 1px 0 rgba(255,255,255,.35)}
::HT:.seal .draw{stroke-dasharray:30;stroke-dashoffset:30;animation:dr .5s .2s ease-out forwards}
::HT:@keyframes dr{to{stroke-dashoffset:0}}
::HT:@keyframes pop{from{transform:scale(.8);opacity:0}to{transform:scale(1);opacity:1}}
::HT:.counts{display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));gap:14px}
::HT:.cnt{background:#fff;border-radius:var(--r2);box-shadow:var(--sh1);padding:18px 22px}
::HT:.cnt small{display:block;font-size:14px;color:var(--ink2)}
::HT:.cnt b{font-family:var(--disp);font-size:38px;line-height:1.2;font-weight:700;letter-spacing:-.03em;font-variant-numeric:tabular-nums}
::HT:.cnt b i{font-style:normal;font-size:18px;margin-left:3px;color:var(--ink3);letter-spacing:0}
::HT:.cnt.ok{background:var(--okbg);box-shadow:none}
::HT:.cnt.ok b,.cnt.ok b i{color:var(--ok)}
::HT:.cnt.bad b{color:var(--bad)}
::HT:.cnt.wn b{color:var(--warn)}
::HT:.next{display:flex;gap:10px;flex-wrap:wrap}
::HT:.next .btn{height:46px;padding:0 16px;font-size:15px}
::HT:.fix{background:#FFFAF9;border:1px solid var(--badln);border-radius:var(--r2);padding:20px 22px}
::HT:.fix h3{display:flex;align-items:center;gap:10px;margin:0 0 4px;font-size:18px;color:var(--bad)}
::HT:.fix h3 .ic{width:22px;height:22px}
::HT:.fix .acts{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(230px,100%),1fr));gap:10px;margin-top:14px}
::HT:.fix .acts button{text-align:left;height:auto;padding:13px 16px;display:flex;flex-direction:column;align-items:flex-start;gap:2px;border-radius:var(--r1)}
::HT:.fix .acts small{font-weight:400;color:var(--ink2);font-size:13.5px}
::HT:.group{background:#fff;border-radius:var(--r2);box-shadow:var(--sh1);padding:18px 22px 20px}
::HT:.group h3{display:flex;align-items:baseline;justify-content:space-between;gap:10px;margin:0 0 12px;font-size:17px}
::HT:.group h3 .gc{font-size:13.5px;font-weight:600;color:var(--ink3)}
::HT:.res{display:grid;grid-template-columns:repeat(auto-fill,minmax(min(270px,100%),1fr));gap:8px 22px}
::HT:.res div{display:flex;gap:10px;align-items:baseline;font-size:15px;min-width:0}
::HT:.res div>span:last-child{min-width:0;overflow-wrap:anywhere}
::HT:.res .o,.res .x{flex:none;min-width:54px;text-align:center;font-size:12.5px;font-weight:700;border-radius:999px;padding:1px 9px}
::HT:.res .o{background:var(--okbg);color:var(--ok)}
::HT:.res .x{background:#EEF1F9;color:var(--ink3)}
::HT:.res small{color:var(--ink3);font-size:13px}
::HT:details.faq{background:#fff;border-radius:var(--r1);box-shadow:var(--sh1);padding:0 20px}
::HT:details.faq summary{display:flex;align-items:center;justify-content:space-between;gap:12px;min-height:56px;font-weight:700;font-size:16px;cursor:pointer;list-style:none}
::HT:details.faq summary::-webkit-details-marker{display:none}
::HT:details.faq summary::after{content:"";flex:none;width:8px;height:8px;border-right:2px solid var(--ink3);border-bottom:2px solid var(--ink3);transform:rotate(45deg);transition:transform .15s;margin-right:4px}
::HT:details.faq[open] summary::after{transform:rotate(-135deg)}
::HT:details.faq p{margin:0;padding:0 0 18px;color:var(--ink2);font-size:15px;line-height:1.7}
::HT:.gloss{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(300px,100%),1fr));gap:14px 28px;background:#fff;border-radius:var(--r2);box-shadow:var(--sh1);padding:20px 24px}
::HT:.gloss div{font-size:15px;color:var(--ink2)}
::HT:.gloss b{display:block;color:var(--ink)}
::HT:#s-confirm>.foot{position:sticky;bottom:0;z-index:4;margin:0 -16px;padding:18px 16px 20px;background:linear-gradient(to top,var(--bg) 64%,rgba(242,244,250,0))}
::HT:.helpfab{position:fixed;left:24px;bottom:22px;z-index:6;display:flex;align-items:center;gap:0;height:46px;padding:0 9px;border-radius:999px;background:#fff;color:var(--ink);border:1px solid var(--line2);box-shadow:var(--sh2);font-size:14.5px;font-weight:700;overflow:hidden;transition:border-color .15s}
::HT:.helpfab span{max-width:0;opacity:0;white-space:nowrap;transition:max-width .22s ease,opacity .18s ease,margin .22s ease}
::HT:.helpfab:hover,.helpfab:focus-visible{border-color:#B8C1DA}
::HT:.helpfab:hover span,.helpfab:focus-visible span{max-width:220px;opacity:1;margin:0 9px}
::HT:.helpfab i{width:28px;height:28px;border-radius:50%;background:var(--ink);color:#fff;display:flex;align-items:center;justify-content:center;font-style:normal;font-size:15px}
::HT:.toast{position:fixed;left:50%;bottom:28px;transform:translateX(-50%);background:var(--ink);color:#fff;padding:13px 24px;border-radius:14px;font-size:15px;font-weight:600;z-index:9;box-shadow:0 18px 36px -12px rgba(14,26,56,.5)}
::HT:@media (max-width:980px){.cards{grid-template-columns:repeat(2,minmax(0,1fr))}.tiles{grid-template-columns:repeat(2,minmax(0,1fr))}.facts{grid-template-columns:repeat(2,minmax(0,1fr))}.band{grid-template-columns:minmax(0,1fr);gap:26px}}
::HT:@media (max-width:760px){main{padding:26px 18px 120px}h1{font-size:28px}.top{padding:0 16px}.band{padding:26px 22px}.band .t{font-size:27px}.helpfab span{display:none}.helpfab{padding:0 9px}.hd{gap:16px}.seal{width:56px;height:56px}.item{flex-wrap:wrap}}
::HT:@media (max-width:560px){.cards{grid-template-columns:minmax(0,1fr)}.tiles{grid-template-columns:minmax(0,1fr)}.tile{flex-direction:row;align-items:center;gap:14px;padding:14px 16px}.pill span{display:none}.pill{padding:0 12px}.note{flex-wrap:wrap}.note .nt{flex:1 1 calc(100% - 50px)}.note .btn{margin-left:44px}.steps{gap:6px}.bar{flex:1 1 0;width:auto;min-width:8px}.step:not(.on){font-size:0}.step:not(.on) i{font-size:13px}.item{row-gap:7px;padding:13px 16px}.item .tx{flex:1 1 calc(100% - 58px)}.item .tg{margin-left:54px}}
::HT:@media (prefers-reduced-motion:reduce){*{animation:none!important;transition:none!important}.seal .draw{stroke-dashoffset:0}}
::HT:</style>
::HT:</head>
::HT:<body>
::HT:<svg width="0" height="0" style="position:absolute" aria-hidden="true" focusable="false"><defs>
::HT:<symbol id="i-check" viewBox="0 0 24 24"><path d="M5 12.5l4.5 4.5L19 7.5"/></symbol>
::HT:<symbol id="i-info" viewBox="0 0 24 24"><circle cx="12" cy="12" r="9"/><path d="M12 11v5"/><path d="M12 7.6h.01"/></symbol>
::HT:<symbol id="i-alert" viewBox="0 0 24 24"><path d="M10.3 4.2L2.6 17.6A2 2 0 0 0 4.3 20.6h15.4a2 2 0 0 0 1.7-3L13.7 4.2a2 2 0 0 0-3.4 0z"/><path d="M12 9.5v4"/><path d="M12 17h.01"/></symbol>
::HT:<symbol id="i-x" viewBox="0 0 24 24"><path d="M6.5 6.5l11 11M17.5 6.5l-11 11"/></symbol>
::HT:<symbol id="i-clock" viewBox="0 0 24 24"><circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/></symbol>
::HT:<symbol id="i-drive" viewBox="0 0 24 24"><path d="M22 12H2"/><path d="M5.5 5.1L2 12v6a2 2 0 0 0 2 2h16a2 2 0 0 0 2-2v-6l-3.5-6.9A2 2 0 0 0 16.7 4H7.3a2 2 0 0 0-1.8 1.1z"/><path d="M6 16h.01"/><path d="M10 16h.01"/></symbol>
::HT:<symbol id="i-wifi" viewBox="0 0 24 24"><path d="M12 20h.01"/><path d="M2 8.8a15 15 0 0 1 20 0"/><path d="M5 12.9a10 10 0 0 1 14 0"/><path d="M8.5 16.4a5 5 0 0 1 7 0"/></symbol>
::HT:<symbol id="i-power" viewBox="0 0 24 24"><path d="M18.4 6.6a9 9 0 1 1-12.8 0"/><path d="M12 2v10"/></symbol>
::HT:<symbol id="i-shield" viewBox="0 0 24 24"><path d="M20 13c0 5-3.5 7.5-7.7 9a1 1 0 0 1-.6 0C7.5 20.5 4 18 4 13V6a1 1 0 0 1 1-1c2 0 4.500-1.200 6.200-2.700a1.200 1.200 0 0 1 1.500 0C14.500 3.800 17 5 19 5a1 1 0 0 1 1 1z"/></symbol>
::HT:<symbol id="i-arrow" viewBox="0 0 24 24"><path d="M5 12h14"/><path d="M12.500 5.500L19 12l-6.500 6.500"/></symbol>
::HT:<symbol id="i-spark" viewBox="0 0 24 24"><path d="M12 3l1.900 5.100L19 10l-5.100 1.900L12 17l-1.900-5.100L5 10l5.100-1.900z"/></symbol>
::HT:<symbol id="i-folder" viewBox="0 0 24 24"><path d="M20 20a2 2 0 0 0 2-2V8a2 2 0 0 0-2-2h-7.900a2 2 0 0 1-1.700-.9l-.8-1.200A2 2 0 0 0 7.900 3H4a2 2 0 0 0-2 2v13a2 2 0 0 0 2 2z"/></symbol>
::HT:<symbol id="i-term" viewBox="0 0 24 24"><path d="M4 17l6-6-6-6"/><path d="M12 19h8"/></symbol>
::HT:<symbol id="i-aa" viewBox="0 0 24 24"><path d="M21 14h-5"/><path d="M16 16v-3.500a2.500 2.500 0 0 1 5 0V16"/><path d="M4.500 13h6"/><path d="M3 16l4.500-9 4.500 9"/></symbol>
::HT:<symbol id="i-help" viewBox="0 0 24 24"><circle cx="12" cy="12" r="9"/><path d="M9.500 9.300a2.600 2.600 0 0 1 5 .9c0 1.800-2.500 2.500-2.500 2.500"/><path d="M12 17h.01"/></symbol>
::HT:<symbol id="i-checklist" viewBox="0 0 24 24"><path d="M9 5H7a2 2 0 0 0-2 2v12a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2V7a2 2 0 0 0-2-2h-2"/><path d="M9 3h6v4H9z"/><path d="M9 14l2 2 4-4"/></symbol>
::HT:<symbol id="i-download" viewBox="0 0 24 24"><path d="M12 3v12"/><path d="M7 11l5 5 5-5"/><path d="M5 20h14"/></symbol>
::HT:<symbol id="i-refresh" viewBox="0 0 24 24"><path d="M20 11a8 8 0 0 0-14.500-4.500L4 8"/><path d="M4 4v4h4"/><path d="M4 13a8 8 0 0 0 14.500 4.500L20 16"/><path d="M20 20v-4h-4"/></symbol>
::HT:<symbol id="i-trash" viewBox="0 0 24 24"><path d="M4 7h16"/><path d="M9 7V4h6v3"/><path d="M6 7l1 13h10l1-13"/><path d="M10 11v5M14 11v5"/></symbol>
::HT:<symbol id="i-phone" viewBox="0 0 24 24"><rect x="7" y="2.500" width="10" height="19" rx="2.500"/><path d="M11 18.500h2"/></symbol>
::HT:<symbol id="i-grid" viewBox="0 0 24 24"><rect x="3.500" y="3.500" width="7" height="7" rx="1.500"/><rect x="13.500" y="3.500" width="7" height="7" rx="1.500"/><rect x="3.500" y="13.500" width="7" height="7" rx="1.500"/><rect x="13.500" y="13.500" width="7" height="7" rx="1.500"/></symbol>
::HT:<symbol id="i-box" viewBox="0 0 24 24"><path d="M12 3l8 4.500v9L12 21l-8-4.500v-9L12 3z"/><path d="M4 7.500l8 4.500 8-4.500"/><path d="M12 12v9"/></symbol>
::HT:<symbol id="i-tag" viewBox="0 0 24 24"><path d="M3.500 3.500h8l9 9-8 8-9-9z"/><circle cx="8" cy="8" r="1.300"/></symbol>
::HT:<symbol id="i-desk" viewBox="0 0 24 24"><rect x="3" y="4" width="18" height="12" rx="2"/><path d="M8 20h8M12 16v4"/></symbol>
::HT:</defs></svg>
::HT:<header class="top">
::HT:  <div class="brand"><div class="logo"><svg viewBox="0 0 256 256" aria-hidden="true"><defs><linearGradient id="lgA" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#1B2D66"/><stop offset="1" stop-color="#0A1330"/></linearGradient><linearGradient id="lgB" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#5B87FF"/><stop offset="1" stop-color="#2B59FF"/></linearGradient></defs><rect x="8" y="8" width="240" height="240" rx="56" fill="url(#lgA)"/><rect x="52" y="48" width="152" height="152" rx="38" fill="url(#lgB)"/><path d="M88 126l30 30 50-60" fill="none" stroke="#fff" stroke-width="22" stroke-linecap="round" stroke-linejoin="round"/><path d="M158 148v56l15-13 11 25 12-6-11-24h19z" fill="#fff" stroke="#0E1A38" stroke-width="8" stroke-linejoin="round" paint-order="stroke"/></svg></div>&#xac1c;&#xbc1c; &#xd658;&#xacbd; &#xc124;&#xce58; &#xb3c4;&#xc6b0;&#xbbf8;</div>
::HT:  <div class="tools"><button class="pill" data-act="zoom"><svg class="ic" aria-hidden="true"><use href="#i-aa"/></svg><span>&#xae00;&#xc790; &#xd06c;&#xac8c;</span></button><button class="pill" data-act="help"><svg class="ic" aria-hidden="true"><use href="#i-help"/></svg><span>&#xb3c4;&#xc6c0;&#xb9d0;</span></button></div>
::HT:</header>
::HT:<main>
::HT:
::HT:<section class="scr stack" id="s-home">
::HT:  <div><h1>&#xbb34;&#xc5c7;&#xbd80;&#xd130; &#xc124;&#xce58;&#xd560;&#xae4c;&#xc694;?</h1><p class="sub">&#xc798; &#xbaa8;&#xb974;&#xaca0;&#xc73c;&#xba74; &#xc544;&#xb798; <b>&#xd070; &#xd30c;&#xb780; &#xbc84;&#xd2bc; &#xd558;&#xb098;</b>&#xb9cc; &#xb204;&#xb974;&#xba74; &#xb3fc;&#xc694;.</p></div>
::HT:  <div class="status" id="status"></div>
::HT:  <div class="band">
::HT:    <div style="min-width:0">
::HT:      <span class="badge-rec"><svg class="ic" aria-hidden="true"><use href="#i-spark"/></svg>&#xcc98;&#xc74c;&#xc774;&#xb77c;&#xba74; &#xc5ec;&#xae30;&#xc608;&#xc694;</span>
::HT:      <div class="t">&#xac00;&#xc7a5; &#xc26c;&#xc6b4; &#xcd94;&#xcc9c; &#xc124;&#xce58;</div>
::HT:      <div class="d">&#xaf2d; &#xd544;&#xc694;&#xd55c; &#xae30;&#xbcf8; &#xd504;&#xb85c;&#xadf8;&#xb7a8; 5&#xac00;&#xc9c0;&#xc640; &#xc124;&#xce58; &#xb3c4;&#xc6b0;&#xbbf8;(scoop)&#xb97c; &#xd55c; &#xbc88;&#xc5d0; &#xc124;&#xce58;&#xd574;&#xc694;.</div>
::HT:      <div class="kit" id="kit"></div>
::HT:    </div>
::HT:    <div class="act">
::HT:      <button class="btn pri big" data-act="pick" data-k="easy">&#xc774;&#xac78;&#xb85c; &#xc2dc;&#xc791;&#xd558;&#xae30;<svg class="ic" aria-hidden="true"><use href="#i-arrow"/></svg></button>
::HT:      <ol class="mini"><li>&#xace0;&#xb974;&#xae30;</li><li>&#xd655;&#xc778;</li><li>&#xc124;&#xce58;</li><li>&#xb05d;</li></ol>
::HT:      <ul class="ticks">
::HT:        <li><svg class="ic" aria-hidden="true"><use href="#i-check"/></svg>&#xc124;&#xce58; &#xc804;&#xc5d0; &#xd55c; &#xbc88; &#xb354; &#xbb3c;&#xc5b4;&#xbd10;&#xc694;</li>
::HT:        <li><svg class="ic" aria-hidden="true"><use href="#i-check"/></svg>&#xc774;&#xbbf8; &#xc788;&#xb294; &#xac74; &#xac74;&#xb108;&#xb6f0;&#xc5b4;&#xc694;</li>
::HT:        <li><svg class="ic" aria-hidden="true"><use href="#i-check"/></svg>&#xb05d;&#xb098;&#xba74; &#xacb0;&#xacfc;&#xb97c; &#xc54c;&#xb824;&#xc918;&#xc694;</li>
::HT:      </ul>
::HT:    </div>
::HT:  </div>
::HT:  <div id="notes" class="stack"></div>
::HT:  <details class="fold" id="fold">
::HT:    <summary><span><b>&#xb2e4;&#xb978; &#xbc29;&#xbc95;&#xc73c;&#xb85c; &#xc124;&#xce58;&#xd558;&#xae30;</b><small>&#xb354; &#xb9ce;&#xc774; &#xc124;&#xce58;&#xd558;&#xac70;&#xb098;, &#xace8;&#xb77c;&#xc11c; &#xc124;&#xce58;&#xd558;&#xac70;&#xb098;, &#xc9c1;&#xc811; &#xbc1b;&#xace0; &#xc2f6;&#xc744; &#xb54c;&#xb9cc; &#xd3bc;&#xce58;&#xc138;&#xc694;</small></span></summary>
::HT:    <div class="stack">
::HT:      <div class="sech"><h2>&#xb354; &#xb9ce;&#xc774; &#xc124;&#xce58;&#xd558;&#xae30;</h2><span class="m">&#xc624;&#xb978;&#xcabd;&#xc73c;&#xb85c; &#xac08;&#xc218;&#xb85d; &#xb354; &#xb9ce;&#xc774; &#xc124;&#xce58;&#xb3fc;&#xc694;</span></div>
::HT:      <div class="cards" id="cards"></div>
::HT:      <div class="sech"><h2>&#xace8;&#xb77c;&#xc11c; &#xd558;&#xae30;</h2><span class="m">&#xb204;&#xb974;&#xba74; &#xac80;&#xc740; &#xcc3d;&#xc774; &#xc5f4;&#xb824;&#xc694;. &#xadf8; &#xcc3d;&#xc5d0;&#xc11c; &#xbc88;&#xd638;&#xb97c; &#xace0;&#xb974;&#xba74; &#xb3fc;&#xc694;</span></div>
::HT:      <div class="tiles">
::HT:        <button class="tile" data-act="menu" data-go="8"><i class="ti"><svg class="ic" aria-hidden="true"><use href="#i-download"/></svg></i><span class="tx"><b>&#xc9c1;&#xc811; &#xb2e4;&#xc6b4;&#xb85c;&#xb4dc;</b><small>&#xc790;&#xb3d9; &#xc124;&#xce58;&#xac00; &#xc548; &#xb420; &#xb54c; &#xacf5;&#xc2dd; &#xc0ac;&#xc774;&#xd2b8;&#xc5d0;&#xc11c; &#xbc1b;&#xc544;&#xc694;</small></span></button>
::HT:        <button class="tile" data-act="menu" data-go="5"><i class="ti"><svg class="ic" aria-hidden="true"><use href="#i-checklist"/></svg></i><span class="tx"><b>&#xc120;&#xd0dd; &#xc124;&#xce58;</b><small>&#xbaa9;&#xb85d;&#xc5d0;&#xc11c; &#xc6d0;&#xd558;&#xb294; &#xac83;&#xb9cc; &#xace8;&#xb77c;&#xc11c; &#xc124;&#xce58;&#xd574;&#xc694;</small></span></button>
::HT:        <button class="tile" data-act="menu" data-go="M"><i class="ti"><svg class="ic" aria-hidden="true"><use href="#i-phone"/></svg></i><span class="tx"><b>&#xbaa8;&#xbc14;&#xc77c; &#xc571; &#xac1c;&#xbc1c;</b><small>&#xd3f0; &#xc571; &#xb9cc;&#xb4e4;&#xae30; &#xd658;&#xacbd; (Flutter, Android Studio)</small></span></button>
::HT:        <button class="tile" data-act="menu" data-go="D"><i class="ti"><svg class="ic" aria-hidden="true"><use href="#i-grid"/></svg></i><span class="tx"><b>&#xbd84;&#xc57c;&#xbcc4; &#xac1c;&#xbc1c; &#xd658;&#xacbd;</b><small>&#xc6f9; &#xb7; &#xb370;&#xc2a4;&#xd06c;&#xd1b1; &#xb7; &#xc11c;&#xbc84; &#xb7; &#xb9c8;&#xd06c;&#xb2e4;&#xc6b4; &#xbdf0;&#xc5b4;</small></span></button>
::HT:        <button class="tile" data-act="menu" data-go="S"><i class="ti"><svg class="ic" aria-hidden="true"><use href="#i-box"/></svg></i><span class="tx"><b>scoop &#xc124;&#xce58;</b><small>&#xd504;&#xb85c;&#xadf8;&#xb7a8; &#xc124;&#xce58;&#xb97c; &#xb3c4;&#xc640;&#xc8fc;&#xb294; &#xb3c4;&#xad6c;</small></span></button>
::HT:        <button class="tile" data-act="menu" data-go="V"><i class="ti"><svg class="ic" aria-hidden="true"><use href="#i-tag"/></svg></i><span class="tx"><b>&#xbc84;&#xc804; &#xc120;&#xd0dd; &#xc124;&#xce58;</b><small>Python &#xb7; Java &#xb7; Ruby &#xb97c; &#xc6d0;&#xd558;&#xb294; &#xbc84;&#xc804;&#xc73c;&#xb85c;</small></span></button>
::HT:      </div>
::HT:    </div>
::HT:  </details>
::HT:  <div class="sech"><h2>&#xad00;&#xb9ac;</h2><span class="m">&#xc124;&#xce58;&#xd55c; &#xb4a4;&#xc5d0; &#xc4f0;&#xb294; &#xbc84;&#xd2bc;&#xc774;&#xc5d0;&#xc694;</span></div>
::HT:  <div class="more">
::HT:    <button class="btn ghost" data-act="check"><svg class="ic" aria-hidden="true"><use href="#i-checklist"/></svg>&#xc798; &#xae54;&#xb838;&#xb294;&#xc9c0; &#xd655;&#xc778;</button>
::HT:    <button class="btn ghost" data-act="menu" data-go="6"><svg class="ic" aria-hidden="true"><use href="#i-refresh"/></svg>&#xc5c5;&#xb370;&#xc774;&#xd2b8;</button>
::HT:    <button class="btn ghost" data-act="dir"><svg class="ic" aria-hidden="true"><use href="#i-folder"/></svg>&#xc124;&#xce58; &#xae30;&#xb85d; &#xd3f4;&#xb354; &#xc5f4;&#xae30;</button>
::HT:    <button class="btn ghost" data-act="menu"><svg class="ic" aria-hidden="true"><use href="#i-term"/></svg>&#xac80;&#xc740; &#xcc3d; &#xc804;&#xccb4; &#xba54;&#xb274; &#xc5f4;&#xae30;</button>
::HT:  </div>
::HT:  <div class="danger">
::HT:    <button class="btn ghost" data-act="menu" data-go="7"><svg class="ic" aria-hidden="true"><use href="#i-trash"/></svg>&#xc81c;&#xac70;</button>
::HT:    <span>&#xac80;&#xc740; &#xcc3d;&#xc774; &#xc5f4;&#xb824;&#xc694;. &#xc9c0;&#xc6b8; &#xbaa9;&#xb85d;&#xc744; &#xba3c;&#xc800; &#xbcf4;&#xc5ec; &#xc8fc;&#xace0;, &#xc9c1;&#xc811; &#xd655;&#xc778;&#xd574;&#xc57c; &#xc9c0;&#xc6cc;&#xc838;&#xc694;.</span>
::HT:  </div>
::HT:</section>
::HT:
::HT:<section class="scr stack" id="s-confirm" hidden>
::HT:  <div class="steps" id="st-confirm"></div>
::HT:  <div><h1 id="c-title"></h1><p class="sub">&#xc2dc;&#xc791;&#xd558;&#xae30; &#xc804;&#xc5d0; &#xc544;&#xb798; &#xb0b4;&#xc6a9;&#xb9cc; &#xd55c; &#xbc88; &#xd655;&#xc778;&#xd574; &#xc8fc;&#xc138;&#xc694;. &#xb9de;&#xc73c;&#xba74; &#xc624;&#xb978;&#xcabd; &#xc544;&#xb798; &#xd30c;&#xb780; &#xbc84;&#xd2bc;&#xc744; &#xb204;&#xb974;&#xc138;&#xc694;.</p></div>
::HT:  <div id="c-warn" class="stack"></div>
::HT:  <h2 id="c-count"></h2>
::HT:  <div class="list" id="c-list"></div>
::HT:  <h2>&#xc774;&#xbbf8; &#xc124;&#xce58;&#xb41c; &#xd504;&#xb85c;&#xadf8;&#xb7a8;&#xc740; &#xc5b4;&#xb5bb;&#xac8c; &#xd560;&#xae4c;&#xc694;?</h2>
::HT:  <div class="opts" id="c-opts"></div>
::HT:  <div class="facts" id="c-facts"></div>
::HT:  <div class="note info" id="c-pop"></div>
::HT:  <div class="foot"><button class="btn ghost" data-act="home">&#xb4a4;&#xb85c;</button><button class="btn pri" data-act="start">&#xc124;&#xce58; &#xc2dc;&#xc791;<svg class="ic" aria-hidden="true"><use href="#i-arrow"/></svg></button></div>
::HT:</section>
::HT:
::HT:<section class="scr stack" id="s-run" hidden>
::HT:  <div class="steps" id="st-run"></div>
::HT:  <div><h1 id="r-title">&#xc124;&#xce58;&#xd558;&#xace0; &#xc788;&#xc5b4;&#xc694;</h1><p class="sub" id="r-sub">&#xc9c0;&#xae08;&#xc740; &#xd560; &#xc77c;&#xc774; &#xc5c6;&#xc5b4;&#xc694;. &#xae30;&#xb2e4;&#xb9ac;&#xae30;&#xb9cc; &#xd558;&#xba74; &#xb3fc;&#xc694;. &#xcef4;&#xd4e8;&#xd130;&#xb294; &#xb044;&#xc9c0; &#xb9c8;&#xc138;&#xc694;.</p></div>
::HT:  <div class="prog"><div class="mrow"><span id="r-pct"><small>&#xc804;&#xccb4; &#xc9c4;&#xd589;</small><b>0<i>%</i></b></span><span id="r-left"></span></div><div class="meter" id="r-meter" role="progressbar" aria-valuemin="0" aria-valuemax="100" aria-valuenow="0"><div id="r-bar" style="width:0%"></div></div></div>
::HT:  <div class="list" id="r-list"></div>
::HT:  <div class="note info"><i class="ni"><svg class="ic" aria-hidden="true"><use href="#i-info"/></svg></i><span class="nt">&#xd654;&#xba74;&#xc774; &#xc7a0;&#xae50; &#xba48;&#xcd98; &#xac83;&#xcc98;&#xb7fc; &#xbcf4;&#xc5ec;&#xb3c4; &#xad1c;&#xcc2e;&#xc544;&#xc694;. &#xc704; &#xc9c4;&#xd589; &#xb9c9;&#xb300;&#xac00; &#xc788;&#xc73c;&#xba74; &#xacc4;&#xc18d; &#xd558;&#xace0; &#xc788;&#xb294; &#xac70;&#xc608;&#xc694;. &#xc708;&#xb3c4;&#xc6b0;&#xac00; &#x201c;&#xc774; &#xc571;&#xc774; &#xb514;&#xbc14;&#xc774;&#xc2a4;&#xb97c; &#xbcc0;&#xacbd;&#xd558;&#xb3c4;&#xb85d; &#xd5c8;&#xc6a9;&#xd558;&#xc2dc;&#xaca0;&#xc2b5;&#xb2c8;&#xae4c;?&#x201d;&#xb77c;&#xace0; &#xbb3c;&#xc73c;&#xba74; [&#xc608;]&#xb97c; &#xb20c;&#xb7ec; &#xc8fc;&#xc138;&#xc694;. &#xc815;&#xc0c1;&#xc801;&#xc778; &#xc548;&#xb0b4;&#xc608;&#xc694;.</span></div>
::HT:  <div class="foot"><span id="r-stopask" hidden>&#xc815;&#xb9d0; &#xadf8;&#xb9cc;&#xd560;&#xae4c;&#xc694;? &#xc774;&#xbbf8; &#xc124;&#xce58;&#xb41c; &#xac83;&#xc740; &#xadf8;&#xb300;&#xb85c; &#xb0a8;&#xc544;&#xc694;.</span><button class="btn ghost" data-act="logtoggle">&#xc790;&#xc138;&#xd55c; &#xae30;&#xb85d; &#xbcf4;&#xae30;</button><button class="btn ghost" data-act="stop" id="r-stop">&#xadf8;&#xb9cc;&#xd558;&#xae30;</button></div>
::HT:  <div class="log" id="r-log" hidden></div>
::HT:</section>
::HT:
::HT:<section class="scr stack" id="s-done" hidden>
::HT:  <div class="steps" id="st-done"></div>
::HT:  <div class="hd"><div class="seal ok" id="d-seal"></div><div><h1 id="d-title"></h1><p class="sub" id="d-sub"></p></div></div>
::HT:  <div id="d-rest"></div>
::HT:  <div class="counts" id="d-counts"></div>
::HT:  <div id="d-fix" class="stack"></div>
::HT:  <div id="d-start" class="stack">
::HT:    <h2>&#xc774;&#xc81c; &#xc774;&#xb807;&#xac8c; &#xd574;&#xbcf4;&#xc138;&#xc694;</h2>
::HT:    <ol class="how">
::HT:      <li><b>AI &#xc571;&#xc744; &#xbc1b;&#xc544;&#xc11c; &#xc5f4;&#xc5b4;&#xc694;</b><span>&#xb458; &#xc911; &#xd558;&#xb098;&#xb9cc; &#xc788;&#xc73c;&#xba74; &#xb3fc;&#xc694;.</span><div class="next"><button class="btn soft" data-act="url" data-u="https://claude.com/ko-kr/download">Claude &#xbc1b;&#xae30;</button><button class="btn soft" data-act="url" data-u="https://cursor.com/ko/download">Cursor &#xbc1b;&#xae30;</button></div></li>
::HT:      <li><b>&#xb85c;&#xadf8;&#xc778;&#xd574;&#xc694;</b><span>&#xc571;&#xc774; &#xc548;&#xb0b4;&#xd558;&#xb294; &#xb300;&#xb85c; &#xacc4;&#xc815;&#xc744; &#xb9cc;&#xb4e4;&#xac70;&#xb098; &#xb85c;&#xadf8;&#xc778;&#xd574;&#xc694;. &#xb3c8;&#xc744; &#xb0b4;&#xb77c;&#xb294; &#xd654;&#xba74;&#xc774; &#xb098;&#xc624;&#xba74; &#xc694;&#xae08;&#xc744; &#xba3c;&#xc800; &#xd655;&#xc778;&#xd558;&#xc138;&#xc694;.</span></li>
::HT:      <li><b>&#xc774; &#xbb38;&#xc7a5;&#xc744; &#xbd99;&#xc5ec; &#xb123;&#xc5b4;&#xc694;</b><span class="say" id="say">&#xac04;&#xb2e8;&#xd55c; &#xba54;&#xbaa8; &#xc571;&#xc744; HTML &#xd30c;&#xc77c; &#xd558;&#xb098;&#xb85c; &#xb9cc;&#xb4e4;&#xc5b4; &#xc918;. &#xc800;&#xc7a5;&#xd558;&#xace0; &#xc5ec;&#xb294; &#xbc29;&#xbc95;&#xb3c4; &#xc544;&#xc8fc; &#xc27d;&#xac8c; &#xc54c;&#xb824; &#xc918;.</span><div class="next"><button class="btn soft" data-act="say">&#xbb38;&#xc7a5; &#xbcf5;&#xc0ac;</button></div></li>
::HT:    </ol>
::HT:  </div>
::HT:  <div class="next" id="d-next"></div>
::HT:  <div class="note info"><i class="ni"><svg class="ic" aria-hidden="true"><use href="#i-info"/></svg></i><span class="nt">&#xbc29;&#xae08; &#xc124;&#xce58;&#xd55c; &#xd504;&#xb85c;&#xadf8;&#xb7a8;&#xc740; &#xc0c8;&#xb85c; &#xc5f0; &#xcc3d;&#xc5d0;&#xc11c; &#xc798; &#xbcf4;&#xc5ec;&#xc694;. &#xc774;&#xbbf8; &#xc5f4;&#xb824; &#xc788;&#xb358; &#xd130;&#xbbf8;&#xb110; &#xcc3d;&#xc740; &#xb2eb;&#xc558;&#xb2e4;&#xac00; &#xb2e4;&#xc2dc; &#xc5f4;&#xc5b4; &#xc8fc;&#xc138;&#xc694;.</span></div>
::HT:  <div class="list" id="d-list"></div>
::HT:</section>
::HT:
::HT:<section class="scr stack" id="s-check" hidden>
::HT:  <div><h1>&#xc798; &#xae54;&#xb838;&#xb294;&#xc9c0; &#xd655;&#xc778;</h1><p class="sub" id="k-sub">&#xcef4;&#xd4e8;&#xd130;&#xb97c; &#xc0b4;&#xd3b4;&#xbcf4;&#xb294; &#xc911;&#xc774;&#xc5d0;&#xc694;. &#xc7a0;&#xae50;&#xb9cc; &#xae30;&#xb2e4;&#xb824; &#xc8fc;&#xc138;&#xc694;.</p></div>
::HT:  <div id="k-out" class="stack"></div>
::HT:  <div class="foot"><button class="btn ghost" data-act="home">&#xcc98;&#xc74c; &#xd654;&#xba74;&#xc73c;&#xb85c;</button><button class="btn pri" data-act="check">&#xb2e4;&#xc2dc; &#xd655;&#xc778;</button></div>
::HT:</section>
::HT:
::HT:<section class="scr stack" id="s-help" hidden>
::HT:  <div><h1>&#xb3c4;&#xc6c0;&#xc774; &#xd544;&#xc694;&#xd558;&#xc138;&#xc694;?</h1><p class="sub">&#xc790;&#xc8fc; &#xb9c9;&#xd788;&#xb294; &#xacf3;&#xc744; &#xbaa8;&#xc558;&#xc5b4;&#xc694;. &#xb20c;&#xb7ec;&#xc11c; &#xd3bc;&#xccd0; &#xbcf4;&#xc138;&#xc694;.</p></div>
::HT:  <details class="faq"><summary>&#xd654;&#xba74;&#xc774; &#xba48;&#xcd98; &#xac83; &#xac19;&#xc544;&#xc694;</summary><p>&#xd504;&#xb85c;&#xadf8;&#xb7a8;&#xc744; &#xb0b4;&#xb824;&#xbc1b;&#xb294; &#xb3d9;&#xc548;&#xc5d0;&#xb294; &#xba87; &#xbd84;&#xc529; &#xc870;&#xc6a9;&#xd560; &#xc218; &#xc788;&#xc5b4;&#xc694;. &#xc9c4;&#xd589; &#xb9c9;&#xb300;&#xac00; &#xbcf4;&#xc774;&#xba74; &#xacc4;&#xc18d; &#xd558;&#xace0; &#xc788;&#xb294; &#xac70;&#xc608;&#xc694;. &#xd55c;&#xcc38; &#xc9c0;&#xb098;&#xb3c4; &#xadf8;&#xb300;&#xb85c;&#xba74; [&#xadf8;&#xb9cc;&#xd558;&#xae30;]&#xb97c; &#xb204;&#xb974;&#xace0; &#xb2e4;&#xc2dc; &#xc2dc;&#xb3c4;&#xd574; &#xc8fc;&#xc138;&#xc694;.</p></details>
::HT:  <details class="faq"><summary>&#x201c;&#xd5c8;&#xc6a9;&#xd558;&#xc2dc;&#xaca0;&#xc2b5;&#xb2c8;&#xae4c;?&#x201d; &#xcc3d;&#xc774; &#xb5a0;&#xc694;</summary><p>&#xc708;&#xb3c4;&#xc6b0;&#xac00; &#xd5c8;&#xb77d;&#xc744; &#xbb3c;&#xc5b4;&#xbcf4;&#xb294; &#xcc3d;&#xc774;&#xc5d0;&#xc694;. &#xc124;&#xce58; &#xd504;&#xb85c;&#xadf8;&#xb7a8;&#xc774; &#xaf2d; &#xd544;&#xc694;&#xd55c; &#xc77c;&#xc744; &#xd558;&#xb824;&#xb294; &#xac83;&#xc774;&#xb2c8; [&#xc608;]&#xb97c; &#xb204;&#xb974;&#xba74; &#xb3fc;&#xc694;. &#xc774; &#xb3c4;&#xc6b0;&#xbbf8;&#xb294; &#xadf8; &#xcc3d;&#xc744; &#xb300;&#xc2e0; &#xb20c;&#xb7ec; &#xc8fc;&#xc9c0; &#xbabb;&#xd574;&#xc694;(Windows &#xbcf4;&#xc548; &#xaddc;&#xce59;). &#xd5c8;&#xb77d; &#xcc3d;&#xc774; &#xaf2d; &#xb5a0;&#xc57c; &#xd558;&#xb294; &#xd504;&#xb85c;&#xadf8;&#xb7a8;(Node.js, Java, Go &#xb4f1;)&#xc740; &#xad00;&#xb9ac;&#xc790; &#xad8c;&#xd55c;&#xc774; &#xc544;&#xb2c8;&#xba74; &#xac74;&#xb108;&#xb6f0;&#xace0;, &#xb05d; &#xd654;&#xba74;&#xc758; [&#xb9c8;&#xc800; &#xc124;&#xce58;&#xd558;&#xae30;]&#xb85c; &#xc774;&#xc5b4;&#xc11c; &#xc124;&#xce58;&#xd560; &#xc218; &#xc788;&#xc5b4;&#xc694;.</p></details>
::HT:  <details class="faq"><summary>&#xc124;&#xce58;&#xd558;&#xc9c0; &#xbabb;&#xd55c; &#xac8c; &#xc788;&#xc5b4;&#xc694;</summary><p>&#xb05d; &#xd654;&#xba74;&#xc758; [&#xb9c8;&#xc800; &#xc124;&#xce58;&#xd558;&#xae30;]&#xb97c; &#xb20c;&#xb7ec; &#xbcf4;&#xc138;&#xc694;. &#xc774;&#xbbf8; &#xc124;&#xce58;&#xb41c; &#xac83;&#xc740; &#xac74;&#xb108;&#xb6f0;&#xb2c8; &#xb2e4;&#xc2dc; &#xd574;&#xb3c4; &#xc548;&#xc804;&#xd574;&#xc694;. &#xadf8;&#xb798;&#xb3c4; &#xc548; &#xb418;&#xba74; [&#xc9c1;&#xc811; &#xbc1b;&#xae30;]&#xb098; [&#xb3c4;&#xc6c0; &#xc694;&#xccad; &#xae00; &#xbcf5;&#xc0ac;]&#xb97c; &#xc4f0;&#xc138;&#xc694;.</p></details>
::HT:  <details class="faq"><summary>&#xc124;&#xce58; &#xc911;&#xc5d0; &#xcef4;&#xd4e8;&#xd130;&#xb97c; &#xaebc;&#xb3c4; &#xb418;&#xb098;&#xc694;?</summary><p>&#xb044;&#xc9c0; &#xb9c8;&#xc138;&#xc694;. &#xc911;&#xac04;&#xc5d0; &#xaebc;&#xc84c;&#xb2e4;&#xba74; &#xb2e4;&#xc2dc; &#xc5f4;&#xc5b4;&#xc11c; &#xac19;&#xc740; &#xc124;&#xce58;&#xb97c; &#xd574;&#xb3c4; &#xb3fc;&#xc694;. &#xc774;&#xbbf8; &#xc124;&#xce58;&#xb41c; &#xac83;&#xc740; &#xac74;&#xb108;&#xb6f0;&#xc5b4;&#xc694;.</p></details>
::HT:  <details class="faq"><summary>&#xb098;&#xc911;&#xc5d0; &#xc9c0;&#xc6b0;&#xace0; &#xc2f6;&#xc5b4;&#xc694;</summary><p>&#xcc98;&#xc74c; &#xd654;&#xba74; &#xb9e8; &#xc544;&#xb798;&#xc758; [&#xc81c;&#xac70;]&#xb97c; &#xb204;&#xb974;&#xc138;&#xc694;. &#xac80;&#xc740; &#xcc3d;&#xc774; &#xc5f4;&#xb9ac;&#xba74; &#xbc88;&#xd638;&#xb97c; &#xace0;&#xb974;&#xc138;&#xc694;. &#xc9c0;&#xc6b8; &#xbaa9;&#xb85d;&#xc744; &#xba3c;&#xc800; &#xbcf4;&#xc5ec; &#xc8fc;&#xace0;, &#xd655;&#xc778; &#xb0b1;&#xb9d0; &#x2018;&#xc0ad;&#xc81c;&#x2019;&#xb97c; &#xc785;&#xb825;&#xd574;&#xc57c; &#xc9c0;&#xc6cc;&#xc838;&#xc694;. &#xc6d0;&#xb798; &#xc4f0;&#xb358; &#xd504;&#xb85c;&#xadf8;&#xb7a8;&#xc774; &#xbaa9;&#xb85d;&#xc5d0; &#xc788;&#xc73c;&#xba74; &#xcde8;&#xc18c;&#xd558;&#xc138;&#xc694;.</p>
::HT:    <p>PostgreSQL&#xb9cc;&#xc740; &#xb2ec;&#xb77c;&#xc694;. &#x2018;&#xc0ad;&#xc81c;&#x2019; &#xb300;&#xc2e0; &#xbc88;&#xd638;&#xb85c; &#xbb3c;&#xc5b4;&#xc694;. 1&#xc744; &#xb204;&#xb974;&#xace0; Enter&#xb97c; &#xb204;&#xb974;&#xba74; &#xd504;&#xb85c;&#xadf8;&#xb7a8;&#xc774; &#xbc14;&#xb85c; &#xc9c0;&#xc6cc;&#xc838;&#xc694;(&#xb9cc;&#xb4e0; &#xb370;&#xc774;&#xd130;&#xb294; &#xb0a8;&#xc544;&#xc694;). &#xc9c0;&#xc6b0;&#xc9c0; &#xc54a;&#xc73c;&#xb824;&#xba74; 0&#xc744; &#xb204;&#xb974;&#xc138;&#xc694;.</p></details>
::HT:  <details class="faq"><summary>&#xc124;&#xce58;&#xd55c; &#xb4a4; &#xbb58; &#xd574;&#xc57c; &#xd560;&#xc9c0; &#xbaa8;&#xb974;&#xaca0;&#xc5b4;&#xc694;</summary><p>1) Claude &#xb610;&#xb294; Cursor &#xc571;&#xc744; &#xbc1b;&#xc544;&#xc11c; &#xc5f4;&#xc5b4;&#xc694;. 2) &#xb85c;&#xadf8;&#xc778;&#xd574;&#xc694;. 3) &#xb9cc;&#xb4e4;&#xace0; &#xc2f6;&#xc740; &#xac83;&#xc744; &#xd55c;&#xad6d;&#xc5b4;&#xb85c; &#xadf8;&#xb300;&#xb85c; &#xc801;&#xc5b4; &#xbcf4;&#xc138;&#xc694;. &#xc608;: &#x201c;&#xac04;&#xb2e8;&#xd55c; &#xba54;&#xbaa8; &#xc571;&#xc744; HTML &#xd30c;&#xc77c; &#xd558;&#xb098;&#xb85c; &#xb9cc;&#xb4e4;&#xc5b4; &#xc918;&#x201d;.</p></details>
::HT:  <h2>&#xc5b4;&#xb824;&#xc6b4; &#xb9d0; &#xd480;&#xc774;</h2>
::HT:  <div class="gloss" id="gloss"></div>
::HT:  <div class="foot"><button class="btn ghost" data-act="dir">&#xc124;&#xce58; &#xae30;&#xb85d; &#xd3f4;&#xb354; &#xc5f4;&#xae30;</button><button class="btn ghost" data-act="copyhelp">&#xb3c4;&#xc6c0; &#xc694;&#xccad; &#xae00; &#xbcf5;&#xc0ac;&#xd558;&#xae30;</button><button class="btn pri" data-act="back">&#xb3cc;&#xc544;&#xac00;&#xae30;</button></div>
::HT:  <p class="sub" style="font-size:15px">[&#xb3c4;&#xc6c0; &#xc694;&#xccad; &#xae00; &#xbcf5;&#xc0ac;&#xd558;&#xae30;]&#xb97c; &#xb204;&#xb974;&#xba74; &#xc5b4;&#xb5a4; &#xd654;&#xba74;&#xc5d0;&#xc11c; &#xbb34;&#xc2a8; &#xc77c;&#xc774; &#xc788;&#xc5c8;&#xb294;&#xc9c0;&#xac00; &#xae00;&#xb85c; &#xbcf5;&#xc0ac;&#xb3fc;&#xc694;. &#xce5c;&#xad6c;&#xb098; AI &#xcc44;&#xd305;&#xcc3d;&#xc5d0; &#xadf8;&#xb300;&#xb85c; &#xbd99;&#xc5ec;&#xb123;&#xc73c;&#xba74; &#xb3fc;&#xc694;.</p>
::HT:</section>
::HT:
::HT:<section class="scr stack" id="s-fatal" hidden>
::HT:  <h1>&#xd654;&#xba74;&#xc744; &#xc900;&#xbe44;&#xd558;&#xc9c0; &#xbabb;&#xd588;&#xc5b4;&#xc694;</h1>
::HT:  <p class="sub">&#xc774; &#xcc3d;&#xc744; &#xb2eb;&#xace0;, &#xd30c;&#xc77c;&#xc744; &#xb2e4;&#xc2dc; &#xb354;&#xbe14;&#xd074;&#xb9ad;&#xd574; &#xbcf4;&#xc138;&#xc694;. &#xacc4;&#xc18d; &#xc548; &#xb418;&#xba74; &#xac19;&#xc740; &#xd3f4;&#xb354;&#xc758; &#xc124;&#xce58; &#xd30c;&#xc77c;&#xc744; &#xba85;&#xb839; &#xcc3d;&#xc5d0;&#xc11c; <b>dev-one-click-setting-kit.bat --classic</b> &#xc73c;&#xb85c; &#xc5f4;&#xba74; &#xc608;&#xc804; &#xac80;&#xc740; &#xcc3d; &#xba54;&#xb274;&#xb85c; &#xc4f8; &#xc218; &#xc788;&#xc5b4;&#xc694;.</p>
::HT:</section>
::HT:</main>
::HT:<button class="helpfab" data-act="help"><i>?</i><span>&#xb3c4;&#xc6c0;&#xc774; &#xd544;&#xc694;&#xd558;&#xc138;&#xc694;?</span></button>
::HT:<div class="toast" id="toast" hidden></div>
::HT:<script nonce="__KIT_NONCE__">
::HT:(function(){
::HT:'use strict';
::HT:var K='__KIT_TOKEN__';
::HT:function $(s){return document.querySelector(s);}
::HT:function esc(s){return String(s).replace(/[&<>"]/g,function(c){return {'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c];});}
::HT:function ic(n){return '<svg class="ic" aria-hidden="true"><use href="#i-'+n+'"/></svg>';}
::HT:function api(path,body){
::HT:  var o={method:body?'POST':'GET',headers:{'X-Kit-Token':K}};
::HT:  if(body){o.headers['Content-Type']='application/json';o.body=JSON.stringify(body);}
::HT:  return fetch('/api/'+path,o).then(function(r){return r.json().then(function(j){j._status=r.status;return j;});});
::HT:}
::HT:var TOOLS={
::HT:'Git':{d:'\uc791\uc5c5 \ub0b4\uc6a9\uc744 \uc800\uc7a5\ud558\uace0 \ub418\ub3cc\ub9ac\ub294 \ub3c4\uad6c',id:'Git.Git',url:'https://git-scm.com/download/win'},
::HT:'Git LFS':{d:'\ud070 \ud30c\uc77c\uc744 Git\uc73c\ub85c \ub2e4\ub8e8\uac8c \ub3d5\ub294 \ub3c4\uad6c',id:'GitHub.GitLFS',url:'https://git-lfs.com/'},
::HT:'Python 3':{d:'AI\uc640 \ub370\uc774\ud130\uc5d0 \ub9ce\uc774 \uc4f0\ub294 \ud504\ub85c\uadf8\ub798\ubc0d \uc5b8\uc5b4',id:'Python.Python.3.13',url:'https://www.python.org/downloads/'},
::HT:'Node.js LTS':{d:'\uc6f9 \uac1c\ubc1c\uc5d0 \uaf2d \ud544\uc694\ud55c \uae30\ubcf8 \uc5d4\uc9c4',id:'OpenJS.NodeJS.LTS',url:'https://nodejs.org/en/download',admin:1},
::HT:'GitHub CLI':{d:'GitHub\ub97c \uae00\uc790 \uba85\ub839\uc73c\ub85c \uc4f0\uac8c \ud574 \uc8fc\ub294 \ub3c4\uad6c',id:'GitHub.cli',url:'https://cli.github.com/'},
::HT:'PowerShell 7':{d:'\uc0c8 \ubc84\uc804\uc758 \uba85\ub839 \uc785\ub825 \ub3c4\uad6c',id:'Microsoft.PowerShell',url:'https://github.com/PowerShell/PowerShell/releases/latest'},
::HT:'pnpm':{d:'\uc6f9 \uac1c\ubc1c \ub3c4\uad6c\ub97c \ube60\ub974\uac8c \ubc1b\uc544 \uc8fc\ub294 \uad00\ub9ac\uc790',id:'pnpm.pnpm',url:'https://pnpm.io/installation'},
::HT:'Bun':{d:'\uc6f9 \uac1c\ubc1c \ub3c4\uad6c\ub97c \ube60\ub974\uac8c \uc2e4\ud589\ud574 \uc8fc\ub294 \uc5d4\uc9c4',id:'Oven-sh.Bun',url:'https://bun.sh/'},
::HT:'Ollama':{d:'\ub0b4 \ucef4\ud4e8\ud130\uc5d0\uc11c AI\ub97c \ub3cc\ub9ac\ub294 \ub3c4\uad6c',id:'Ollama.Ollama',url:'https://ollama.com/download/windows'},
::HT:'VS Code':{d:'\ucf54\ub4dc\ub97c \uc4f0\ub294 \uba54\ubaa8\uc7a5(\ud3b8\uc9d1\uae30)',id:'Microsoft.VisualStudioCode',url:'https://code.visualstudio.com/download'},
::HT:'Windows Terminal':{d:'\uba85\ub839\uc744 \uc785\ub825\ud558\ub294 \ucc3d',id:'Microsoft.WindowsTerminal',url:'https://aka.ms/terminal'},
::HT:'Java 21 LTS':{d:'\uc571\u00b7\uc11c\ubc84\ub97c \ub9cc\ub4e4 \ub54c \uc4f0\ub294 \ud504\ub85c\uadf8\ub798\ubc0d \ub3c4\uad6c',id:'EclipseAdoptium.Temurin.21.JDK',url:'https://adoptium.net/',admin:1},
::HT:'Go':{d:'\uc11c\ubc84 \ud504\ub85c\uadf8\ub7a8\uc744 \ub9cc\ub4dc\ub294 \ud504\ub85c\uadf8\ub798\ubc0d \uc5b8\uc5b4',id:'GoLang.Go',url:'https://go.dev/dl/',admin:1},
::HT:'Rust':{d:'\ube60\ub974\uace0 \uc548\uc804\ud55c \ud504\ub85c\uadf8\ub7a8\uc744 \ub9cc\ub4dc\ub294 \uc5b8\uc5b4',id:'Rustlang.Rustup',url:'https://rustup.rs/'},
::HT:'Flutter+Dart':{d:'\ud3f0 \uc571\uc744 \ub9cc\ub4dc\ub294 \ub3c4\uad6c',cmd:'flutter',url:'https://docs.flutter.dev/get-started/install/windows'},
::HT:'Stripe CLI':{d:'\uacb0\uc81c \uae30\ub2a5\uc744 \uc2dc\ud5d8\ud558\ub294 \ub3c4\uad6c',id:'Stripe.StripeCli',url:'https://docs.stripe.com/stripe-cli'},
::HT:'Ruby':{d:'\uc2a4\ud06c\ub9bd\ud2b8\u00b7\uc6f9\uc6a9 \ud504\ub85c\uadf8\ub798\ubc0d \uc5b8\uc5b4',id:'RubyInstallerTeam.RubyWithDevKit.3.3',url:'https://rubyinstaller.org/downloads/'},
::HT:'PHP':{d:'\uc6f9 \uc11c\ubc84\uc6a9 \ud504\ub85c\uadf8\ub798\ubc0d \uc5b8\uc5b4',id:'PHP.PHP.8.4',url:'https://windows.php.net/download/'},
::HT:'scoop':{d:'\ud504\ub85c\uadf8\ub7a8 \uc124\uce58\ub97c \ub3c4\uc640\uc8fc\ub294 \ub3c4\uad6c',cmd:'scoop',url:'https://scoop.sh'}
::HT:};
::HT:var EXTRA_D={'Claude Code CLI':'AI\uc5d0\uac8c \ub9d0\ub85c \uc2dc\ud0a4\ub294 \ucf54\ub529 \ub3c4\uad6c'};
::HT:var B1=['Git','Python 3','Node.js LTS','VS Code','Windows Terminal','scoop'];
::HT:var B2=['Git','Git LFS','Python 3','Node.js LTS','GitHub CLI','PowerShell 7','pnpm','Bun','Ollama','VS Code','Windows Terminal','scoop'];
::HT:var B3=['Git','Git LFS','Python 3','Node.js LTS','GitHub CLI','PowerShell 7','pnpm','Bun','Ollama','VS Code','Windows Terminal','Java 21 LTS','Go','Rust','Flutter+Dart','Stripe CLI','scoop'];
::HT:var B4=['Git','Git LFS','Python 3','Node.js LTS','GitHub CLI','PowerShell 7','pnpm','Bun','Ollama','VS Code','Windows Terminal','Java 21 LTS','Go','Rust','Flutter+Dart','Stripe CLI','Ruby','PHP','scoop'];
::HT:var LV={
::HT:'1':{name:'AI \ucf54\ub529',who:'\ucd94\ucc9c + Claude Code',min:7,gb:1,disk:3,tools:B1,extra:'Claude Code CLI',blurb:'\uac00\uc7a5 \uc26c\uc6b4 \ucd94\ucc9c 6\uac00\uc9c0\uc5d0 AI \ucf54\ub529 \ub3c4\uad6c Claude Code\ub97c \ub354\ud574\uc694. Claude Code\ub294 \uc720\ub8cc \uc694\uae08\uc81c\uac00 \ud544\uc694\ud574\uc694.',st:'1\ub2e8\uacc4'},
::HT:'2':{name:'\uc911\uae09',who:'\uc5b4\ub290 \uc815\ub3c4 \uc368\ubcf8 \ubd84',min:15,gb:2,disk:4,tools:B2,extra:'Claude Code CLI',blurb:'\ucd94\ucc9c 6\uac00\uc9c0\uc5d0 GitHub, \ub0b4 \ucef4\ud4e8\ud130 AI \ub3c4\uad6c \ub4f1 6\uac00\uc9c0\ub97c \ub354\ud574\uc694.',st:'2\ub2e8\uacc4'},
::HT:'3':{name:'\uace0\uae09',who:'\uc571\u00b7\uc11c\ubc84 \ub9cc\ub4dc\ub294 \ubd84',min:35,gb:6,disk:6,tools:B3,extra:'Claude Code CLI',blurb:'\uc911\uae09\uc5d0 Java, Flutter, Go, Rust \ub4f1 5\uac00\uc9c0\ub97c \ub354\ud574\uc694.',st:'3\ub2e8\uacc4'},
::HT:'4':{name:'\uc62c\uc778\uc6d0',who:'\uc804\ubd80 \uc4f0\uace0 \uc2f6\uc740 \ubd84',min:45,gb:7,disk:7,tools:B4,extra:'Claude Code CLI',blurb:'\uace0\uae09\uc5d0 Ruby, PHP 2\uac00\uc9c0\ub97c \ub354\ud574 \ubaa8\ub450 \uc124\uce58\ud574\uc694.',st:'4\ub2e8\uacc4'},
::HT:'easy':{name:'\uac00\uc7a5 \uc26c\uc6b4 \ucd94\ucc9c',who:'\ucc98\uc74c\uc774\ub77c\uba74',min:6,gb:1,disk:3,tools:['Git','Python 3','Node.js LTS','VS Code','Windows Terminal','scoop'],blurb:''}
::HT:};
::HT:var GLOSS=[['Git','\uc791\uc5c5 \ub0b4\uc6a9\uc744 \uc800\uc7a5\ud558\uace0, \ud544\uc694\ud558\uba74 \uc774\uc804\uc73c\ub85c \ub418\ub3cc\ub9ac\ub294 \ub3c4\uad6c'],['Node.js','\uc6f9 \uc0ac\uc774\ud2b8\ub97c \ub9cc\ub4e4 \ub54c \uaf2d \ud544\uc694\ud55c \uae30\ubcf8 \uc5d4\uc9c4'],['Python (\ud30c\uc774\uc36c)','AI\uc640 \ub370\uc774\ud130\uc5d0 \ub9ce\uc774 \uc4f0\ub294 \ud504\ub85c\uadf8\ub798\ubc0d \uc5b8\uc5b4'],['VS Code','\ucf54\ub4dc\ub97c \uc4f0\ub294 \uba54\ubaa8\uc7a5. \uae00\uc790 \uc0c9\uc744 \uce60\ud574 \uc8fc\uace0 \uc2e4\uc218\ub97c \uc54c\ub824\uc918\uc694'],['\ud130\ubbf8\ub110','\uae00\uc790\ub85c \uba85\ub839\uc744 \uc785\ub825\ud558\ub294 \ucc3d. \uc774 \ub3c4\uc6b0\ubbf8\uac00 \ub300\uc2e0 \ub20c\ub7ec \uc918\uc694'],['scoop','\ub2e4\ub978 \ud504\ub85c\uadf8\ub7a8\uc758 \uc124\uce58\ub97c \ub3c4\uc640\uc8fc\ub294 \ub3c4\uad6c']];
::HT:var S={info:null,net:null,inst:null,key:'1',upg:'1',screen:'home',prev:'home',run:null,timer:null,zoom:false};
::HT:
::HT:function show(n){
::HT:  var all=document.querySelectorAll('section.scr');
::HT:  for(var i=0;i<all.length;i++){all[i].hidden=(all[i].id!=='s-'+n);}
::HT:  if(n!=='help'){S.prev=n;}
::HT:  S.screen=n;window.scrollTo(0,0);
::HT:  $('.helpfab').hidden=(n==='help');
::HT:}
::HT:function toast(t){var e=$('#toast');e.textContent=t;e.hidden=false;clearTimeout(toast.t);toast.t=setTimeout(function(){e.hidden=true;},3500);}
::HT:function steps(el,n){
::HT:  var names=['\uace0\ub974\uae30','\ud655\uc778','\uc124\uce58','\ub05d'],h='';
::HT:  for(var i=0;i<4;i++){
::HT:    var c=(i<n)?'did':((i===n)?'on':'');
::HT:    h+='<div class="step '+c+'"><i>'+(i<n?ic('check'):(i+1))+'</i>'+names[i]+'</div>';
::HT:    if(i<3){h+='<div class="bar"></div>';}
::HT:  }
::HT:  $(el).innerHTML=h;
::HT:}
::HT:function note(kind,icon,body,btn){
::HT:  return '<div class="note '+kind+'"><i class="ni">'+ic(icon)+'</i><span class="nt">'+body+'</span>'+(btn||'')+'</div>';
::HT:}
::HT:var ELEV='<button class="btn ghost sm" data-act="elevate">\uad00\ub9ac\uc790 \uad8c\ud55c\uc73c\ub85c \ub2e4\uc2dc \uc5f4\uae30</button>';
::HT:function isInst(name){
::HT:  var t=TOOLS[name],I=S.inst;
::HT:  if(!I||!I.ready||I.fail){return null;}
::HT:  if(t.cmd){return !!I[t.cmd];}
::HT:  return I.ids.indexOf(t.id)>=0;
::HT:}
::HT:function countInst(list){var n=0,u=0;for(var i=0;i<list.length;i++){var v=isInst(list[i]);if(v===null){u++;}else if(v){n++;}}return {n:n,u:u};}
::HT:
::HT:function renderKit(){
::HT:  var t=LV.easy.tools,h='';
::HT:  t.forEach(function(n){h+='<span class="kit-i"><i>'+esc(n.charAt(0).toUpperCase())+'</i>'+esc(n)+'</span>';});
::HT:  $('#kit').innerHTML=h;
::HT:}
::HT:function renderStatus(){
::HT:  var I=S.info,h='';
::HT:  if(!I){return;}
::HT:  var low=I.freeGB>=0&&I.freeGB<3;
::HT:  h+='<span class="stt">'+((!I.winget||S.net===false||low)?'\uc124\uce58 \uc804\uc5d0 \ud655\uc778\uc774 \ud544\uc694\ud574\uc694':(S.net===null?'\ucef4\ud4e8\ud130\ub97c \ud655\uc778\ud558\ub294 \uc911\uc774\uc5d0\uc694':'\uc124\uce58\ud560 \uc900\ube44\uac00 \ub410\uc5b4\uc694'))+'</span>';
::HT:  if(!I.winget){h+='<span class="chip bad"><i class="dot bad"></i>winget \uc5c6\uc74c</span>';}
::HT:  h+='<span class="chip"><i class="dot ok"></i>'+(I.build>=22000?'Windows 11':'Windows 10')+'</span>';
::HT:  if(S.net===null){h+='<span class="chip"><i class="dot"></i>\uc778\ud130\ub137 \ud655\uc778 \uc911</span>';}
::HT:  else if(S.net){h+='<span class="chip"><i class="dot ok"></i>\uc778\ud130\ub137 \uc5f0\uacb0\ub428</span>';}
::HT:  else{h+='<span class="chip warn"><i class="dot warn"></i>\uc778\ud130\ub137 \uc5f0\uacb0\uc744 \ud655\uc778\ud574 \uc8fc\uc138\uc694</span>';}
::HT:  if(I.freeGB>=0){h+='<span class="chip'+(I.freeGB>=3?'':' warn')+'"><i class="dot '+(I.freeGB>=3?'ok':'warn')+'"></i>\uc800\uc7a5 \uacf5\uac04 '+I.freeGB+'GB \ub0a8\uc74c</span>';}
::HT:  var all=Object.keys(TOOLS),have=[];
::HT:  for(var i=0;i<all.length;i++){if(isInst(all[i])){have.push(all[i]);}}
::HT:  if(S.inst&&S.inst.ready&&!S.inst.fail){
::HT:    var nm=have.slice(0,3).join(', ')+(have.length>3?' \uc678 '+(have.length-3)+'\uac1c':'');
::HT:    h+='<span class="chip" title="'+esc(nm)+'"><i class="dot ok"></i>\uc774\ubbf8 \uc124\uce58\ub41c \ud504\ub85c\uadf8\ub7a8 '+have.length+'\uac1c</span>';
::HT:  }else if(!S.inst||!S.inst.ready){h+='<span class="chip"><i class="dot"></i>\uc124\uce58\ub41c \ud504\ub85c\uadf8\ub7a8\uc744 \uc0b4\ud3b4\ubcf4\ub294 \uc911\u2026</span>';}
::HT:  $('#status').innerHTML=h;
::HT:}
::HT:function renderNotes(){
::HT:  var I=S.info,h='';
::HT:  if(!I){return;}
::HT:  if(!I.winget){
::HT:    h+=note('bad','alert','<b>winget(\uc571 \uc124\uce58 \uad00\ub9ac\uc790)\uc744 \ucc3e\uc9c0 \ubabb\ud588\uc5b4\uc694.</b> \uc124\uce58\uac00 \uc548 \ub420 \uc218 \uc788\uc5b4\uc694. \ub3c4\uc6c0\ub9d0\uc744 \ubcf4\uac70\ub098, [\ub2e4\ub978 \ubc29\ubc95\uc73c\ub85c \uc124\uce58\ud558\uae30] \uc548\uc758 [\uc9c1\uc811 \ub2e4\uc6b4\ub85c\ub4dc]\ub97c \uc368 \ubcf4\uc138\uc694.',
::HT:      '<button class="btn ghost sm" data-act="help">\ub3c4\uc6c0\ub9d0 \ubcf4\uae30</button>');
::HT:  }
::HT:  if(!I.admin){
::HT:    h+=note('warn','shield','<b>Node.js\u00b7Java\u00b7Go</b> \uac19\uc740 \ud504\ub85c\uadf8\ub7a8\uc740 \uc708\ub3c4\uc6b0\uc758 \ud5c8\ub77d \ucc3d\uc774 \uaf2d \ub5a0\uc57c \ud574\uc11c, \uc9c0\uae08 \uc0c1\ud0dc\ub85c\ub294 \uac74\ub108\ub6f0\uc5b4\uc694. '
::HT:      +'\ubaa8\ub450 \uc124\uce58\ud558\ub824\uba74 \uad00\ub9ac\uc790 \uad8c\ud55c\uc73c\ub85c \ub2e4\uc2dc \uc5ec\uc138\uc694(\ud5c8\ub77d \ucc3d\uc774 \ud55c \ubc88 \ub5a0\uc694).',ELEV);
::HT:  }else{
::HT:    h+=note('info','info','\uad00\ub9ac\uc790 \uad8c\ud55c\uc73c\ub85c \uc5f4\ub824 \uc788\uc5b4\uc694. \uc124\uce58 \uc911\uc5d0 \ud5c8\ub77d \ucc3d\uc744 \uac70\uc758 \ub204\ub974\uc9c0 \uc54a\uc544\ub3c4 \ub3fc\uc694.');
::HT:  }
::HT:  if(I.shortcut===false){h+=note('info','desk','<b>\ubc14\ud0d5\ud654\uba74\uc5d0 \uc544\uc774\ucf58\uc744 \ub9cc\ub4e4\uc5b4 \ub450\uc138\uc694.</b> \ub2e4\uc74c\ubd80\ud130\ub294 \uc544\uc774\ucf58\uc744 \ub354\ube14\ud074\ub9ad\ud558\uba74 \uc774 \ud654\uba74\uc774 \ubc14\ub85c \uc5f4\ub824\uc694.','<button class="btn ghost sm" data-act="shortcut">\uc544\uc774\ucf58 \ub9cc\ub4e4\uae30</button>');}
::HT:  $('#notes').innerHTML=h;
::HT:}
::HT:function peekHtml(v){
::HT:  var h='<ul class="pl">';
::HT:  for(var i=0;i<v.tools.length;i++){h+='<li><b>'+esc(v.tools[i])+'</b> '+esc(TOOLS[v.tools[i]].d)+'</li>';}
::HT:  return h+'</ul>';
::HT:}
::HT:function pips(n){
::HT:  var t=LV['4'].tools.length,h='<span class="pips" aria-hidden="true">',i;
::HT:  for(i=0;i<t;i++){h+='<i'+(i<n?' class="on"':'')+'></i>';}
::HT:  return h+'</span>';
::HT:}
::HT:function renderCards(){
::HT:  var h='',was=[],old=document.querySelectorAll('#cards details.peek'),i;
::HT:  for(i=0;i<old.length;i++){was[i]=old[i].open;}
::HT:  ['1','2','3','4'].forEach(function(k){
::HT:    var v=LV[k],c=countInst(v.tools),have='';
::HT:    if(c.u===v.tools.length){have='<div class="have wait">\uc124\uce58\ub41c \uac83 \ud655\uc778 \uc911\u2026</div>';}
::HT:    else if(S.inst&&S.inst.fail){have='<div class="have wait"></div>';}
::HT:    else{have='<div class="have">'+(c.n?'<i class="dot ok"></i>\uc774\ubbf8 '+c.n+'\uac1c \uc124\uce58\ub428':'')+'</div>';}
::HT:    h+='<div class="card"><div class="ch"><div><div class="ln"><b class="lv">'+v.name+'</b><span class="st">'+v.st+'</span></div><span class="who">'+v.who+'</span></div>'
::HT:      +'<span class="cn"><b>'+v.tools.length+'</b>\uac1c</span></div>'
::HT:      +pips(v.tools.length)
::HT:      +'<div class="stats"><span class="stat">'+ic('clock')+'\uc57d '+v.min+'\ubd84</span><span class="stat">'+ic('drive')+'\uc57d '+v.gb+'GB</span></div>'
::HT:      +'<div class="bl">'+v.blurb+'</div>'+have
::HT:      +'<details class="peek"><summary>\uc5b4\ub5a4 \ud504\ub85c\uadf8\ub7a8\uc778\uc9c0 \ubcf4\uae30</summary>'+peekHtml(v)+'</details>'
::HT:      +'<button class="btn soft" data-act="pick" data-k="'+k+'">\uc124\uce58\ud558\uae30</button></div>';
::HT:  });
::HT:  $('#cards').innerHTML=h;
::HT:  var nw=document.querySelectorAll('#cards details.peek');
::HT:  for(i=0;i<nw.length;i++){if(was[i]){nw[i].open=true;}}
::HT:}
::HT:function renderHome(){renderStatus();renderNotes();renderCards();}
::HT:
::HT:function tile(cls,name){
::HT:  if(cls==='run'){return '<span class="ico run"><span class="spin"></span></span>';}
::HT:  if(cls==='done'){return '<span class="ico done">'+ic('check')+'</span>';}
::HT:  if(cls==='skip'){return '<span class="ico skip">'+ic('check')+'</span>';}
::HT:  if(cls==='admin'){return '<span class="ico admin">'+ic('shield')+'</span>';}
::HT:  if(cls==='fail'){return '<span class="ico fail">'+ic('x')+'</span>';}
::HT:  return '<span class="ico">'+esc(String(name).charAt(0).toUpperCase())+'</span>';
::HT:}
::HT:function toolRow(name,tag,cls){
::HT:  var t=TOOLS[name]||{d:EXTRA_D[name]||''};
::HT:  return '<div class="item '+(cls||'')+'">'+tile(cls,name)+'<div class="tx"><div class="n">'+esc(name)+'</div><div class="d">'+esc(t.d)+'</div></div><span class="tg">'+tag+'</span></div>';
::HT:}
::HT:function openConfirm(k,upg){
::HT:  if(!S.info){toast('\uc544\uc9c1 \uc900\ube44 \uc911\uc774\uc5d0\uc694. \uc7a0\uae50 \ub4a4\uc5d0 \ub2e4\uc2dc \ub20c\ub7ec \uc8fc\uc138\uc694.');return;}
::HT:  S.key=k;S.upg=(upg==='2')?'2':'1';
::HT:  steps('#st-confirm',1);
::HT:  fillConfirm();
::HT:  var two=S.upg==='2';
::HT:  $('#c-opts').innerHTML='<label class="opt'+(two?'':' sel')+'" data-opt="1"><input type="radio" name="upg"'+(two?'':' checked')+'><div><b>\uadf8\ub300\ub85c \ub450\uae30 <span class="rec">\ucd94\ucc9c</span></b><span>\uc9c0\uae08 \ubc84\uc804\uc744 \uc720\uc9c0\ud574\uc694</span></div></label>'
::HT:    +'<label class="opt'+(two?' sel':'')+'" data-opt="2"><input type="radio" name="upg"'+(two?' checked':'')+'><div><b>\ucd5c\uc2e0 \ubc84\uc804\uc73c\ub85c \uc62c\ub9ac\uae30</b><span>\uc870\uae08 \ub354 \uc624\ub798 \uac78\ub824\uc694</span></div></label>';
::HT:  show('confirm');
::HT:}
::HT:function fact(i,s,b){return '<div class="fact"><span class="fi">'+ic(i)+'</span><div><small>'+s+'</small><b>'+b+'</b></div></div>';}
::HT:function fillConfirm(){
::HT:  var k=S.key,v=LV[k],I=S.info,h='',i,nAdmin=0;
::HT:  $('#c-title').textContent=(k==='easy'?'\uac00\uc7a5 \uc26c\uc6b4 \ucd94\ucc9c \uc124\uce58':v.name+' \uc124\uce58')+'\ub97c \uc2dc\uc791\ud560\uac8c\uc694';
::HT:  $('#c-count').textContent='\uc124\uce58\ud560 \ud504\ub85c\uadf8\ub7a8 '+v.tools.length+'\uac1c'+(v.extra?' + '+v.extra:'');
::HT:  for(i=0;i<v.tools.length;i++){
::HT:    var nm=v.tools[i],t=TOOLS[nm],have=isInst(nm),tag,cls='';
::HT:    if(t.admin&&!I.admin&&(have!==true||S.upg==='2')){tag='\uad00\ub9ac\uc790 \uad8c\ud55c\uc774 \ud544\uc694\ud574\uc694';cls='admin';nAdmin++;}
::HT:    else if(have===true){tag=(S.upg==='2')?'\ucd5c\uc2e0 \ubc84\uc804\uc73c\ub85c \uc62c\ub824\uc694':'\uc774\ubbf8 \uc788\uc5b4\uc11c \uac74\ub108\ub700';cls='skip';}
::HT:    else if(have===false){tag='\uc0c8\ub85c \uc124\uce58';}
::HT:    else{tag='\uc124\uce58 \uc608\uc815';}
::HT:    h+=toolRow(nm,tag,cls);
::HT:  }
::HT:  if(v.extra){var noNode=!I.admin&&isInst('Node.js LTS')===false;h+=toolRow('Claude Code CLI',noNode?'Node.js\uac00 \uc788\uc5b4\uc57c \uc124\uce58\ub3fc\uc694':'\uc124\uce58 \uc608\uc815',noNode?'admin':'');}
::HT:  $('#c-list').innerHTML=h;
::HT:  var w='';
::HT:  if(nAdmin){w+=note('warn','shield','<b>'+nAdmin+'\uac1c</b>\ub294 \uad00\ub9ac\uc790 \uad8c\ud55c\uc774 \uc544\ub2c8\ub77c\uc11c \uac74\ub108\ub6f0\uc5b4\uc694. \ubaa8\ub450 \uc124\uce58\ud558\ub824\uba74 \uad00\ub9ac\uc790 \uad8c\ud55c\uc73c\ub85c \ub2e4\uc2dc \uc5ec\uc138\uc694.',ELEV);}
::HT:  if(I.freeGB>=0&&I.freeGB<v.disk){w+=note('warn','alert','\uc800\uc7a5 \uacf5\uac04\uc774 '+I.freeGB+'GB\ubfd0\uc774\uc5d0\uc694. \uc774 \uc124\uce58\uc5d0\ub294 \uc57d '+v.disk+'GB \uc774\uc0c1 \uc788\ub294 \uac8c \uc88b\uc544\uc694. \uadf8\ub798\ub3c4 \uc2dc\uc791\ud560 \uc218 \uc788\uc9c0\ub9cc \uc911\uac04\uc5d0 \uba48\ucd9c \uc218 \uc788\uc5b4\uc694.');}
::HT:  if(S.net===false){w+=note('warn','alert','\uc778\ud130\ub137\uc774 \uc5f0\uacb0\ub418\uc9c0 \uc54a\uc740 \uac83 \uac19\uc544\uc694. \uc5f0\uacb0\uc744 \ud655\uc778\ud55c \ub4a4 \uc2dc\uc791\ud558\ub294 \uac8c \uc88b\uc544\uc694.');}
::HT:  if(!I.winget){w+=note('bad','alert','winget(\uc571 \uc124\uce58 \uad00\ub9ac\uc790)\uc744 \ucc3e\uc9c0 \ubabb\ud588\uc5b4\uc694. \uc2dc\uc791\ud574\ub3c4 \uc124\uce58\uac00 \uc548 \ub420 \uc218 \uc788\uc5b4\uc694.');}
::HT:  if(v.extra){w+=note('info','info','<b>Claude Code</b>\ub294 <b>\uc720\ub8cc Claude \uc694\uae08\uc81c</b>(\ub610\ub294 API \uacb0\uc81c)\uac00 \uc788\uc5b4\uc57c \uc4f8 \uc218 \uc788\uc5b4\uc694.'+(k==='1'?' \ubb34\ub8cc \uacc4\uc815\uc774\ub77c\uba74 [\ub4a4\ub85c]\ub97c \ub204\ub974\uace0 <b>\uac00\uc7a5 \uc26c\uc6b4 \ucd94\ucc9c \uc124\uce58</b>\ub97c \uace0\ub974\uc138\uc694.':''));}
::HT:  $('#c-warn').innerHTML=w;
::HT:  $('#c-facts').innerHTML=fact('clock','\uac78\ub9ac\ub294 \uc2dc\uac04','\uc57d '+v.min+'\ubd84')
::HT:    +fact('drive','\uc800\uc7a5 \uacf5\uac04','\uc57d '+v.gb+'GB'+(I.freeGB>=0?' \u00b7 '+I.freeGB+'GB \ub0a8\uc74c':''))
::HT:    +fact('wifi','\uc778\ud130\ub137',(S.net===null?'\ud655\uc778 \uc911':(S.net?'\uc5f0\uacb0\ub428':'\ud655\uc778 \ud544\uc694')))
::HT:    +fact('power','\uc124\uce58\ud558\ub294 \ub3d9\uc548','\ucef4\ud4e8\ud130\ub97c \ucf1c \ub450\uc138\uc694');
::HT:  $('#c-pop').innerHTML='<i class="ni">'+ic('info')+'</i><span class="nt"><b>\ud639\uc2dc \uc774\ub7f0 \ucc3d\uc774 \ub728\uba74</b> \u201c\uc774 \uc571\uc774 \ub514\ubc14\uc774\uc2a4\ub97c \ubcc0\uacbd\ud558\ub3c4\ub85d \ud5c8\uc6a9\ud558\uc2dc\uaca0\uc2b5\ub2c8\uae4c?\u201d \u2192 [\uc608]\ub97c \ub20c\ub7ec \uc8fc\uc138\uc694. \uc708\ub3c4\uc6b0\uac00 \ud5c8\ub77d\uc744 \ubb3b\ub294 \uc815\uc0c1\uc801\uc778 \ucc3d\uc774\uc5d0\uc694. \uc774 \ub3c4\uc6b0\ubbf8\uac00 \ub300\uc2e0 \ub20c\ub7ec \uc8fc\uc9c0\ub294 \ubabb\ud574\uc694.</span>';
::HT:}
::HT:
::HT:function newRun(act){
::HT:  return {act:act,upg:S.upg,key:S.key,order:(LV[S.key]&&act!=='check')?LV[S.key].tools.slice():[],st:{},why:{},cur:null,total:0,lines:[],off:0,done:false,rc:null,t0:Date.now(),err:'',extra:[],resolved:{},text:''};
::HT:}
::HT:var ST={done:['\uc124\uce58 \uc644\ub8cc','done'],up:['\ucd5c\uc2e0 \ubc84\uc804\uc73c\ub85c \ub9de\ucda4','done'],latest:['\uc774\ubbf8 \ucd5c\uc2e0 \ubc84\uc804','skip'],skip:['\uc774\ubbf8 \uc788\uc5b4\uc11c \uac74\ub108\ub700','skip'],admin:['\uad00\ub9ac\uc790 \uad8c\ud55c \ud544\uc694 \u00b7 \uac74\ub108\ub700','admin'],fail:['\uc124\uce58\ud558\uc9c0 \ubabb\ud568','fail']};
::HT:function isUpFail(R,name){return R.st[name]==='fail'&&/\uc5c5\uadf8\ub808\uc774\ub4dc/.test(R.why[name]||'');}
::HT:function stTag(R,name){return isUpFail(R,name)?'\uc0c8 \ubc84\uc804\uc73c\ub85c \uc62c\ub9ac\uc9c0 \ubabb\ud568':ST[R.st[name]][0];}
::HT:function ensure(R,name){if(R.order.indexOf(name)<0&&R.extra.indexOf(name)<0){R.extra.push(name);}}
::HT:function feed(R,text){
::HT:  var parts=text.split(/\r?\n/),i,m;
::HT:  for(i=0;i<parts.length;i++){
::HT:    var line=parts[i].replace(/\x1b\[[0-9;]*m/g,'').replace(/\s+$/,'');
::HT:    if(!line){continue;}
::HT:    R.lines.push(line);
::HT:    m=line.match(/^\s*\[(\d+)\/(\d+)\]\s+(.+?)\s+\uc124\uce58 \uc911/);
::HT:    if(m){R.cur=m[3];R.total=+m[2];ensure(R,R.cur);R.st[R.cur]='run';R.resolved[R.cur]=0;continue;}
::HT:    m=line.match(/^\s*\[npm\]\s+(.+?)\s+\uc124\uce58 \uc911/)||line.match(/^\s*\[AI \ud544\uc218\ub3c4\uad6c\]\s+(.+?)\s+\uc124\uce58 \uc911/);
::HT:    if(m){R.cur=m[1];ensure(R,R.cur);R.st[R.cur]='run';R.resolved[R.cur]=0;continue;}
::HT:    if(/\[\uc624\ub958\]\s*winget/.test(line)){R.err='winget';}
::HT:    if(R.cur&&!R.resolved[R.cur]){
::HT:      if(/^\s*\[\uc644\ub8cc\]/.test(line)){R.st[R.cur]='done';R.resolved[R.cur]=1;}
::HT:      else if(/^\s*\[\uc5c5\uadf8\ub808\uc774\ub4dc\]/.test(line)){R.st[R.cur]='up';R.resolved[R.cur]=1;}
::HT:      else if(/^\s*\[\uac74\ub108\ub700\].*\uad00\ub9ac\uc790 \uad8c\ud55c/.test(line)){R.st[R.cur]='admin';R.resolved[R.cur]=1;}
::HT:      else if(/^\s*\[\uac74\ub108\ub700\].*\uc774\ubbf8 \ucd5c\uc2e0/.test(line)){R.st[R.cur]='latest';R.resolved[R.cur]=1;}
::HT:      else if(/^\s*\[\uac74\ub108\ub700\]/.test(line)){R.st[R.cur]='skip';R.resolved[R.cur]=1;}
::HT:      else if(/^\s*\[\uc2e4\ud328\]/.test(line)){R.st[R.cur]='fail';R.why[R.cur]=line.replace(/^\s*\[\uc2e4\ud328\]\s*/,'');R.resolved[R.cur]=1;}
::HT:    }
::HT:  }
::HT:}
::HT:function tally(R){
::HT:  var c={done:0,up:0,skip:0,admin:0,fail:0,run:0},i,s;
::HT:  for(i=0;i<R.order.length;i++){s=R.st[R.order[i]];if(s==='latest'){s='skip';}if(s&&c.hasOwnProperty(s)){c[s]++;}}
::HT:  for(i=0;i<R.extra.length;i++){s=R.st[R.extra[i]];if(s==='fail'){c.fail++;}else if(s==='admin'){c.admin++;}}
::HT:  return c;
::HT:}
::HT:function startRun(act){
::HT:  if(S.run&&!S.run.done){return;}
::HT:  var prev=S.run;S.run=newRun(act);
::HT:  api('run',{act:act,upg:S.upg}).then(function(r){
::HT:    if(r.err){S.run=prev;toast(r.err==='busy'?'\uc774\ubbf8 \ub2e4\ub978 \uc791\uc5c5\uc774 \uc9c4\ud589 \uc911\uc774\uc5d0\uc694.':'\uc2dc\uc791\ud558\uc9c0 \ubabb\ud588\uc5b4\uc694.');return;}
::HT:    if(act==='check'){show('check');$('#k-sub').textContent='\ucef4\ud4e8\ud130\ub97c \uc0b4\ud3b4\ubcf4\ub294 \uc911\uc774\uc5d0\uc694. \uc7a0\uae50\ub9cc \uae30\ub2e4\ub824 \uc8fc\uc138\uc694.';$('#k-out').innerHTML='';}
::HT:    else{steps('#st-run',2);$('#r-stopask').hidden=true;$('#r-log').hidden=true;$('#r-title').textContent='\uc124\uce58\ud558\uace0 \uc788\uc5b4\uc694';show('run');}
::HT:    if(act!=='check'){renderRun();}
::HT:    poll();
::HT:  }).catch(function(){S.run=prev;toast('\uc5f0\uacb0\uc774 \ub04a\uacbc\uc5b4\uc694. \ucc3d\uc744 \ub2eb\uace0 \ub2e4\uc2dc \uc5f4\uc5b4 \uc8fc\uc138\uc694.');});
::HT:}
::HT:function poll(){
::HT:  var R=S.run;if(!R){return;}
::HT:  api('log?from='+R.off).then(function(r){
::HT:    if(R.done){return;}
::HT:    if(r.text){R.text+=r.text;feed(R,r.text);}
::HT:    R.off=r.off;
::HT:    if(R.act==='check'){/* parsed at the end */}else{renderRun();}
::HT:    if(!r.running&&!r.text){R.done=true;R.rc=r.rc;finish();return;}
::HT:    S.timer=setTimeout(poll,700);
::HT:  }).catch(function(){if(!R.done){S.timer=setTimeout(poll,1500);}});
::HT:}
::HT:function renderRun(){
::HT:  var R=S.run,all=R.order.concat(R.extra),h='',i,c=tally(R),n=R.order.length||R.total||1;
::HT:  for(i=0;i<all.length;i++){
::HT:    var s=R.st[all[i]]||'',tag='\uae30\ub2e4\ub9ac\ub294 \uc911',cls='wait';
::HT:    if(s==='run'){tag='\uc9c0\uae08 \uc124\uce58 \uc911';cls='run';}
::HT:    else if(ST[s]){tag=stTag(R,all[i]);cls=ST[s][1];}
::HT:    h+=toolRow(all[i],tag,cls);
::HT:  }
::HT:  $('#r-list').innerHTML=h;
::HT:  var fin=c.done+c.up+c.skip+c.admin+c.fail,pct=Math.min(95,Math.round((fin+(c.run?0.5:0))/n*100));
::HT:  var est=(LV[R.key]||{min:5}).min,left=Math.max(1,Math.round(est*(1-pct/100)));
::HT:  $('#r-pct').innerHTML='<small>\uc804\uccb4 \uc9c4\ud589</small><b>'+pct+'<i>%</i></b>';
::HT:  $('#r-left').textContent=pct>=95?'\ub9c8\ubb34\ub9ac\ud558\ub294 \uc911\uc774\uc5d0\uc694':'\ub0a8\uc740 \uc2dc\uac04 \uc57d '+left+'\ubd84';
::HT:  $('#r-bar').style.width=pct+'%';
::HT:  $('#r-meter').setAttribute('aria-valuenow',pct);
::HT:  var lg=$('#r-log');lg.textContent=R.lines.slice(-200).join('\n');if(!lg.hidden){lg.scrollTop=lg.scrollHeight;}
::HT:}
::HT:function finish(){
::HT:  var R=S.run;
::HT:  if(R.act==='check'){renderCheck(R);return;}
::HT:  renderRun();
::HT:  var c=tally(R),all=R.order.concat(R.extra),v=LV[R.key],mins=Math.max(1,Math.round((Date.now()-R.t0)/60000));
::HT:  steps('#st-done',4);
::HT:  var stopped=!!R.stopped&&R.rc!==0;
::HT:  var left=c.fail+c.admin;
::HT:  var bad=stopped||left>0||!!R.err||(R.rc!==0&&R.rc!==null&&(c.done+c.up+c.skip+c.admin+c.fail)===0);
::HT:  var ttl=bad?'\uc124\uce58\uac00 \ub05d\ub0ac\uc9c0\ub9cc \ubabb \ud55c \uac83\uc774 \uc788\uc5b4\uc694':'\uc124\uce58\uac00 \ub05d\ub0ac\uc5b4\uc694!';
::HT:  if(left>0){ttl=left+'\uac1c\uac00 \ub0a8\uc558\uc5b4\uc694';}
::HT:  if(stopped){ttl='\uc124\uce58\ub97c \uc911\uac04\uc5d0 \uba48\ucdc4\uc5b4\uc694';}
::HT:  if(R.err==='winget'){ttl='\uc124\uce58\ub97c \uc2dc\uc791\ud558\uc9c0 \ubabb\ud588\uc5b4\uc694';}
::HT:  $('#d-seal').className='seal '+(bad?'bad':'ok');
::HT:  $('#d-seal').innerHTML=bad?'<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 6.500v7"/><path d="M12 17.500h.01"/></svg>'
::HT:    :'<svg viewBox="0 0 24 24" aria-hidden="true"><path class="draw" d="M5.500 12.500l4.200 4.200L18.500 7.800"/></svg>';
::HT:  $('#d-title').textContent=ttl;
::HT:  $('#d-sub').textContent=R.err==='winget'?'winget(\uc571 \uc124\uce58 \uad00\ub9ac\uc790)\uc744 \uc2e4\ud589\ud560 \uc218 \uc5c6\uc5c8\uc5b4\uc694. \uc544\ub798 \uc548\ub0b4\ub97c \ub530\ub77c \ud574 \ubcf4\uc138\uc694.':'\uc0c8\ub85c '+c.done+'\uac1c\ub97c \uc124\uce58\ud588\uace0, '+(c.up?c.up+'\uac1c\ub294 \ucd5c\uc2e0 \ubc84\uc804\uc73c\ub85c \ub9de\ucdc4\uace0, ':'')+c.skip+'\uac1c\ub294 \uc774\ubbf8 \uc788\uc5b4\uc11c \uac74\ub108\ub6f0\uc5c8\uc5b4\uc694. \uac78\ub9b0 \uc2dc\uac04\uc740 \uc57d '+mins+'\ubd84\uc774\uc5d0\uc694.';
::HT:  if(stopped){$('#d-sub').textContent='\uc0c8\ub85c '+c.done+'\uac1c\ub97c \uc124\uce58\ud558\uace0 \uba48\ucdc4\uc5b4\uc694. \ub098\uba38\uc9c0\ub294 \uc124\uce58\ud558\uc9c0 \uc54a\uc558\uc5b4\uc694. \uac19\uc740 \uc124\uce58\ub97c \ub2e4\uc2dc \uc2dc\uc791\ud558\uba74 \uc774\uc5b4\uc11c \ud560 \uc218 \uc788\uc5b4\uc694.';}
::HT:  $('#d-counts').innerHTML='<div class="cnt ok"><small>\uc0c8\ub85c \uc124\uce58</small><b>'+c.done+'<i>\uac1c</i></b></div>'+(c.up?'<div class="cnt ok"><small>\ucd5c\uc2e0 \ubc84\uc804\uc73c\ub85c \ub9de\ucda4</small><b>'+c.up+'<i>\uac1c</i></b></div>':'')+'<div class="cnt"><small>\uc774\ubbf8 \uc788\uc5b4\uc11c \uac74\ub108\ub700</small><b>'+c.skip+'<i>\uac1c</i></b></div>'
::HT:    +(c.admin?'<div class="cnt wn"><small>\uad00\ub9ac\uc790 \uad8c\ud55c\uc774 \ud544\uc694\ud574\uc11c \uac74\ub108\ub700</small><b>'+c.admin+'<i>\uac1c</i></b></div>':'')
::HT:    +'<div class="cnt '+(c.fail?'bad':'')+'"><small>\uc124\uce58\ud558\uc9c0 \ubabb\ud568</small><b>'+c.fail+'<i>\uac1c</i></b></div>';
::HT:  var upAll=!c.admin&&all.filter(function(n){return R.st[n]==='fail';}).every(function(n){return isUpFail(R,n);});
::HT:  var rest='';
::HT:  if(R.err!=='winget'&&(left>0||stopped)){
::HT:    var why=(c.admin&&!(S.info&&S.info.admin))?'<b>'+c.admin+'\uac1c</b>\ub294 \uad00\ub9ac\uc790 \uad8c\ud55c\uc774 \uc788\uc5b4\uc57c \uc124\uce58\ub3fc\uc694. \ubc84\ud2bc\uc744 \ub204\ub974\uba74 \uc708\ub3c4\uc6b0\uac00 \ud5c8\ub77d\uc744 \ud55c \ubc88 \ubb3b\uace0, \uc0c8\ub85c \uc5f4\ub9b0 \ucc3d\uc5d0\uc11c [\uc124\uce58 \uc2dc\uc791]\uc744 \ub204\ub974\uba74 \uc774\uc5b4\uc11c \uc124\uce58\ub3fc\uc694.'
::HT:      :'\uac19\uc740 \uc124\uce58\ub97c \ud55c \ubc88 \ub354 \ud574\uc694. \uc774\ubbf8 \ub41c \uac83\uc740 \uac74\ub108\ub6f0\uc5b4\uc694.';
::HT:    rest='<div class="rest"><span>'+why+'</span><button class="btn pri" data-act="rest">'+(upAll&&left>0?'\ub2e4\uc2dc \uc2dc\ub3c4':(stopped?'\uc774\uc5b4\uc11c \uc124\uce58\ud558\uae30':'\ub9c8\uc800 \uc124\uce58\ud558\uae30'))+'</button></div>';
::HT:  }
::HT:  $('#d-rest').innerHTML=rest;
::HT:  $('#d-start').hidden=stopped||R.err==='winget';
::HT:  var fx='',i;
::HT:  if(R.err==='winget'){
::HT:    fx='<div class="fix"><h3>'+ic('alert')+'winget(\uc571 \uc124\uce58 \uad00\ub9ac\uc790)\uc744 \uc4f8 \uc218 \uc5c6\uc5b4\uc694</h3>'
::HT:      +'<div class="sub" style="font-size:15px">Microsoft Store\uc5d0\uc11c \u201c\uc571 \uc124\uce58 \uad00\ub9ac\uc790\u201d\ub97c \uc124\uce58\ud558\uac70\ub098 \uc5c5\ub370\uc774\ud2b8\ud55c \ub4a4 \ub2e4\uc2dc \uc5f4\uc5b4 \uc8fc\uc138\uc694.</div><div class="acts">'
::HT:      +'<button class="btn ghost" data-act="url" data-u="https://aka.ms/getwinget"><b>\uc571 \uc124\uce58 \uad00\ub9ac\uc790 \ubc1b\uae30</b><small>Microsoft \uacf5\uc2dd \uc8fc\uc18c\ub97c \uc5f4\uc5b4\uc694</small></button>'
::HT:      +'<button class="btn ghost" data-act="menu" data-go="8"><b>\uc9c1\uc811 \ubc1b\uae30 \uba54\ub274 \uc5f4\uae30</b><small>\uac80\uc740 \ucc3d\uc5d0\uc11c \uacf5\uc2dd \uc0ac\uc774\ud2b8 \ubaa9\ub85d\uc774 \ubc14\ub85c \uc5f4\ub824\uc694</small></button></div></div>';
::HT:  }
::HT:  var fails=[];for(i=0;i<all.length;i++){if(R.st[all[i]]==='fail'){fails.push(all[i]);}}
::HT:  if(fails.length){
::HT:    var upOnly=fails.every(function(n){return isUpFail(R,n);});
::HT:    fx+='<div class="fix"><h3>'+ic('alert')+esc(fails.join(', '))+(upOnly?'\uc744(\ub97c) \uc0c8 \ubc84\uc804\uc73c\ub85c \uc62c\ub9ac\uc9c0 \ubabb\ud588\uc5b4\uc694':(fails.length===1?'\uc744(\ub97c) \uc124\uce58\ud558\uc9c0 \ubabb\ud588\uc5b4\uc694':'\ub97c \uc124\uce58\ud558\uc9c0 \ubabb\ud588\uc5b4\uc694'))+'</h3>'
::HT:      +'<div class="sub" style="font-size:15px">'+(upOnly?'\uc4f0\ub358 \ubc84\uc804\uc740 \uadf8\ub300\ub85c \ub0a8\uc544 \uc788\uc5b4\uc694. \uadf8 \ud504\ub85c\uadf8\ub7a8\uc774 \ucf1c\uc838 \uc788\uc73c\uba74 \ub2eb\uace0 \ub2e4\uc2dc \ud574 \ubcf4\uc138\uc694.':'\uc778\ud130\ub137\uc774 \ub04a\uacbc\uac70\ub098, \ucef4\ud4e8\ud130\uac00 \uc124\uce58\ub97c \ub9c9\uc558\uc744 \uc218 \uc788\uc5b4\uc694. \uc704\uc758 [\ub9c8\uc800 \uc124\uce58\ud558\uae30]\ub97c \uba3c\uc800 \ub20c\ub7ec \ubcf4\uace0, \uc548 \ub418\uba74 \uc544\ub798\ub97c \uc368 \ubcf4\uc138\uc694.')+'</div><div class="acts">'
::HT:      ;
::HT:    for(i=0;i<fails.length;i++){var u=(TOOLS[fails[i]]||{}).url;if(u){fx+='<button class="btn ghost" data-act="url" data-u="'+u+'"><b>'+esc(fails[i])+' \uc9c1\uc811 \ubc1b\uae30</b><small>\uacf5\uc2dd \uc0ac\uc774\ud2b8\uc5d0\uc11c \uc9c1\uc811 \ub0b4\ub824\ubc1b\uc544\uc694</small></button>';}}
::HT:    fx+='<button class="btn ghost" data-act="copyhelp"><b>\ub3c4\uc6c0 \uc694\uccad \uae00 \ubcf5\uc0ac</b><small>\ubb38\uc81c \ub0b4\uc6a9\uc744 \ubcf5\uc0ac\ud574 \uce5c\uad6c\ub098 AI\uc5d0\uac8c \ubd99\uc5ec\ub123\uc5b4\uc694</small></button></div></div>';
::HT:  }
::HT:  $('#d-fix').innerHTML=fx;
::HT:  var vsOk=/^(done|up|latest|skip)$/.test(R.st['VS Code']||'');
::HT:  var nx=(vsOk?'<button class="btn ghost" data-act="code">VS Code \uc5f4\uc5b4 \ubcf4\uae30</button>':'')+'<button class="btn ghost" data-act="check">\uc798 \uae54\ub838\ub294\uc9c0 \ud655\uc778</button>'
::HT:    +'<button class="btn ghost" data-act="help">\ucc98\uc74c \uc4f0\ub294 \ubc29\ubc95 \ubcf4\uae30</button><button class="btn ghost" data-act="report">\uc124\uce58 \uae30\ub85d \ud30c\uc77c \uc5f4\uae30</button>';
::HT:  $('#d-next').innerHTML=nx;
::HT:  var lh='';
::HT:  for(i=0;i<all.length;i++){
::HT:    var s=R.st[all[i]];
::HT:    lh+=toolRow(all[i],ST[s]?stTag(R,all[i]):(stopped?'\uc124\uce58 \uc548 \ud568':'\ud655\uc778 \ubabb \ud568'),ST[s]?ST[s][1]:(stopped?'wait':(s||'')));
::HT:  }
::HT:  $('#d-list').innerHTML=lh;
::HT:  show('done');
::HT:  S.inst=null;pollInstalled(0);
::HT:}
::HT:function renderCheck(R){
::HT:  var g=[],cur=null,i,m,line,h='';
::HT:  for(i=0;i<R.lines.length;i++){
::HT:    line=R.lines[i];
::HT:    m=line.match(/^\s*\[\s+(.+?)\s+\]\s*$/);
::HT:    if(m){cur={t:m[1],items:[]};g.push(cur);continue;}
::HT:    m=line.match(/^\s*\[(O|X)\]\s+(.+?)(?:\s{2,}(.*))?$/);
::HT:    if(m&&cur){cur.items.push({ok:m[1]==='O',n:m[2],v:m[3]||''});}
::HT:  }
::HT:  if(!g.length){$('#k-sub').textContent='\ud655\uc778\ud558\uc9c0 \ubabb\ud588\uc5b4\uc694. \uc7a0\uc2dc \ub4a4\uc5d0 \ub2e4\uc2dc \ub20c\ub7ec \ubcf4\uc138\uc694.';$('#k-out').innerHTML='';show('check');return;}
::HT:  var o=0,x=0;
::HT:  g.forEach(function(gr){
::HT:    var go=0;
::HT:    gr.items.forEach(function(it){if(it.ok){o++;go++;}else{x++;}});
::HT:    h+='<div class="group"><h3>'+esc(gr.t)+'<span class="gc">'+go+'/'+gr.items.length+' \uc124\uce58\ub428</span></h3><div class="res">';
::HT:    gr.items.forEach(function(it){
::HT:      h+='<div><span class="'+(it.ok?'o':'x')+'">'+(it.ok?'\uc124\uce58\ub428':'\uc5c6\uc74c')+'</span><span>'+esc(it.n)+(it.v?' <small>'+esc(it.v)+'</small>':'')+'</span></div>';
::HT:    });
::HT:    h+='</div></div>';
::HT:  });
::HT:  $('#k-sub').textContent='\uc124\uce58\ub428 '+o+'\uac1c \u00b7 \uc5c6\uc74c '+x+'\uac1c\uc608\uc694. \u201c\uc5c6\uc74c\u201d\uc740 \uc774 \ub3c4\uc6b0\ubbf8\ub85c \uc124\uce58\ud558\uc9c0 \uc54a\uc558\uac70\ub098 \uc544\uc9c1 \uc548 \uae54\ub9b0 \uac83\uc774\uc5d0\uc694.';
::HT:  $('#k-out').innerHTML=h;show('check');
::HT:}
::HT:function helpText(){
::HT:  var R=S.run,I=S.info||{},t=['[\uac1c\ubc1c \ud658\uacbd \uc124\uce58 \ub3c4\uc6b0\ubbf8] \ub3c4\uc6c0 \uc694\uccad','- \ucef4\ud4e8\ud130: '+(I.build>=22000?'Windows 11':'Windows 10')+' (\ube4c\ub4dc '+I.build+'), \uad00\ub9ac\uc790 \uad8c\ud55c '+(I.admin?'\uc608':'\uc544\ub2c8\uc624')+', \uc778\ud130\ub137 '+(S.net===null?'\ubaa8\ub984':(S.net?'\uc5f0\uacb0\ub428':'\uc548 \ub428'))+', \uc800\uc7a5 \uacf5\uac04 '+I.freeGB+'GB \ub0a8\uc74c'];
::HT:  if(R){
::HT:    var c=tally(R),all=R.order.concat(R.extra),f=[],i;
::HT:    for(i=0;i<all.length;i++){if(R.st[all[i]]==='fail'){f.push(all[i]+(R.why[all[i]]?' ('+R.why[all[i]]+')':''));}}
::HT:    t.push('- \ud55c \uc77c: '+(R.act==='check'?'\uc124\uce58 \ud655\uc778':((LV[R.key]||{}).name||'')+' \uc124\uce58')+' / \uc0c8\ub85c '+c.done+'\uac1c, \ucd5c\uc2e0\uc73c\ub85c \ub9de\ucda4 '+c.up+'\uac1c, \uac74\ub108\ub700 '+c.skip+'\uac1c, \uad00\ub9ac\uc790 \ud544\uc694 '+c.admin+'\uac1c, \ubabb \ud568 '+c.fail+'\uac1c');
::HT:    if(f.length){t.push('- \uc124\uce58\ud558\uc9c0 \ubabb\ud55c \uac83: '+f.join(', '));}
::HT:    t.push('- \ub9c8\uc9c0\ub9c9 \uae30\ub85d:');t.push(R.lines.slice(-25).join('\n'));
::HT:  }
::HT:  return t.join('\n');
::HT:}
::HT:function copyText(txt){
::HT:  function fb(){var a=document.createElement('textarea');a.value=txt;document.body.appendChild(a);a.select();try{document.execCommand('copy');toast('\ubcf5\uc0ac\ud588\uc5b4\uc694. \uce5c\uad6c\ub098 AI \ucc44\ud305\ucc3d\uc5d0 \ubd99\uc5ec\ub123\uc73c\uc138\uc694.');}catch(e){toast('\ubcf5\uc0ac\ud558\uc9c0 \ubabb\ud588\uc5b4\uc694.');}document.body.removeChild(a);}
::HT:  if(navigator.clipboard&&navigator.clipboard.writeText){navigator.clipboard.writeText(txt).then(function(){toast('\ubcf5\uc0ac\ud588\uc5b4\uc694. \uce5c\uad6c\ub098 AI \ucc44\ud305\ucc3d\uc5d0 \ubd99\uc5ec\ub123\uc73c\uc138\uc694.');},fb);}else{fb();}
::HT:}
::HT:function openApi(kind,url){api('open',{kind:kind,url:url}).then(function(r){if(r.err){toast(kind==='code'?'VS Code\ub97c \ucc3e\uc9c0 \ubabb\ud588\uc5b4\uc694. \uc2dc\uc791 \uba54\ub274\uc5d0\uc11c \uc5f4\uc5b4 \uc8fc\uc138\uc694.':(kind==='report'?'\uc544\uc9c1 \uc124\uce58 \uae30\ub85d \ud30c\uc77c\uc774 \uc5c6\uc5b4\uc694.':'\uc5f4\uc9c0 \ubabb\ud588\uc5b4\uc694.'));}}).catch(function(){toast('\uc5f0\uacb0\uc774 \ub04a\uacbc\uc5b4\uc694. \ucc3d\uc744 \ub2eb\uace0 \ub2e4\uc2dc \uc5f4\uc5b4 \uc8fc\uc138\uc694.');});}
::HT:function elevate(plan){
::HT:  api('elevate',plan?{act:plan,upg:S.upg}:{}).then(function(r){
::HT:    if(r.err){toast('\uad00\ub9ac\uc790 \uad8c\ud55c \uc694\uccad\uc774 \ucde8\uc18c\ub410\uc5b4\uc694. \uadf8\ub300\ub85c \uc9c4\ud589\ud560 \uc218\ub3c4 \uc788\uc5b4\uc694.');}
::HT:    else{document.body.innerHTML='<main><h1>\uad00\ub9ac\uc790 \uad8c\ud55c\uc73c\ub85c \ub2e4\uc2dc \uc5ec\ub294 \uc911\uc774\uc5d0\uc694</h1><p class="sub">\ud5c8\ub77d \ucc3d\uc774 \ub728\uba74 [\uc608]\ub97c \ub20c\ub7ec \uc8fc\uc138\uc694. \uc0c8 \ucc3d\uc774 \uc5f4\ub9ac\uba74 \uc774 \ucc3d\uc740 \ub2eb\ud600\uc694.'+(plan?' \uc0c8 \ucc3d\uc5d0\uc11c [\uc124\uce58 \uc2dc\uc791]\uc744 \ub20c\ub7ec \uc8fc\uc138\uc694.':'')+'</p></main>';}
::HT:  }).catch(function(){toast('\uc5f0\uacb0\uc774 \ub04a\uacbc\uc5b4\uc694. \ucc3d\uc744 \ub2eb\uace0 \ub2e4\uc2dc \uc5f4\uc5b4 \uc8fc\uc138\uc694.');});
::HT:}
::HT:
::HT:document.addEventListener('click',function(e){
::HT:  var b=e.target.closest('[data-act]'),o=e.target.closest('[data-opt]');
::HT:  if(o&&!b){
::HT:    S.upg=o.getAttribute('data-opt');
::HT:    var all=document.querySelectorAll('#c-opts .opt');
::HT:    for(var i=0;i<all.length;i++){var on=all[i]===o;all[i].classList.toggle('sel',on);all[i].querySelector('input').checked=on;}
::HT:    fillConfirm();
::HT:    return;
::HT:  }
::HT:  if(!b){return;}
::HT:  var a=b.getAttribute('data-act'),k=b.getAttribute('data-k');
::HT:  if(a==='zoom'){S.zoom=!S.zoom;document.body.style.zoom=S.zoom?'1.18':'1';b.querySelector('span').textContent=S.zoom?'\uae00\uc790 \uc6d0\ub798\ub300\ub85c':'\uae00\uc790 \ud06c\uac8c';}
::HT:  else if(a==='help'){show('help');}
::HT:  else if(a==='back'){show(S.prev==='help'?'home':S.prev);}
::HT:  else if(a==='home'){show('home');renderHome();}
::HT:  else if(a==='pick'){openConfirm(k);}
::HT:  else if(a==='start'){startRun(S.key);}
::HT:  else if(a==='rest'){
::HT:    var R=S.run;if(!R){return;}
::HT:    S.upg=R.upg||'1';S.key=R.key;
::HT:    if(tally(R).admin&&S.info&&!S.info.admin){elevate(R.key);}else{startRun(R.key);}
::HT:  }
::HT:  else if(a==='say'){copyText($('#say').textContent);}
::HT:  else if(a==='check'){startRun('check');}
::HT:  else if(a==='logtoggle'){var lg=$('#r-log');lg.hidden=!lg.hidden;if(!lg.hidden){lg.scrollTop=lg.scrollHeight;}}
::HT:  else if(a==='stop'){
::HT:    if($('#r-stopask').hidden){$('#r-stopask').hidden=false;b.textContent='\ub124, \uadf8\ub9cc\ud560\uac8c\uc694';}
::HT:    else{if(S.run){S.run.stopped=true;}api('stop',{}).catch(function(){toast('\uc5f0\uacb0\uc774 \ub04a\uacbc\uc5b4\uc694. \ucc3d\uc744 \ub2eb\uace0 \ub2e4\uc2dc \uc5f4\uc5b4 \uc8fc\uc138\uc694.');});$('#r-stopask').hidden=true;b.textContent='\uadf8\ub9cc\ud558\uae30';}
::HT:  }
::HT:  else if(a==='menu'){var go=b.getAttribute('data-go')||'';api('menu',go?{go:go}:{}).then(function(r){toast(r&&r.err?'\uac80\uc740 \ucc3d\uc744 \uc5f4\uc9c0 \ubabb\ud588\uc5b4\uc694.':(go?'\uac80\uc740 \ucc3d\uc744 \uc5f4\uc5c8\uc5b4\uc694. \uadf8 \ucc3d\uc5d0\uc11c \uc774\uc5b4\uc11c \ud558\uc138\uc694.':'\uac80\uc740 \ucc3d \uba54\ub274\ub97c \uc5f4\uc5c8\uc5b4\uc694.'));}).catch(function(){toast('\uc5f0\uacb0\uc774 \ub04a\uacbc\uc5b4\uc694. \ucc3d\uc744 \ub2eb\uace0 \ub2e4\uc2dc \uc5f4\uc5b4 \uc8fc\uc138\uc694.');});}
::HT:  else if(a==='dir'){openApi('dir');}
::HT:  else if(a==='report'){openApi('report');}
::HT:  else if(a==='code'){openApi('code');}
::HT:  else if(a==='url'){openApi('url',b.getAttribute('data-u'));}
::HT:  else if(a==='copyhelp'){copyText(helpText());}
::HT:  else if(a==='elevate'){elevate(S.screen==='confirm'?S.key:'');}
::HT:  else if(a==='shortcut'){b.disabled=true;api('shortcut',{}).then(function(r){if(r.ok){S.info.shortcut=true;renderNotes();toast('\ubc14\ud0d5\ud654\uba74\uc5d0 \uc544\uc774\ucf58\uc744 \ub9cc\ub4e4\uc5c8\uc5b4\uc694. \uc774\ub984\uc740 \uac1c\ubc1c \ud658\uacbd \uc124\uce58 \ub3c4\uc6b0\ubbf8\uc608\uc694.');}else{b.disabled=false;toast('\uc544\uc774\ucf58\uc744 \ub9cc\ub4e4\uc9c0 \ubabb\ud588\uc5b4\uc694. \ubc14\ud0d5\ud654\uba74 \ud3f4\ub354\ub97c \ud655\uc778\ud574 \uc8fc\uc138\uc694.');}}).catch(function(){b.disabled=false;toast('\uc544\uc774\ucf58\uc744 \ub9cc\ub4e4\uc9c0 \ubabb\ud588\uc5b4\uc694.');});}
::HT:});
::HT:window.addEventListener('beforeunload',function(e){if(S.run&&!S.run.done){e.preventDefault();e.returnValue='';}});
::HT:window.addEventListener('pagehide',function(){try{navigator.sendBeacon('/api/bye?k='+K);}catch(e){}});
::HT:
::HT:function pollInstalled(n){
::HT:  api('installed').then(function(r){
::HT:    var was=S.inst&&S.inst.ready;S.inst=r;
::HT:    if(S.screen==='home'&&(r.ready!==was)){renderStatus();renderCards();}
::HT:    if(S.screen==='confirm'&&(r.ready!==was)){fillConfirm();}
::HT:    if(!r.ready&&n<60){setTimeout(function(){pollInstalled(n+1);},1500);}
::HT:  }).catch(function(){});
::HT:}
::HT:function lost(){
::HT:  var f=$('#s-fatal');if(!f){return;}
::HT:  if(S.run){S.run.done=true;clearTimeout(S.timer);}
::HT:  f.querySelector('h1').textContent='\uc124\uce58 \ub3c4\uc6b0\ubbf8\uc640 \uc5f0\uacb0\uc774 \ub04a\uacbc\uc5b4\uc694';
::HT:  f.querySelector('.sub').textContent='\uc774 \ucc3d\uc744 \ub2eb\uace0, \uc124\uce58 \ud30c\uc77c\uc744 \ub2e4\uc2dc \ub354\ube14\ud074\ub9ad\ud574 \uc8fc\uc138\uc694. \ud558\ub358 \uc124\uce58\ub294 \ub05d\ub098\uc9c0 \uc54a\uc558\uc744 \uc218 \uc788\uc5b4\uc694.';
::HT:  show('fatal');
::HT:}
::HT:function boot(){
::HT:  var g='';GLOSS.forEach(function(x){g+='<div><b>'+x[0]+'</b>'+x[1]+'</div>';});$('#gloss').innerHTML=g;
::HT:  renderKit();
::HT:  api('info').then(function(r){
::HT:    if(r.err){show('fatal');return;}
::HT:    S.info=r;renderHome();show('home');
::HT:    if(r.resume&&LV[r.resume]&&!r.running){openConfirm(r.resume,r.resumeUpg);toast('\uad00\ub9ac\uc790 \uad8c\ud55c\uc73c\ub85c \ub2e4\uc2dc \uc5f4\uc5c8\uc5b4\uc694. [\uc124\uce58 \uc2dc\uc791]\uc744 \ub204\ub974\uba74 \ub0a8\uc740 \uac83\ub9cc \uc124\uce58\ub3fc\uc694.');}
::HT:    api('net').then(function(n){S.net=n.net;renderStatus();});
::HT:    pollInstalled(0);
::HT:    var miss=0,beat=setInterval(function(){api('ping').then(function(){miss=0;}).catch(function(){if(++miss>=3){clearInterval(beat);lost();}});},3000);
::HT:  }).catch(function(){show('fatal');});
::HT:}
::HT:boot();
::HT:})();
::HT:</script>
::HT:</body>
::HT:</html>
::IC:AAABAAUAEBAAAAEAIACiAgAAVgAAACAgAAABACAAnAUAAPgCAAAwMAAAAQAgALcJAACUCAAAQEAAAAEAIABcDAAASxIAAAAAAAABACAAt0YAAKceAACJUE5HDQoaCgAAAA1JSERSAAAAEAAAABAIBgAAAB/z/2EAAAJXSURBVHgBfFO/a5NRFD15DlK6iJOJ1kEsbbURoXFQHLQdRCw6uCi0Kqa/ILhJMxoqDoni5qAh0v4B4qIiooUgDk2jLg5S0U4akSqtJQbzvR+e+74vUYoauJzvvnfuuT9yn0L0iyfHBhLJielE/8SV/xo58f7JVBQGL5DYm56OWVuFM3k4nQNM7p9odT4GvSgxIqLiPaMpx0NrNZzR+I1mg683+vl47/kB5WAHnTPgLWJqE/oOjuPIyCyO0kKci/w59B4agyIn5FMwZoeUdabD2sBn3tY9hK1dh9FsIrQgwsiXu+19w+SGfGuCDgWWLtmdNejcshuBBjTNIwU80u/p4jn9zZ07fLXCl1glPVv27iiktUNAUpP2J85cBK6lATnXxqHFl1gFBkpPYiYSODsI7NnJjMx8ht/7dgGXb4W+cIQrBlj4CiS7qAWRQJIBNzJAYQo4dwyYfQRU3wIyG+G0+FY3KUAVr8YZSHnSc+Ym8HoJ2N8NlB4A5RevMEohuWtVAPJ9BZAWaL4CNhlw4tL/ZB6Yug7cvk+aBdLDwIXjQMAy2hUwLmoh3IP1T2X/L4iAZFt4wwDOwfBatm78JLDyrgQn2bk7klQ5qxvyIbvwvfYEHyuXsLJ0l1aihdisf8apkauigZ/r77kHmhZQSDeUiZlncBp+DlRtfFvE2vIdrC4XiUWsfiji8b0ZzD99iBOnM+Sxn4ivYnpe/agtvOQ2ZtvvgH1JRX/zy88raJ9rk12rVar+Nda/VAtcjwMcaNbxJbKaXIg6QhOhzlEh65xL1b9WC9LTLwAAAP//PwqJmgAAAAZJREFUAwC/kRQ1d7/0EwAA
::IC:AABJRU5ErkJggolQTkcNChoKAAAADUlIRFIAAAAgAAAAIAgGAAAAc3p69AAABVFJREFUeAHEVktsVVUUXa9oaCITQAcFBFRMpKWKoPGDNRC/IAONxgRSDNoWA0g0McE4ciAEbEqIDhy0Dw3qzIFRMdFo5GO1xvSDA4ofohYNNdomBkrB0nu2a517z733vRYUW2NzV/fZ57P22nufe9sK/M8/YwRULWyYN6u26aVZizYcmV3bZBPGoiabQy5xirs83xIBVTUNjYUK/ARzW2FRtZnjkJiI5VmHqBrObS1MwY+KgdxPKqCq5vHGAqwNMD7Ef2MLiqFYQYMXULVw7TwqbI0zjuCtJdbJBrAa3qedwDrMtfmYVOEFGKZsYtoUR2KfuaPLKrB85n2NhclaF6tiAl4Ao62Os1ZgBlHgBNOmz0F13UbcuaYVK9btxYp6gnZ5YsfztVdnpk2/ktQOgVsWCS/MVrMAiQCzau6kL2UUoayJGbOvx9KV23HF3FspdSq7hAwsiOPWFDm/UDEVl/PM0lXbMH1WrecF+QQDD3FMy5ik5SpJIw9Tf8noErvgpgZEETBKRKOJ5fhi/AU3N8BSzig3lpBEgJQJRmWywsy5t+CSyhlwIbN/aS+tnAlxiTPPL1/J+zug3kgl5fGJe1Z5WRVYCF+Bi7EL52LMucppVZ6Xv/jE/D4eFXgBnOUwXuBxxD7AynlErFYYy57Pf3Q5sO0J4J0Xgep52XlfWPZeiXIWMT9JGdUL0EI5Itbe95o91z0QLuQr4Jq7yJg8EpruNxY/uf35ONrqBYAbymEUIJJ/ip0bRBfjrY+Br4/BV0/nxVXO731u9wJiVbyhXmWw5vuvzIWa+cBaZqhxOXY+SabkefMj4I0PUXJWAix8OXNWR7wAauWY15x9gm+Yo0BLM6i9Gmjht3LdfUD9PUjnlZ38G67hcT7Kei+Daz4PU4UTXpTY5DU07i6H7kDIVG8B+f3z2P0UcW+cYT2tfL/A
::IC:X8+8Es+Hc6llO8v55fNI8iUsUaXbaSUV6P4OePplbY+xfiWwewsgG8/E68yjpDrB9wXIVTerQqhAri9S5vsVGfS6+SyoqesbYMvuEA5YfG02fu0DQOsneosQ8ud03jhh4X5RleenL4b4DkhigKrBMZ8x2XR9C2zepWMZ9rwPFAny4kaKen37Evx6tFhyVlwsKRPXPSM0IZDGC0jVUVVQF1E6n5LbLL/zKLCxBWh7L0bru1nfSY07bluCY/sbMduKubOO8cPblVnGD3dAG3Q8s38O/VySBe9R6kuEAgvK3EPHBbESb7c24sHrihga6MbI0HEK0GLGbyUVEIOyp7XEnurfj5HhgewehC8i74MqkSLnJ5wMHz/PP9uI+rpunOznlynhDfygr12+BWwOOy+FGQwRfu9tTrOmtr8d67RIA3bsKqKj8wdyjxLG6Qx8z+gnb4Hji67/BRyjGMfBP/1bB375cj1OnvgEoyNncj3N+p5WghViFLR3dOOBRzZ78rrbl+DAgYNMtoKImIBLbOStNiUVQK+qgPRdjZUa/ZFT32PgyAs4fvBu9H267II4+0cPVj38FD77vMcL0YWsW7aYcWK+Un7HmEkF+Ad8n+8N+zLGqirjzYe53Pqh9m5mZjBehh0te7wIbqPPzDmwHOBsH5XFb8G5KRWvgovgQZRbVgHjzYd951k/1N6JlQ9tYjU6Mc558zGpwLfgbP8Xfex7U/gGTJrlfYqzZs8pOPA6ZxsUk/HjCmgwPNBVNLMmqjVK5kOjW6XsJ9EqxvDAV0XFFHwFNBAkIhp1V7EazWau10J/J2T5ejjX6yxqjs65+YqhWAElAjTJm9x3ZvDwc8ODPTVEYaIYHjxcOE0ucYpbMfL4CwAA//99O08LAAAABklEQVQDAD0YCapB10hlAAAAAElFTkSuQmCCiVBORw0KGgoAAAANSUhEUgAAADAAAAAwCAYAAABXAvmHAAAJbElEQVR4AdRZb2yWVxX/vW+d
::IC:cxKRTwgUumEQIi3oZgaBYIzg1EmZwb8bbjCkRU0/Ln5YAlmxZJjA9BMfTN8iQf2kiYmAbvpNCQSCZZ1xJIjgGuuqtNgy6GhG7/X3O/e5z/u8z/u+pVuhc809z7nnnnPP+f3Ovc/TBop4j/9MicDC5TtWLVy5s61xxXd2LWzZ+RznqSyIdl6vDHFv1281WEs1p9LbugSWLHn03sYV7bsWtLS/5orF0865bnjX5eA6vfOdtE2DtpNNbetRuxD3dv3eT3QxT7crFk6rdmNz+y5hqUemJoHGlvbWsQ80XoD3XYBvKsAn+2vru+Vn3iZf8F3CIkwJiApVRWB+8/Y2duGo966JQg7uXRcQi/MTR4WtAj2NCgKNLdtbC0A3uw6ypxuJ9nX0zPqFTRiR+UkJ6J455w9671EWdT9r5+cz73fOHRTWyCElcOOeud9n55so9Pn/Y0FTwEqIHCkBD9fuPTvqKNJRop3X76afWIndhhGYt3zLKt4bdl9r6j41rxKfHImd+RLNmrMQy1Ztw9rNB7B+6xGsf4qS11qT5NejLR9lzVcOYNnqbZg1p5G1NJJ6k9RnVNO8pcTMiRHwvrjSa4N11ZOLToGJathNza14eOPzmP+xDXj/B+eCBzMtuZc55i/ZgIdb96Fp+UbWnry+cHrhaiiuJH4YgaJz87J3P3yBSMC67tMv0AMrv4rFn/wmizDa33lR7sWsUa8+KxKzD3gMMwKBCe8ajJVL2NfQcz7SjEXNm6fVbedw2/2LWjbjw6x1Ozz0N5BNIKBJQQ/ruCZiGbSe4PrC5Zus8+R21/Wij29il1XZ60HxVTYXbdgVAnTng0D3KyOyG+6ZhdlzV9y2e1Pp8FRiVEs12WWovnSUaIOYxSAhoKnXg1Kt75s9H3rHZ6L7sc59s/laEg14+qaqdFgNBNgWz50+03mfsVFogJtAOIE7pLu2A7/+AfCNz9TOi8L72LRwK7zhSt5Pmzti4QtFDoEAJzCG2e5rLqHT
::IC:yDCCJqdMPL35458FWhYzL8cTG4DmB6rzWRHDxCDTLG462hkC/PuC8a6GRNaejHFH5PH1gEALRpQWEuAlqMjv2akgtXARPIf2JycQrPglChp888us7f4zLGrmB08T0c7rWv4nCH7L51Dx88ol4Bd/YHNYKpuPZlq/jEdbPdelCYYqJeC5O4hH0JE5bbaHAxPcE7XmkmjntXySuL6FV+Vbj7Bibvz896jIG+M9JwEH66fYhCnYpGyZEgKcq2W6Y4kuaC5JbO9BYtWy4qPVa9qSFcU8+XnWyI2fEXzfxdr7ucpoT0XJ4DAQsunVMAJ6BxhJH4ONrVgGAW1dDzYEeXnpALD/e4C0upv3R/vJR1SqUo68BBx5EVU5457QgDIeELS3xXAKATPCb2JjISeDQhltpGRsubPyVK6jW78AaC0bo7nWPrEkZI1PAZfIX08gR6Z+lZ0kM+yOv9U8O50K25DOue54mTmsWxPJ74Fzf0syZNTWLwK6Ktxu91rgtZYJweHfwSSfL2+rwykGJkznxKP3A8SsvEZAE4htyjrpvpTWGcB91gSF6EqduxCA0FUxnn4UEOhtPJFtnGedL5P04d8C2p/Pl7dtX1pfE4qKGx7OLSC5QjCG4c57BqVClnHOEOuqdJRDx4GfUpJcqRKJp7+UmunkkMAnXzLliF3XXJK1rW6mvtkZbMKsxBUnEL88qeYGiDE1R3oC2blISJRsMlGMTk17PzTYgcHzpXI+ktJ6VuQsaIH1UzycC0+wuYkFjUDVO8Dz9FnhRnWo3t9DPUeBnmPMVmfIpxjtf+NKL9ateRDbNwKDr5askZabeOS3ud4z1qzAkMXDOcOtmhEAjwrcYCt1tJohsfvLK6i5JNoCKAk5ys+SyFEUK1G8vM8+04ZvtwKXTnao2anIrzhbUGAdPMac/kBAdLhLjLWxSrM12fupLtWyu38DSJjXRimxs/Fsnvn0EIlf/mQH/npsDXQyiosCBlbh4BoiTms6wu8B
::IC:mMG2GttqfWt8RPtSiV1iLlvL2iKwqg347v5ARjFZv7ILfJR1ax7C6MApNBV7cOVCKc2nmqiDJ6yHDHYC5W+uvkSOSSr1+PXLeOvmSNVXqNYpxA6ePY+a8WpiKF35PP6rg2h7DEZCtVTTk73nhrKUcQmzMhgBe8gyxprEPlFzaGX0n8dJjNx53Zg3zOlj/vJ8KjZjlK+W6Ert/DLwet9ziZvBHIlBFY2okyvkeIXKLB0BZSTxXf37YYzfGLB3J3b5nWoiqTlOnOrFp9c+hE8tu0UM4xTiSOrn8YHrSlJuPrtf0ArbazpnezeO//xlD94aH2JiIHY+vd91TibvZ1pVqSkbv9aBx7bswYlTffQ3hL/76+BhgI1AwDv+01D5fhlbVjbNBKZpj4+ex8DpNlwbeDHcb32vCVx/H9n7QFs6a+uUsvZE+fSx74USBNqQ8KEX+tbNYXankDSIJ5CpbzgSmwGshvAVIvRB7mIKZacwiCkq7Oif4AkMv7oXAye/jqHzezFyqYTRy4dMRv5xCCPJXGu17Ouv8685Zhb4H/f04uTZ19jxXq4Azz6zA4UCOzJJfcNBf8CcECh49woZwdMB3g064aVTW0lDN6B13oNbbw5AYAzo5RJEZORSD0ZJaORyT84u+2/86zh++KMe7DvQg5v/7cPE+FXse6HHCOgE1q19kNlVS6JmUuu+q26Kx8Mwc5ddoWuDp854oB8K4GKqmUpmVOl6jIsObg5xyeQ2fj9RYCMp2s8tJ06GE1AO/ZlBp6YUOvlUmFSsz9vRL8xaMwKacFN36DoZG1tqXuCqteiTvkN+x/dL78LsBWvw/P4SPG2rWye/857/DRZQpwSu/3toP8+ln0ToEfMZFJ7YH/90Fl5fAM4nw8Dr3W9YiVIjJQBcHOefPB3GnEmmpe/mfocOYRV4SYYAMDZ05pj3vp13TD5EHTqC1I7rUc+Uv+hduzAi81NBQOtjQ38uOe82eef6ve45hZcScV5LgzG1
::IC:1uPadP3MIyyb3iA2YcxKFQE5x4Z6j40NX1vK/yXfDe8neS8UPdm7Mj0/M/fzvdw9NnRtqTApW16K+YWyfXF87Mq5vWPD5+7niayG8/pfzN3Und75zqBdon1nsH1npX4Hfu92M79qrSbo+4Uhe+fL+MKsGNTkzzeH+86MXX25NDbct5d6z12VUKOkmpOjCt7/AQAA//+9Gi3sAAAABklEQVQDAOBvQDNsP4hYAAAAAElFTkSuQmCCiVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAMEUlEQVR4AexZa4xV1RX+zpCUkqZVqbYCqUaprzogqGlkoKnio60mGqupaK1oBVvFRyMmrb/6o6ZaFaxN1KQwCn0kkPZHW21L4YeJwKAt3KGtMSAVUGuicAFRnsKc3e9b++xzzr33nHvvAAMMdbLXWXuttR/f+tbe555AB/7P/z4moD8HYGTn9y4fNWb6rFFj7lg+auwdm6ndUSGdhmW5sAljf3Jq6wSM6px258jOaWuAvsVwuN+5uMvF7kRqwDm2OBV22GR7Pw022V5osKl/COOIhaXLOXd/hHixsApzO0Q0JWDEmGkXjOqcvtwBT0fAWX5BWuxEZIKKLdjsWgu212TIvJxvOrMHNC6sT5OI5coh2bhQlRLAyTdEcbzSsdpwvmKDUHdFsVs5svO2Gwqzp7OQAJvg4gWMs9VWKlRwUGkXLbCcmE19ayBgxNlTL2DBF/CGwul+86gfE9phgXJrSUA0pOMXqq6/sw7Hkva51VJQcwJOPmfqnY533qnysb/3jsfBHSN2HMddyjFPQQ0BfLPfpyA1VHrTALtOD68Br3k0BmOcmC1HJH8pASPPufly3vuznCpu954nIGidgCL/YIzDnfU55prkj5QAF+HrwdmgWe0GX97B+NBPfRanj7sOF175Y3z1xjm49JZfpTI515f/QOyLb5pja4/mHtorvz2PZI3ZYBBf3he5LNeOEOCVv0jV
::IC:hypNyTTPBW3FJJk/hrcdTu28Gl3XPkF9DT49fDQ6hgwF10uFByjty8/lam3eMPmDFMWjjqG29imd1yR7XZ3uLxxBwMnqZ9pBdhAwzpf8RSHvlADejTOj4E20t4mOtvoSdtP2yWHHY8zkmTjtvOuhJA+naM+xlzyAocOOMzzCJjEjeXi7ET/9ZyZDclfA6dtebHECM3E5AVmrtf24M758O4aPGOeryWmqIKcdNvsE7i0MZfgC5nzc++ITGwjgsaCPWfDF1thnqM5/Sue1GD5qPJSwZlmYww63LQyndH5TOzcRhgygkEpke0mvgGfGV7ZV/xPDhuPUMdf7Sseki6LqB+GBSWPyDbQtLMLUCnc+7tNHdgX4DqDP8YXqWuqTR0/2ledQq/hRoEcQE0vRFn6NY5LWak6AshJLrfTxnx+LmEkfTXLcyWOZlz/BrfArbtnzkRLAfq4xu5zFlWusYcd9wVyqvq7W0aCHfYaYUpTN8Rv4ZGxKgONFzURM+t9576u19Zucv9ucioGyv3Qq8JPbgG9dTNjJu6ZoP2HyWIW7Fq9jhRwnZZIRlBKQEMI7FHpeR16lT9lcT4W3k6SlBsq+4RLgoduBztOAKZOBPzwEnMt+2X4CKXzSQVrZOQKYilhSatTkm41sFth291UNTlHlB8I+l5W/8dKQRqankJSy/UDcrL3h5oOtGL/GhRVrCTAvs2qhVQHjRUMpA2H/dLqBaHj8ez3z4p5F+/vBCqrXSmsMsp9BxyycGGxDW9V5Ajjc7n6w6/WBxsuSF+TfLkG6Z/367eLXOK0lOaATYOxzNrlSF3oY33ywpfaBxG+6DBh7OhcvaEq+6fo2x0aw10pzCFtGANH6+6MnJzexy+7gwfqV/LcvJ6qC9pvFwK8pdsoIr0gLOZrgrokne2QE0OG/BsFfAu4AlGru4ausYZRDYd/MxG++AoV//3oDEAGt9mkXfxinzVICdC8cd3C8WK6FLmI/VP9ndwJ/exxYRFE1
::IC:g7+ZHsOftrLkBXLmU0Cz+QFPK9z5uNaVpATIgC6zdVjWppojkyHkyo+k/Z2vAeeNNtMet9B+jITIyI+rtx+fIU+xPMDkFWk2P4sThIx+5JERkFQebWhjnL8C9TqANAzJ47wvAo/fBdSPDbZiydAGNX8R0LuufG5YI2hVuB5/qZ3slhFAR0TJtzJbiYpraY2Xlr2aYGXXi0iYdTegcYpJa7xOiGLy1YuSn/9X7w3jpeWR1nzpvF2GV2Mk9XH5UgKcVZ5fTtSgNLPFOIcgvZc8DbJVrTISxvEkzCYJmitR8lO/IQiNMu8vgKR+/VZ2wNwKv+Jh15SA4GhXG/ssg2lOMk37B/x/pVISzgCeuAe4lYlLOK2hae48Vj6sZ5qjTHN902U2/f1tKQGOK2eik8BfzdRXa6uCzeTen/u7WwRmHEm49cqiiPdpbrO1m8Xaxe90XP122aew/210db/9tPmP6Bqbj5MXe886BSh5Wz7ZSkRXguG2m+aE+R9WK/jPshl4d81caD3zcyXTfLAZBrrSON8ybeHXnCAlJyBXfV48RwR5oQsiMa0G0QTbdGLfPZsn4fWwVXP97AvAqrVMge8Trb9jcwX33DIeZ5zQ60mQn5Jfv37/PMa0z8XSfi6PgCYlgFt79ljxfLVRYIt6rqUpaKXbIaGbyUvy66ovkH/+/VP47lXA+uX8WBCxFMWK9jXcBXjNz0mm07hWR3YFWHMmwydXNsY4wXSBbcwTSLv6Ln4VVkpOwtzngbl/QvaLkqxL5RHy+eDMabhn6ni8+vwE6GqU7VuG1/x1+XBZa7kTQDsCTwH4l2xfYitKXrgkSBpFM+hkK7WNBB5xDk1bhbYIKJuXDmRHJPzo/tvx5ooZ2PR67r3AyWy2r8ATMkfLQ0WDjZ0Sm5GMAF4uR2qdtGXHN3+J3ffRbjBkwuGm27G//xgwh9WWqC8pmy8IxFfTRIKuRHVdNzatnWv7hvl9+3ajXfwut3hGALeKPF0ikhaQ
::IC:2Z7BYO/ZsTEpOxVDtl6i1Zf449EYn/NH4JeUyhowyJbM03jNC8JoYZs04Xxsf2cFzjmpF9V1cxHG7/lwYw6vnxrw2t2nK7NpJC0lwJFKL3wPgNWvsenL2Ts3rwRfrqkwZH2BkT/Y6kuC3Z+4xiYYC5VOwvSrgbf+PgNaf2d1JdrF75hfWDQlIDhYk6xrPZbIdHg4fPDOC9yMIxkSUKpDbofdmmldiftuHY91iydg+5u/S4YKTdI11dxOCXDMxInKRLtEKzNHv8vZ+3a/y+P3LMK9HwjN7Qx+q4dI0Mtx/0ebCXWfVcXV4S2yw7opAeGecAWLyfavBM+gbAvosrKzfcN87KyuYI8z/BB2zCQQr5OhB24nyxSpZSsqeHjWXBPF9W6AHW0PRnib4dccSUqAE+WUvFZfogyK9JbXHsWOTSsU9qeBe+s0cJmDtrWGADaTR2Z349EnF+KRWc9hWc9qwA1BHqf6EgGs12HdlADvYAbWaU/v31vFpn/+ENve6NYeh1yQ+1O1r7qeX4OJTxWXxPv30KM0hlCH1h5+jdZMaYKPq2LJ5e6PYxlcG/b7G57Df5ddh20b5mHP+69Bv8k6CQcj3Npw6aHEn+heCR172UEenMn/N0MfsTuKfrna1tWwRkoAv/n5seoQ7k1/dd/e97B9/Ry8t+oOvP3SZXj7xUl468WJB6w/2PisYVTyS3t6sXfbqzziqCFBJ2BS13iOi/uHO3LMldPYMgJivEwa2WJu5JmkwXakbPBud2Pp8gr0bvMnMeJLr5uwszZpwnhEUT/xKtdkiZSADte3yHy+9Na1x5GyHeBibS4xJHTwBPRUak7BV7rOB3JDavrgXz5GU/E45Eo7JWD7pleWOBevzb6ndacKhBeb41AqAxyP+Wn58KxuI0HX48rrZiDu8yfAMLXef+1O5srcraUEmIXoSTFk/QLmavxHKk4QS3kKlPhLy1bBkRD73gh46jXHWwt+5WgO/6ghYMeml5+Bcz1w
::IC:/t7bmXOeXVAHG0c47vbzzd+XYCQuVR7UrfHFPZajz92eNQTIE8fRvf4UOJpeImPP922TOnuwxOO4414mVdMaCNhVfWUV37pTHBnV8TpWtHKy3GrSR/ZPYnn/juo/FkYumsJvA7rzlc/1dfGiwWFHiKcoJybT0BpOQBihCaz+hXwD9FB48vnkqdBdY29w2LHrUQ47qpWFIa96XUqABu6qVlbt2lyZyKT535tYG6nqDGSaBltm60SAr5CgYX+HP461TPyuXVsqE5WDgSh5NCUgzNm1pfeZndXK2YjdFfwymB3zl4IbVJ2jZcIzUagPUzx2wtITx5iNOL5CWIU54G+m2yIgLLBz6+olu6u9M3dvWT2RG5y0a8vq6KiQrauFZeLurb0zhTHgbUf3i4B2FjzcYw52v/8BAAD//1S9NLkAAAAGSURBVAMA9A4dvIhDVC8AAAAASUVORK5CYIKJUE5HDQoaCgAAAA1JSERSAAABAAAAAQAIBgAAAFxyqGYAABAASURBVHgB7HwLtGVVdeVcjyoCRj4GFaoKoxFELShAcIh0TPy1GtNRu0eSNhHjB8QIJNjRHsP8lEFMBiaCRnto0hE0mugY+YzR/hIT7Y7aibH9VPEx/hCNH1CxqvhXgVTVPT3n2nvfd+55995z73v3nnvOe3uz1l5rrnU+e6+z99r7nPuoJeSSI5AjsGEjkBPAhn30ueM5AkBOAHkU5Ahs4AjkBLCBH37u+saOgHqfE4CikDlHYINGICeADfrgc7dzBBSBnAAUhcw5Ahs0AjkBbNAHn7u9sSOQer8+E8BTLtu09YxXPG7Ljpe/YOuOX33dth0vf+e2HRd+lHw99e+Q7zxxx8vvpywyv3zDxyCMhV+9k2NBY4NjRGPl5e/cuuPC19H3Ao0lcEylSbOe5LpIACee8YptmuzbTrvwbXxon9+297sHrNfbtVQU7zUUlwPFSwF7BgqcDuBE4qMLYDMK1jQQe53xxoxHgWIzx8DR
::IC:fP4cGz5GnsEB8VIrcDkj8l7rHdq1be/3DvjY4hjTWNOY4zGdp6Wu9uDEMy54Alf015M/X/R6N7Mj74XZxQY7GzB4sSgz9nAgxyPEAXFcTBkP09jiGNNY05jT2CO//sTtFzwhXrhzgn3pTpsZ6JOZhV+39bQLv1gcWvoMF/Df5ap+dkGF2ZvEfE094xwHDgbSvOOAszn+fre3tPSZrae9/IsamxqjbZ9R5fZ1IgFsO+3Cn2Om/UBx2NLXDLiciXs7qFAiS4aAschxWGwczIrtfAyXa4xqrGrMogOl1Qlg26kvexFX+8/zHe1DzLTPLbi6U8bMzre2jBkEUo4Dg0BqTxyey7n/oa2nvezzGsPUW0utTAD6yMIsej3M3m2Gs82YW528ojlKRJn9CKHI8fA4tGc8nI0le/e20152vX5NQAtLqxLACTsufPK20y78Jyt67+VqfzpXfl/tqQfJ5b+vM9tnPyOgOCTO8QnjpG3xAE7vcUxvOe2Cf9IYX2QeqN67FQngwY8+/yhO/LfxZ7tPcCP3VDWSa5mEEnqWjECOB4NA6nIcDPbUw4riE1v5U6LGPLuzcFp4Ati244JfPHzz0pe4ll3Myc81LMSE32+p0MpalHGIQoiDIpWxotDNeBQXa8xr7OspLpIXmgC2nnbB21DYXzMAJxorwPgfvFisg0S0W5QZG1Qsx0NhIBsZjEaQ0sBitFCQjAyiIKWBxWihIBkZREFKA4vRQkEyMoiClAYWo4WCZGQQBSkNLEYLBcnIIApSGk4sOPa3aQ5gcWUhCeCEx7zkEZz8n0eBi32NL1Qzl2fJkOQ48EV+A8UBF2suaE7MOw0Mu37jCWDL9gt+ZmnTYTfC/6oKoZTSohscsyItY2oDmIBEK5hY4WUAE5BW2mlxOysSEfL5CGUgHgQkdwyVNJKynxEYGgcaSfSidnwBZy9t2nSj5gYaLo0mgBNOO/8V/IXmI0zv+ttrvcKNZh4kGslycLGUGMoyZn+O
::IC:76gx0LrxUWzW3NAcaTIHNJYAtu644HVLsD/xbFjOjNKHsaIwzJ5s2Y9+LFNMyhIsZVzV6c7nMwjVuCRM1yLiozmiuaLbN8FLTdxky2nnX4lecbl+w/f3O77rZ8nvHjkO3KHkOKyYF5wrPmdmODlHXWruCWDraee/xQq8GtzfKLkCxv8A9DFVsPRx9hvDkeNjMMWB7HKDjQ+DvZpJ4C3s/lxprglgy3au/AUu1WuYr/jeFWZ8Sa5+bqfuso+zfzAeXCQZoxy/OC747r5R4sOuXsokcKUe/7x4bglA7zFM2q9Ww00VOUsGgZTjwCCQchwYBNK4OGj3vHX7Ba/jYXOhuSSAE7a/5BVFr+fv/MrbesfJkhHwXU6WeTxwDHB5nzgO6F1+wvbzX7HaDDDuvJkngC3bX/IzS2Z/YnyD4w5ANbIEcjwYActxMI0Emz4OS4Y/0dzCjMtME4D/NZPZB7nQKb/ptTVLRYAvrZ7zs1Q08rhY5TgA55bPsRkmgZkmAFuyv2Vy0x80gBJh5UeWDAYpx4FBIOU4MAik6eMAbF7iHMMMy9KsrrX11Je8jd+r/d/n83cbbgOy5Lqf48AVP8dhZnMBxdlhrk02c+uOmkkC4Ee/XwTsYrCYeW5jdpN0Ayv0sZns1sdUoGJmEoSSFiVNA3ZEe/abGbxEaRawmaTFOPEIx+hjMwNgMDN4idIsYDNJy36PAyMUpZkRIMbFogSoQMXMJAglLUqaBuyI9rX5i8Iu3rb9JZxzWHNZcwLQP2xgKN6kDKfWBBkyvjDTfxR88aGW/YpDjk8YBz4gWHHvWCguSeb41MWnZ/YmzT0P3hqqNSeAwzf13gDYiTHRUYWXPnYEZj6EYlFEGRCyP8Ujyhw/DJR+PHJ8PC5cdE8Mc8/hqqs1JYATHvMrT2bi5tZfGVttYBYnMY/Hhd8BHdnPOHkc+BncZR8TDcTLQ1aKV/YzAqV45Pj048FdwsUnPOalT6ZhKE1iXFMCsKWly8JN
::IC:YlpGljkeikAeB4oCGpgPtoQ4B7GqsuoEsGX7S16AAk8Fqz77sqYUHTljPpQYC8UpxyPHQ+Mg8UzGQ++pW7b/ygsY2FXRqhOAFcVr4IneK96ckoRgBCQzBhQHqDAYJGSMUBgMEnI8EAqDQcIq4lEUS6/BKsuqEsAJj33xi7iunc53EL7r6/2MiNlMmAbSMpZNTCNp2U5ACudm/8q4MDikHB+NDTGDQVoZJ/nEdJI2pp878NM1J8s5YFJ9VQmAiepSJSpjpa+zZgaqpChL2FWvdEj2M0gwi3GAwVWvcnwYDQWBMbEgYfDQeCWTqaItShjc5ZVcpoq2KGFwl1dymSraooTBXV7JZapoixIGd3kll6miLUoY3OWVXKaKtihhcJdXcpkq2qKEwV1eyWWqaIsSBnd5JZepoi1KGNzFyoBLsYoydQI4/jEv+jmuS2cz3fJNhlp55ZclY4YmrkQ5Hh6L/gqd4zG/eKA4W3Nz2hwwdQLgV8cLmW2g1CNpZjCwRGlmGTMciHEwy/GwHA80Mh6WcCGmLFMlgIdsf+HJTOLP5foWMhlvpuyeMd/CtPPJ8cjjYoHjQHNTc5TDcGKaKgEc1rMXKJsn1l2kV6Vs4qo9YfnECVelfOKqPWH5xAlXpXziqj1h+cQJV6V84qo9YfnECVelfOKqPWH5xAlXpXziqj1h+cQJV6V84qo9YfnECVelfOKqPWH5xAlXpXziqj1h+cQJV6V84qo9YfnECVelfOKqPWH5xAlXpXziqj1h+cQJV6V84qo9YfnECVelfOKqPWH5xAmX5WG9w6b6SXCqBADD8/nWz0SjWreV9PWftmWcrFwXac/+EIccnxCHMDo0KhIOMscnxGFt8YH1nq9ITsoTJ4ATtr/oCYBtN2YBSq/BMoiFrG+lwuPK2CoYFZz9ikCKClgGsZD1rVRy/BgBkBWVIKUZLfAStFCD1qCFGixBCzXWh397mKuYqEycAPiu/xy+4JGYu/09R5I5izqN
::IC:YaWnzuNkjFiqjgtZzY/jMS55hNMA5nEDOJ8/GM8cn8F45PExGI8CwuTnTDT7edDECWAJ9mwmSPQZLFZiqn2f7BsIbzr8CDzohO142PZn4bHnvhRnPvM1eOLz3oCfev7b8LQXvhNPf/F78PQXkSUTZwyPy5h4PJWx+2nG8In/+Q143DNeg8cwtg879Vl40Jbt2LT5CGzU8eb9BovmWWJCtxMbimcLTsJLkxx03Ckv2sas4r/9a9XWCr7R5TEPeRROOvPn8fhnX4af/qU/4wD9TTzq8edhy6Oeih874VQ84Oit2PwjRwFLm0K4wkYo61PEwRi7TYyhYvkgxnQrY/uos8/zWCvmiv1JZ/4C9Cw2+ngc7D/O1pydZG5PlAAOXyqeHLKLYUAK0AT+1o1hUsZh9nR8x/wPOHYrTjrrF3Duf7mKE/+1ePiO53HwnQQVdSlLoMk4HP3gk/CI05+Ls3/mtXwmV/LZ/CIecOyW0AiNO7AiQY0aJkEjCevQ73MW9WWiBMDV/ye1dFHqpavPfCN1PdmT1LHi9eI/9vjHYMeTL8U5z/lDPPy05+KIox6q7i0z41yUV7aMl2OjuDQQjyP5TH781Ofiic/9Q+z46UvxoOMfy0VRN+cojA9nvY7P1K8kFXzqP8mw19JECQCGc8ii5Qsyc5Icu2RFcuwVASmp0MkJQ4WAJE0uqEoYKgQkaXJBVcJQISBJkwuqEoYKAUmaXFCVMFQISNLkgqqEoUJw7ENPwelPezXOeuZv4yE//nhooYguiYwZIwUiitbE4yEPfzwe98zfwhl8dsfwGXr7WJHU3MAEJNddsiI59oqAlFSAgIR+ISA5dMmK5NgrAlJSsYDzz8EEpT4BPOWyTcyhfP/nYs+cqmsSCxAxw9Kw3vCmH/lRPPqcl+KsZ70Wx207Uwk1Mx91XEg7Ews9Oz3DU574Umw+/IHrdrwOnX/A2eDc5fQcS7UJYOsP/n2HKX3xMhtBHv/In+Q28o3Y+qin
::IC:sceZ1kMEtvFZnvO8P8IJj3ySd2cjjGN1VHNXchzXJoBDvUOP5fuEZ8/1Lk/hqv/Y//AK6MszF7zBlY5RHFgBM+5UfPRM9Wz1jNfjONYuoNovzV0O07FUmwAMOFnvvpRYr/IBx2zB2c++3Fd99REs6i+F99mlKnL2MwikrsZn2ylPw9k/ezl/pt3iz1b90DNdl5Jzl49qLNUmAL7sP8JXPl4mZBhauDySuAIw71Dpsv+Y47fzg9FrcfRx4ec89YVdZd9Uh75Ky3ZFYX3EQ8/6rGe+Fsfol4KOj1+NS2c+niHz8xE0j6XaBMD4+L/5HzKkwXi55YxpcN0AEswMBoACQRpcN9oA6gYD4DaA0siSZIA6MUBJBiiJTZIMBAxQkgFKI0uSAerEACUZoCQ2STIQMEBJBvzL/uOe8ds4/IijiTJtpAhs5jN/3DN+h2Pg7P54MDMYg0ARpcF1A0gwMxgACgRpcN1oA6gbDIDbAEojS5IB6sQAJRmgJDZJMhAwQEkGKI0sSQaoEwOUZICS2CTJQMAAJRkshhNZj6XaBMCX/+M9szDNrCd53LazcOpP/4av9Oxalsz0GzEOGgMaC10e26Parrk7dvbTWZsADPZjPI5ZxSQoXVB2Fx97wnac9pRXhY6kOnQnISBjDJR1HA+NhQdtOdW7q9VbilnocBQw6x5mi33uqj+juDYB8C3/aJ2sLBOkar0LcsmgqlWDgitoN/ARR23B9if9uprMBOkiSDaf5AaXrEgZMwIeB1YkIj571QQkaesiftt/8tdw5NEncBx7lyhD77o2vsvtZQ987oYeDa9rEwAMR+rUmAAJhYCuYv0UlN75mSGhkqWiAGzkOOibwGPPvWg5BjEYUaCT4z3OXYwp9QmgKDYr5/sOgOmFOwJejjV1pklmf+YZ1R3Aj3rC+TjquJPV7Mx8bPGR5VjEWBz14JNx8jnnd2p8cyaObm9Pc5fuMVSfANDPgQg4JWCjAAAQAElEQVRqN/Hx
::IC:P/FT/J3/6cglR2BcBLae/HQc/xNP4iEc5ySEQQ9IdhJjbJkgASg96hrdlZsOfyAeedZ5YaVjV3zlyzLHIw7p6nh45FkvhP5/EG5sNUq0Ae6wZNPH0AQJgGd75uuu/Ikzn9//rd+7worEDkUiIDlwyYrk2CsCUlLRXwwQC50kBy5ZkRx7RUBKKvL5HgL0C4NDcuiSFcmxVwSkpGKW8fPrsiJBRVLfAzRmdB/ZOi+9E8Or+gTA9Nh//6euZaNL+JgHn4ITuK3zpjMGLpX5xcTK8n0bcV/PfoXGV79+TNZhfPp9i8874S0nPR1Hcey0ebxPNA/5zMZRfQLg508SwErZ0aWUjuCHnfo8qLlgyZJBIOU4MAikujg8nGMHGuc6UJLndA6rzWO4PgEwJZK4EoTvjSEj8oo0MmkGu5QWYv2d/4O2Pk5NzsxnxEeU4zBFHDR2jn3odo+ZKp7a6vE+tH2cquOoPgEw+5EAVqROya2nPMvbCxVvPJUsGQRSjgODQKqJw5ZHP1NDH6r8UFak7mCML7UJQO8ZWvt99eBbYVfwkUdtxXEnPkGJOzOXBn9+WU49FjSGjjx6SzivRePfn+cE7Rk//YHaBGBKfWSLVzLqIBtCMeogG0Ix6iAbQjHqIBtCMeogG0Ix6iAbQjHqIBtCMeogG0Ix6iAbQjHqIBtCMeogP/QR/C3XEAolCTTDCwEJGSMUBoOEHA+EwmCQkOLx0Ef8VFIp5TFKeAlaqGUIWqjbgNWGcVybALT688VHucavM4C1otDTRv9DHv4f1Kw+K2PGprotYz5OPr8UkxyP0fF4MMdSGPcaOiFojqm6ZBCDbJ+fvRpLtQnA4ulDJY0kP2KopJHUuP/oBz8aRzzweL9vrnIE1hqBIzmWjnnIo/0yA+OZgLTSTovbWZGIUNoxwIvbWZGWMbUBTECiFas+HzWlNgGElYH5jdlOL0J9rAsTkJj22uX/sa1nMCd7s9TkwGyv2trnjENc+Fw9Jjke
::IC:Y+PxoC1n+oBSrHQgwzaIZaCTFOyMpx9XtSe8Br9fd8Lzddg4rk0Annr4G+gKqasOsytlyb5A/zHHn667B1Z7ghbqjEMcUp3jkSIR5Ih4HHv8DkDjWn5JsEgmXJV0Dxy/KL/aMYbrE4BSWof4sMOOwAOPO5lZ2MkrJV1tCbLkSGAQSDkuDAJp4jhoTGlsafXtFPORj6P6BNCFLFfKrg887iQIljudcTkayPHBYJl0fGhsoTwfdJky1oXKuA1+tWEM1ycArv767V9Zb4X0ZVXv/8ylw45bgP9Hj/1xNdU53t51Ni9k+9BUt2U/Q5Lj4WNhkvHxAI4tHdyfB3EA9bEuQu7jOfinvv+YyS9XfQLgUQZjDdbtl0cevQ255AjMIwIPiGPLOBN0/a5ItXUUT5AAuMIrk5Glcc1wra3yiB99KNun1pG1urHnFMFGhRR02QlIGSsWYgaDlOOhWIgZDFI/HhpbHFXEwdqF+cBujKUJEkBX8lxo5+EPOM47bKq9khK5hF31KvokSthVr+SIXMKuehV9EiXsqldyRC5hV72KPokSdtUrOSKXsKteRZ9ECbvqlRyRS9hVr6JPooRd9UqOyCXsqlfRJ1HCrnolR+QSdtWr6JMoYVe9kiNyCbvqVfRJlLCrXskRuYRd9Sr6JErYVa/kCBzGlq2j9R/1fwqsLMfXGs96XZCbDj9Kr0l9ZsNdr0rvS0jk2T8kDjk+XOsrcfGxxYHksVmAXM19Q+oaXdfuAIznlj9sth1v2nxkzNDIEqHomUnLUlHAqsfFYXFsdWk+oKbUJgB90XT2jMf9ANNQwMqQZVzSdQxv7MdJFzd0PpY2+4ruyZsVKWMGgdSJOJz6E8Dznwq8/nzgf70+sHTZxIvsh5nGVhznCxrf/Tk14f152FiqTQBmBjMyyAaYWWCAUpywZBlLF8tOBtnKWLrYYEYG2cpYuthgRgbZyli62GBGBtkQSpIBgS54SfYk3cgq4aqky6lqT9idrBKu
::IC:SrqcqvaE3ckq4aqky6lqT9idrBKuSrqcqvaE3ckq4aqky6lqT9idrBKuSrqcqvaE3cmK+DRO/Pf/PvD7nPi/9DRAmB4n6bKJ38+kIOmOVPF8V6vSjayq9oTpckq4Kt3JqmQ3M5iRZTYE3bFRL2PpYtnJIFsZSxcbzMggWxlLFxvMyCBbGUsXG8zIIFsZS0dtqU0A/YyjVZzpt/1YO5PI7D6bHVY+b3u0Jz37R8dGMWooPpr0Yt5uIlICGNgNqK3DmFeb/fOPOwBemMT4NYPDvNP4ne5+DMFYqk0ATCp+ASaZ4dKtQFv8iCW1O0JknCIRZFvi8QGu+lrhQ6smr3+ZuwSdm85oqj8rxnlswAp7bFAUWJQ/Nm+kqE0AzDc8mTUzLPMPMx6hv89HSX2oPR3fsD/eLrRTbYisbJ18khnz+cXYLCoef3AB27BG8muwH009T78PA9aX1Ns0/vvtYkzUrrrw1iYAQDnMvJZuULE+hmvL2KBiboXXBlCqHiZlE8/Kz1vBS7ggMkYoLYvHLz198D0/NHL6WrsHcVPPOYTR4u2MDQ6sGrRWpWziqj1h+cQJV6V84qo9YfnECVclasoECUCphDsAZTqmF2nKLC6JpYsTdsljXS7Cz+bqtpn5VFoaC73DawtfMzYndv/ByxrsK8c278Y6BpdaGfu4p82lBiH1tfrXdv74ME6QAEoXCOll2dBWnNqVZXhWLYqDJv4vc/UPDZtd3eQuoN/qFNdkaDtO7SzJyRKAZzKe1QVZSsze3Iz730MWHQ9f+ecw+TkysYM/IzbSP93Mb0SlK5JNHUWTJYCRnzBjymuZP7aq3+eM+6FwZRHx0Ar9gjlNfnVK15cUz7t/aNl4r22PgjKC6xMAs5x+g9Qy0gXJ5qqpQ1mvY9nPN8q4K6rGYp7xmce2vzymdzySaES/Uj9n0T8NrCbnwZrvx7CMo/oEwHRKAliROiGhwsaSoHZDxQGVknTVq0E7EXSeu7wChKFSwq56
::IC:RccQ6SavNrZfk98nKMMwdyrF21WveNch0k1eTef3U1iRoHHRaonxpT4BKKvqGi69UiLlMiJqH/Zsz/ZmqedDDo9IC4k/t6bjoo9+L/iPfCBzpi98g33lPebdPwWRIfWbhS/9rnrVSsyYjKP6BMD0RkLIdNQCtRcjl7ZEQO/8TUx+9VcJQHLu3PbxX21fTUBqE4Ded5TZuiI9QytFk7UaZMzFibFoOg5NTv40xpt43k3Og1nMuxSbUbI2ATChaPF31kXajlMbJROrzUmXzFhRWOZZx+N0fpBrauVPvXjf/04a+mMVscyyf7pWYl0+6ZJtxGrTOK5NAHHx0ALCpcTJddmlSCbOOMdHY6Hpyf9eTn7dN4+/leNv3OSXrzYBlDObUqtw4oR1IdkSli5OuEm/7tVnb0QfQe1BuWR/ORqYRXw0+Rv74g9Ak7+/+jfwPHWLxIqXdDZDKlQJJ04YLLIlLF2cMN1SoUr2xAmDRbaEpYsTplsqVMmeWBg1pTYB6J1Hn5DLUrq4ak9YPnHCVSmfuGpPWD5xwlUpn7hqD5hZkMuB3gczNxsLvfef18AX//KYvuHrzfZR4y5xGG9hsMmWsHRxwlUpn7hqT1g+ccJVKZ+4ak9YPrFwOVbD9NoE4FnEUworEvRXUEnqiq5TKdvdpkr2xMSkuZ/P22VqPgKa+Oc9o9n7vvdjQGNf/1PXyuNcNh/TVMp2t6mSPTExae7jv9wO3rqO6hMAE5zerTybuM6K5FhXd52KL7cVSRjOpdKYX/cik3TL/v0zDo8sPa8ZxmNRk/8vmQCaf74MICkEU0FMTCPJ7UnS1W+fBmOyJ9mEX/cYw/UJQFlLF+iaZJu9yV4RkFz1ioDkqlcEJFe9IiC56hUByVWvCEiuekVActUrApKrXhGQXPWKgOSqVwQkV70iILnqFQHJVa8ISK56RUBy1SsCkqteEZBc9YqA5KpXBCRXvSIgueoVAclVrwhIUnecBCxi5de7v+4Pr9gY
::IC:kqteEZBc9YqA5KpXBCRXvSIgueoVAclVrwhIrnqVQAckmziO6hOAMpfSGKV+l/QM12LMZqp13kzXmW1JATMSbkuSjgGc7Elm//C4leKj1Z+wMdKqL/bntoDn4wHRCGMD5jUf+FWDpKvHDq7lfjVPpj4B9FOsRc14ycCqEa2Sy1iaRY8hFCtho8lKmJDIJCgReRmDxdwKrw2gVC0JL0aLK8uVLatDtewfGpa+sSY+5z0TOJ07gP7xc1b0wU/v/f3b1LRv5YDonxmUVZ2vkwKrRv8mFjUDXDOvgw6WMrYKJuTRsoIy8TIGi7kHXhtAqVoSXowWKcYqsGqCsTRBAlAm0jWWJdMTDcuYeWoAL9LPxFxO0q7LFpNoxnxYs4iHVv4XNvzRr7zyL+p5prEtyVAOjPuE5RMnXJXyiav2hOUTJ1yV8omr9oTlEwfMJo6hCRIAYmZZloglZZiqjO4V56Xj5unv3yMqUSA1JmOEEgMRBaaJjyb+C7n6o8Giya8dwGra682MJ0aBafoLlf6JAoGTqSqDF+kWKyRiqZ6XcHSvOG+1/nS9YbI2Aej3RGeeHSRXfi4hyi6OpYtb42fuY+PYpP5qP6B7O8cck/3D4xZjqg9+TU/+v/go8Jdkf44Lfz7zHf+8OuOvWmOUkp32eeb9JubWZwDX+HnaWKpNAGYGMzIvYyZJdgnaxWVMHeQF+sHC27MGWwKoGsAABrBVMJD9jAlYXLBK8TqD7/tNT35N/PTez6awVVjo8zHwPwbEAFCQLTAQZRlHGw80YCF+1JTaBODZJmWZFbKSpVrhV5sis/NsEjNqxh6HNcaj6cmvlV/sbdcOZI3t5yWWxwIBaRWYqzAbFOaFxlUZV/XF+xmysVSbAJi8mLnQGUYuc4mAJn/TX/y1+s+lM2u46HqbD7UJgMmOWVKZLWWzLkg+Yab30Ha1dyXzVYr9WmlP56zWr/8RRh/J3ngR8I9XBv4j6rKJ13r9RZyvdv9Kwx/9/uIf
::IC:Rz8bxWC1z0fnitd2/nzmw+CuQv1f+304E8ZSbQLQuwtgUOZzCZUWY1P7yFGGdiO2f1lixv4zTgY+ehVw5cXArzxr8PdxvTvLJtYxPplmfP9qP2fVP7VZjAaLJv8N3wg3rPYr4Vn1L12vKkde35tlCMdTthx788ZUtQmAOYins45pk1q7MVd+NtBX96bkGznpteLrfpOwJpRWVR3rYaXSRqlEJWbzGiNN/vTer5u2Li7aOpC1WnONlsZmclZ4QylpcXtLMBs3lmoTQCnH+YXajr2RDVZa0bXCT3tLJQGd2+R79TRtVLvUxmnOWeuxafKv9TrzPL/t47/avrpY1CYA5TQtp52R3AEo+TbB+jBWF+A6v14Z9E9oNdHeae7R9Mr/Hr7zi6dp40KO1QrPG896PszrenXjrzYB+AXCCw/ii0/7JeZftDq+iO/6s7jTlZcAq9lFzOLeteO8zAAAEABJREFUw66hvumbxjDfPGzX3wRo9Z/HtedyzXU0HyZIAHFJjZlP7zfaEbRXsmVssh48E7VEaC61WeJZTX42y0lJQNtugVm2c9rrafLPum9qwzjWyi//Ivs9+f05uLyhXZHq2WieIAEYQPKqE5It9XbOT77oZzCXclXcCSxqgVG/FjH59Tf+Cuii+j3dfTm4SNCk6ITE2FKfAJjtSL6sdkGqjfNmbYbGRnUNzrQTmHcfqtfXO3/jk/8fgPeQq21pM9Z2Uu2bpZzr9WrGYn0CYJYjYZ0kPMyizPv92HcCJ8+ipZNdQ/3R6j/Z0bM5ShM/bf1nc8WGrsLJQMJ6mQ/1CYDpKXyh5CZAS1/LMZun5KyWBhlf1ShmhjVhMOeiJKBvAk30p+mV/91c9d/Nr/79vvHhkGb2fPy6fD4ueWGXM8JqZJfmA7s9luoTAF+QLKY706Vajtk8tVItDtIbjZljNFDe9GvAmY8KN4rdwKz792J+z2gioYVeAPrir9V/Xv2ZdXyq19MDMBgiURpVo3RiZe3C
::IC:GF9qE4D+4kkZL0juAphO243ZRvaZzVSyDjxjfB1/tuIlGyHfCfB1YB790crf9NZfqz8X5fBcqHi/GEmXncA++tl+SY41NlzaaudHOI9X8OvM/noM7ViqTQAWT++KVHP7bY1KFKhm89VirWK6T1P8Zu4EtEqvtr3D+q+J/+JnN9WDcB9NfsVuWHt0xCz7N6/r9duuG5DbjtnEsVSbAJiUeQFmKNZMe/5uzTwVZMxarcJsMJulps6Nr/uagtEs63Vg4JvAGvqplV9b/yZ78O6PAOJ5P5u5X9+D1p354M0dU9UmgJDhDKaLMEW7JHLZQqxmzpu1is37HsOu/+ZfB7QTGOab1KbzG1/5Nfn54W/SNrb5OB/3LR7/1fbVxbI2AegdRUtpZyR77KvAnOVv/A/eYAHkSeAk7bnI2gWwDdP0t+nJ/+ec/GI2VcPId47TtLd153njuQOYgVRA5j2vODzGUm0CYLJDl9gzICsSVFyyIgl6V1StFWsXsIhXAXXizZfy1wF+GJTu/WBFElTXoGoY1uQ/M56HBorioy/+o9qjJng7WZEEdShUtRWrbZ1ijC/1CaB1KZgd8uw7XMqlZcZlPGReeFG7AHYL2gloMns/+Yxc0uFyCNZHv5c0/dGPq/+o9rh9THvb6tdY0srdGckYj6P6BKBUzHd9z3qq2o7H9XYOvt946xwuOuElyzuBcado5W968mvb3+TPpeP6P1Nf28d/tX01na9PAEzF/fcUpb2WYzYvJOi4Cs4bX8tfBP7bgpOAPuyN6qe+9jc++f8e+HPyqDZ12a7BNYv54NdpYj6tOQHwAkoqFFr/JVovBxrpgFXqBFWnGWK96y4yCfyxvgnEvxj0vqli//RXhC/5WYHmWBNfq39/kKRbsz1JddlhnJreFenxHlHV7wB4IhdT1vzqrIxFrROYjSSxtWo3BQGJynywksArF7gTUBI4IyYB7yerplf+d3HV1+TnrT3ILhlxl6xIRO7yqtOYPeFv
::IC:Aay9K1GGHoVa9qCFenHYGzeimigBLGe6oIUaTPJBC3UbMbwst88h2z0fef2CXwfeEncC6q8mv3YAoafzr5UA9Yc+upPuvzFk6GmowXEVtFC3B2NMqU0AynJ65+mMZLpd5DvmtTcCr3zLmIjP2aWdgLjprb9W/0XGvbF7cxe81vnQ5Pl1w602ASibhR8BDEEiynZitKBoNVxkEmhy5Ve4NfnVZ+nrnY0dDPPA4jxAlO3EqCm1CaCfWT3z8T0mrbBtxeywt3nBUr8OXPrHbMQ6J03+d/0dxwX72Ya4c3jqAztHJ9tEQJot5gVDP7knTrok7+h26eKWYD6WsVSbADzbGUBCXycgtRODhY0jAaxIC5P6HXyROwHMuWjy66v/ouPc6P05oHweMLYuW47ZzLFUmwD8fYWprTsyZn5l4Rawvgmsx52AVv13auVvQYw5PMMq30hbtPKvnpueR2NnP521CcCUXnmgmbEGUZQtxWAJLQTbCi+Lxno/Xk9JQK83Wv1XE9ev/8sl+Ab5+vefi1u/cnUrns80/bA4qswstj3KlmJv5JiqNgEw1/npylxSWo8bWQWm32X4TuDNimD3+V0fnr7/d+/ehZs48e/ZswtiReHWr1wDJYLvf/nqBlfw6ds+sMPgu73a3pX5oLaO49oEEPIbYt5rv2xzQ7Vydn0noG2/+jFtnPft3YV9nPwYUm796jW49athNzDtdZs+vnPzYUi8y6baBOArPlNgZ2RLdwAMoa9yu24Efr2jO4F3fhhQAkh9mUZqtS8PvKou//f5SjDNNRdyrHYAvPFq5oMGQNPnVeNcxbUJAEqxnvZYkdqOO9BEaAW9tGNJQBP/nX/vT9+raeOMSvnNV11QsQA/4E7gG5+6BG0ecq1u3NCHgrFlggSgJVXX6IZkcuZLHonNjcmagNQy3KWdgK/8XP3XEk+NoDL/1qtfhmFJQK8JX/jAubiH3wzWcr95jQOOJCevNKa8keoZAal9drVtNE+Q
::IC:AHiyZ5YOSTa1C6QPg7/e8p2A2qjVfx7xVBL4u799G5507lkrLv+Nf71k+bvACu+CDetoPtQnAKZS/+K5QjLX0ebvNUPlYvyxKWpWJ3jXV4Ffe9OCB/SY21/DlX8WMR11C01+JYFhuwG9Etzasu8CGlRhPkw3vpfP41cAD2hD548KfLTXJwD+vmn+UuY10MdUwdLHbfGzTSJTRe6A1Cr7ay3cCWjy63sFowisNY4YX7QbGJoEbryG3wb4C8Fa7z+z842hMLASURqlRQmgPx+ogqWPDUaIPgYGsVXwjPwYX+oTALMVc5bSld52ouTLjtt5cZdtwmwim6XGslUOuiCv5U7gkhbtBDT5xTOLo55JDY9LAv/Oj4PteI6aDWyJj3t2yGWLMZs4juoTgCFmpo5IILQXy4VdWAbU2op9J9CCJKCJrw9/DJXTrOPlFx1RKQnolaDq1t8RfPFD50Jy1u2Z6no8mAQNsk5IjC+1CYAJjosAs56SnLQuSLWRzObq1avPXcD6JnDJVeMf2jy913wIEOu5zzJe07RZ3wXuvOXTQz8O/nv8ODjr9k11PQZGx3NWhLFVgxd5XF3caxOAspwx3ZlfyaiBHGTQQm1QMfpADjJooTaoGH0gBxm0UBtUjD6QgwxaqA0qRh/IQQYt1AaVUEvrMmsnsIgkoJ8mtfq3JXbaCQz7LrBb3wVu5HeBBTRUI8x8BOrm0uDIoGLUQQ4yaKE2qBh9IAcZtFAbVIw+kIMMWqgNKkYfyEEGLdQGFaMP5CCloabUJgDPXspwZKW79mN/7Vdr1dwgGYS4IRjENJIGbeVj6SQtxK/JeMmVbEyD5Cs/79fvMxXSTPrPy66K9EowMgl89erRbePdwipdGg+ylZmdI42+Bp2kin95BmiALSMeyRu2DbO7Y6k2ASiXGC9hzCuBXKNqYEUyslRTRd3IUk0VdSNLNVXUjSzVVFE3slRTRd3IUk0VdSNLNVXUjSzVVFE3slRT5TpYiNAH
::IC:QF91OxBwAkDAwKBcsH/X14CmdgKa/Eo6qcsuvYKXpA7IBHhEUgdkAvSvhUYmga9dg29++pKB7wLpli69CndO6oBMgIckdUAmMOA3HyNeG6gbOUgpQgZQZe1k1BeHUVNqE4B+80zsGU9ZLnI7MTN+SMZqHgGphNl0tyep9J70YXLRfn0TuHjOO4Gr+d4vnmf/a8ZhrVtJQK8E1QP3792FbzEJ/EC7gSHPefbPj2s8A6U5oYEkmXgYTj7JRfir8ari2gQQ0pfBpSqq4G+ZkFQl2SYMqFUoFzWxy9i/CcwpCWjia/VvMj7le02jj/s4uJu7gd3xu8Bcn7cu3qbxXteemgDXJwBmO2Uu52o6bSHmIuBNlRxongJBI6mT/p03ArPeCVz9QUDsj3jO8dHlZ8XaCQz7LrCHSeAHTAID/eEDH8BsxACe0h8GTzxpYIDR1kbM/o6j+gSgbKcrdEV6W1VFVoaMal+UbWU9HVC2lfUF+2f5OqBrafVfsV1SH8t9Luvyicu2si6fuGwr6/LNiPVKMCoJfOszlyzfZdj9y7ayns4q28q6/F2ZB6mdavMYrk8ASpe6wFDJrDfUzhPc3ry/d+jAcpKOzWArgi1hGtQ8ikF7B/w7vwpctMbXAU1+XaPJ/jO0M6dRSUDfBb78d+GPhoY+Z3Z8qJ0tdPsIf693IHxQ4nE+cNKK38dUdAEK+XkwiRfrYypN+3nLcVSfAMadPXT5KJ9QTZ9ln/TZ+3sH9+vCK1pWvVOXsSbwEy8E3sEtvHd2ikrnaPI33f8pmjjVoUoCeiUYdtK3uRPY87Xw9wKz6G8aW8v3ql512RO0tvuBCRKAMtgwVheH2ZNtMf5D99/JrEtKzYjSE2/U+4m741jv75rQivQkrGN1ziL6P0n7VntM+jg46pVgT/wuoH4nXs14OHT/HWxiGjRU08WGyrb41Y7RPEECMJ6dmKqvrcLSxdITl7F0cfJJlrF0seyJy1i6OPkky1i6WPbEwIH7
::IC:9sgIbyZY5KJYr1jv8ee8LOwGNMHF2iGoy5Ja7S96I3AOdww++RcVDzVozqzdwNAkcNM12HNT2AmsZRwcuG8ve6AAiqk6SU8sQ1kvY9nLWLpY9sRlLF2cfJJlLF0se+Iyll7PtQlAv1+Kuab6a410cVvxgf3fje1kC5mslek3Amviv+MDIRG84o+AJzApSO78CiBedAzqh+JsjhiZBPgLgV4J1hKHA/tv4dgKfwfA0UWdNS84bD7Q0wp/XVRrE4A+Jop1IcnEbcX37/82+lkesShBSq1K2cRVe8LyiROuSvnEVXvC8okTrkr5xFV7wvKJE65K+cRVe8LyiROuSvnEVXvC8okTrkr5xFV7wvKJq1i2OfKoJLD/tl346kfOxf7bdw3ePbWvKtNR0X7/vu+g7eO/2r7UhVGyNgEou4n1miPJhMfMpqWVOY4g2Mo42JePjxlTh/jx8/X/8M5vsH3sru4nIUkO7dG9AzvOfo8VHwuDQmKcpItnHh/GuklSEtDHQX0fqN73O/HjILs7Vf/vu+vr8XieKWKg2jb+2SS2UY3T86Ssdr6CaxOAmTHrGSBynSrlMjaYGY0kSlIFWwWH42BBmhnMjIBESapgq+BwHCxIM4OZEZAof3g3fyfDcqFnGVDLmEEoUdPxKN167qomv5LAsO8Ce/ldYC+/C0zT//vvvpFjDWSeJeJ4M7MKbpcfNaU2AaQM1xV56MA+3HvHl5kFlQED+2qmZEhWhkxYujjhqpRPXLUnLJ844aqUT1y1JyyfOOGqlE9ctScsnzjhqpRPXLUnLJ844aqUT1y1JyyfOOGqlE8se804nKtbu4FRScB/JqyMC7VX7U4srDGlsTXJPGjTMXWBrU0AFq/AROdaF/C9t+0E2FCSS6g4oFKSrno1aCdCPt9DECtA8YBKKV6uekXHEOkmr+hfMMpqynEAABAASURBVI1MAl+/Bt/53CWo69+9t3NMAcuHxX5FgbbOD9SU2gTA5MhL6D2e
::IC:gqmwC3j/7s+EHQCb7Fk8y4XHg49g4aQkoFeCakPu5cfBG/+BHwcpR42XfT/4LE/jPGDNfaXH02XLsTdvTFWbAEKGM5hfxDoh773jizh47/e8xbnKEShHQN8FRv1zYzdzJ6DvAuXjpR/gWLrvjn+j2o3xD85Sg0qopY3i2gTgOY9psWvyru/9H8/SbLpLbl5cZsx1S9s4coqF5NzjM2oELsiuncCw7wK38ZXAk0ApPndrLMUA1c2DtvnrwlubAPwCKZF0SN7zvY8ONN0Bq9QFqk4Zexj61bzj0b9RCxS9EoxMAl+/2luoeKSxxIXVbZ2TodVD68kSALOhn71CRkMUSpKDx0VHFE369Ucb+279v4O3ZDtIy00kIGXMCHgcWJGIuEtQTUCSFuJIQFoV9pNaWI1LArfwleC2b/w57r/nO6HlA52nybdOkmRRW/1q2wieLAEoDeoCK2Q0RLEyM0ZHFE3777z5/Wr1Mqd2JEvGKRJBzjse4S6tq5UE9EpQbdi9t+/C3pv+J5PfweBK8enLqETR9PjGip8eQjPRb09Son2IqE8AzHL6XVMv0F2T+v/C9+3+tJqemasTH+XC4jBk7LXKNO7jIHCQcdO/MxGCOGoetNJeE+X6BMAkQgKYbYKkCpaO4Du++V42NlOOwGQR0E5g2HcB4BAvwJ0AJwEJnZkPGF/qE4CSnq7B5YOqvxwG6d87W4/vu/3fcNfN4V/OYBfUE2+zlIwVBbI/UIYlSu55aZw99ot2oNIrwagkUBTcCagPHDweLlYkD1aQVNvkV1vGcH0C4Mkh4wFDJTDczoNJUHHJigQdPCABmbwasBOQoOKSFQk6eEACMnk1YCcgQeX2m66G/jGHhMMJSKKvZD9CiYGIAilQa8XoUBmdBHrsxQ8B66WwBMngkGh38soxsHA/xpTaBKB13lkZLzGXCL3vOEsXJ59kGUsXy564jKWLk0+yjKWLZU9cxtLFySdZxtQPHrgTe258GzVmZ6Zp
::IC:HsJ3uiE6AzXSp/Oyf3jcFBvxmPjQ1TlSEtArwbCGF4W+C/jM4Lgq4HOBg8elLGW9jGUvY+li2ROXsXRx8kmWsXSx7IlLeFjby7baBGDMX8YzTNKgmhykFGNlgNf8LBAk4JIVycgBL9K/73sfw923hFcBpGJJGSGzf0Rgonmt8YmXabNIHwdXvhIw49khjm0jg0xpUQKOWZGMHPAixj9qSm0C8BzHvg6TTDQkejri3/2lq3DfnV/yVYwNd8mk6TLjwR3RzONRMxDb7tZuYGUS6DFM7R7/dXGtTQDGK4TMJQUhm9FIciDZJf+eL16B3oE7vO1gUfsp4B0Dkugr2Y9QYiCiQArUxBiLK//pFy7BMdvOXTO/4U3XrOiE+t/m8b+iwRVDbQLwdxouk5JaKiUTdxHfv+9buPULl6npgcGiHUxiQqb14JMtY24NSIqFeJXx0GmL4t969QXzuXVhHCcF2jwf6jpemwAQ05uZch0IKUUR00AjKWIzOZdxG/333X4tbr3hd7xpUGGTXUSJKNUV2TP2KGCt8QhXab7We7x4tnfWIDkMHhSqZqwAQkpRxDTQSIrYTM5lPHc/xpf6BMDVP6yITP+8lrJdGTMFcnkg6bgO+ff/4J9x63W/HZrPrqn5mfUc58McGgul2e0COIFBLjj51SMfNIoZBxFx6+YH2zSO6hMA+6oLKHFJqu+S6wHv3/Mv+P61r/S/EVCfMq/fCAzbAWw6Yhs7vJmzdzOH9WaXQJAW5Uq8icdtglmaGLwEKUEkc5QLx2zbOFoa53SfMhyXfBeUvmRSrhd832278P2dF+OH8dcB9UvMLnpXpQ/j7Oc84KI3LDayVePjY2kG1RVXXY1/+XTln/We8LrVr/gH7/tu6AQb622m9IdOOSlu/fE1salPAJ7CUjrT1aSLpYuli6WLpYuli6WLpYuli6WLpYuli6WLpYuli6WLpYuli6WLpYuli6WLpYuli6WLpYsNB/bfjO99/hW457sf
::IC:wKhMnuxJIl4i4arMfsUWSHHBDIq+5utL/BVXrfwaP8nl9VPe4HHMYG6ID7OvryfsnRpZ1SYAvtMcYJrkBfh7J+ukS4bwqQ6sWvbEXcN7vnIldn/x9f5KEFYA9iR0IiR69j/bGQTStHHgKWsiTf608kuKV3PBFa8CdoiX0UNeh+O7AOcuuzeGahMAM/i96fxyXpRtPeJ93/8ovvuZF+KeWz6gLmZecAQ00cuTPzXnn/91da8BKz8Ghsmv66678Wzoz131bxjXJgCG5y7uAvxclzS4pEVSK4EkIVdJObVqUtIgexf9+h+H9n71Sr4WXIT9u/+V/VKfModnubo4cDhMTaMmvy70hiF/lCN7HWsHIB48rudQ45Wv/3zeRR+HPi/jsl/Ht9oP3OUdGVPVJgB2+DazkBvNKEWSvKiZ+TuemRGBOqWohKWa0Qh0zn//Xf+G3V94DX8ufCXu3f1J5NJcBK7gxz6t/OPuqAQxzj/Kt2IXYJrgRefGp5mxzSAbVMwoRZIyFLhNYhzXJgCz4lZlOqZFEt+TmPI2Gr7vtp1MBL+D7/6/F+DOb70bB/ff4jFlKIZKJs2h9nT8RvV7UCaoNPmHrfA/cuxZA2dfscqPgdoBiAcuht66G9+au4N9XInqE0BhN3tCYUXybCNJBUw2MDMyLxylWQm7uYQNPNbIgCoDKIwMqOKpFCUMDGKrYKBR/8F7v407v3E1vvuZ5+PWXRfj7m+/238+VLvBkiTYTkIkXJXYoH7FpI6v4Mo/bPIf84gLcPyZbxs4XTsA8YBxQjBsF8AJAzMj8yKSLkrYQJ+RAVUGUBgZUMVTKEoYGMRWwcBc/QXnLmpKbQLgmv9NrfhDmUvZUHvBs8Tr2H/fHTfg9q//Gb6/8+X49iefgVuvfSVuu/Gt/r8c79/7Wdy/75s4+MM70Dt0gCvL6t6bGcJ1c27NOHS3tvzDJv8Dt/48Nh91BmP7fhx2+EP92FRdMcddAEcx48+aD6I6zh23
::IC:f3x/M8VplKxNADDcBFZMXkCWjABYbEAWh+7FD2/fibtv/mvc/tU/wu7rX4Xv85eEWz71c7j5k0/Ftz/+JHyHvJElgzaStIpr8kuuOKi3xLi+H3uu/w3cxg+zh+7bM3CIzhEPGCcEK3cBGHiuQgYV66R9qdDcVftHc20COGi9L3P9Uq7jVZgNqWWc46AITDMOOHiGkibv0Mlf8Oo989FGjZKGWFMMXGuWu4DC9IuAepfu11158DDN3YFQrQC1CWD/d3/kCzqrmzkQzNwGFaOWJRgFg4pRa1LqXlW+gu/7mvxVu09w/59t1Epzt5XaWxTmtlQpiSR9WlndBeg7gK5hpft1Fae5q/aP4toEAHziIPPhTrISMZ8NM6KTVxkzAoFyPMbFoToANfmHve9rchfc9o8fb+ZjsXxNXa+MJ9VX/hqgM3X30c9zXD91Zhv8PfR2au6qN+N4ggQALME+4xcxrxGTY5Y5HvAySRw4n/zYWI2a/NDqPsH1lCjipVwMu547Jqiq/5NQ2gV0eZz352xN/5dq/O4+VBSfcqXQUyS7pEUyMSE/mbLO/hAHhSLGQjEiDPZoS1g+ccJYx371cQQXmvh6/Z64/ylLLF9wta8CK/4nIb90fA5FlLqN9InbxxN0fGLCRp9/mrO67xieKAH0DiL8GZwHhpV+8NRFqUK6OGHQWMbSxdkPhcarcjyki8HC0EEHlbF0MVg67C8KDjXOJfZiBRX82AclgGn7V7neFav8SVANqr4K+C5A7VHsxTpIuCPP50Cas2r3GOZTGeONrnv3fvoWvtvsVDJTFtNvoEHyABoz5kj0OOR4hHExPB49TvSCqzxDxUDxNV66bDw8nEcznZOOp56SBk9JpB2AOOFpZPVjoOa5mhXaRc3bBXQC93o7NWcn6f9ECUAXWiqKj/QToAwEJChQWQI5Dh4Cr8aOBwVKk57sqz4gi1djz6OTNHgc5yXEWC6r3QVoByBevhKwpP9HwLD69oFlAecv
::IC:GT7CO09EEycAmH2IuwCmbRGj7uQVn0GWDAIpx4FBIDUXh2KOuwD2QoO90f7wZiTe2cmrqbHm6kSznwdNnADu+v6nP8tk9iWeA+N/WYJRMKgYtSzBKBhUjFpjknOEM0S36/NqdgF6daiet/zqb35ta7JfvOOq7mf4kuYqT5+IJk4Auhqz7V9pF9Dnoq/xGVDPOMQh1TkeKRJBzikePSUBDdDImsxRrRU6Vn+MJJZePsG/V4SWe61vExzlQVc9p/7077Ga6/fwV+U+1OlTJYClAu8zXrHPVEieF12yImWcYsRgkHI85h0PJQAx75OoOpmTPUn5NenF0pO9L3U9cteen+Zovw8TKFMlgLt2f/omXvODIRPy9cgzVJY5HlqzFjwOOFk5NvtU3c4nhya7Jr1YerKXJYc1evqFgoou25nni+KDcY6WuzNWnyoBhCvZO8wsrGpZ5jhwUJgtfjxwR86WLJMmtzhZpGvSi6Un+4DkbNe2H5z8RoeZdev5YukdbPZUNHUCuPvWT3+4VxQ7PSsqQ2bmT8NcAXMcWhCHwbGvXYAmuya9WPrgEQHx0aF3qHAu+EFh2NjugG2n5mbo0eT11AlAlz4MxVuZHKXCUySAjBGKRREloszxCXGZZzw0eeNdXGjC1058TXhO/viYMM/2QSXeaNbjYYlzUpeflleVAO76wWffw6x5A9/6nHRTYgrtoShIGTMI2pcyJK65ZEXKmMPG48CKNLN4cNCRdLmxrGO04heHuNcn6WDZ2CqnDuIbNCfV7ml5VQlANyms+EMoXQ5kNAISWEKGIyARImOPApDjAZV5jQftAsJk1l0GWfbewIrPh0HSUfNqTxPPO8xF9WJ6XnUC2HfrZ9/Hl76Pk3nXgkKpnKwoc+XTO5On04xzfBoeD1rZlQgYeB+XGos9rvaygwlA41I2SR7Aw8aPXx3X2uN7xcd9LrIXq6FVJwC/WVFc7tKrmEpdV5WxorDMOR7LsZA233joa37vYA8F
::IC:3+/FKOZ7P6SlHqk0dL+BOZjuPblcUwK4Z8/nPsns+PZwO67+QYk1MSkCigEQ8IBpAGQ/GA8SAxFpANBGTKISaQDQRkyiEmkA0EZMohJpANBGTKISaQDQRkyiEmkA0EZMohJpANBGTKISaQDQRkyiEmkA0EZMohJpANBGTKISaQDQRkyiEmkA0EZMohJpANBGTKISaQDQRkyiEmkA0EZMohJpANBGTKISaQDQJly8PcxBwlXSmhKA7nlE7/DfpLyZvJKqSbB6RPZXIzKIc3wG41FFGzs+N8e5V43KVHjNCWDPnk/dzcXqVXqX0ntS4ozDe2WOR4hDV8dDe58fXuVzb6rpvvLgNScAXfKe3Z/9G74CvV1fUs0MJKiSNMuYIcjxYBBIHBZ5PCgODISIvKp4vN3nHNbUAbTnAAAGPElEQVReZpIA1Ix7fvC5S5gt418I0sKv/yQmfq0AGTMQInKOh8YFAyEi53hMF4/eTs01zqiZ0MwSgFpz6MDBXzDgABlgRYKynSRYkZCxh8arHA+GgUEgUXHK44PBIHkwJMvzBZxbmmOUM6OZJoD77rjum8WhQ88t+FGAuwHVIcNLY5rLdkYgx0GjoRPjgk+rVe0E55bm2MxmPy800wTA62Hfbbv+gZP/IoMJss5SgTBGIkswCgYVo5YlGAWDilEbK4viIs0tHTNLnnkCUOP279n5p70Cl0lXFs0SyHHQ79Y5DqsZB1xQL7uHc0rzaNY8lwSgRu7f87nf4/7pKhMgZ8kgkHIcGARSjgODQKqLg+YQF9Tf46FzobklALV2356d/73oFW9lJ8IKGN9/A+YRA5grxADO/hCnalwSzvGZZ3wYZW5XtF5TGxiXCTcQf84dzSHeaW401wSgVu/bu/OVlFdB7zie7ljp0yZYqMLtUsikZQzI5ZUfTydpGQPZDxYGJccnxoFCg8LjQZ2hQR8TkJYxIJdXfjydpGUMLNRfFFfFuYN5lrknADVeWUzvMdwGeFZV
::IC:5g5ML7Nr0JVZM16ORY7HRh0vmiuaM5wNc6dGEoB6ofeYAr2LPKsq02ZGjgWQYwCUY8C0f5HmChoqjSUA9Wf/nmv/FIeKZzPDHVB2p+SOgOS7gCxzPDj8RQseDwt6Dgc0Nzj5/1RzpSluNAGoU/ots3ewdwr1neapD6xN1XAJDLf7KayA7GcEAjEeTl7RRAkESdWoBTIZqVICQVI1aoFMRqqUQJBUjVogk5EqJRAkVaMWyGSkSgkESdWoBTIZqVICQVI1aoFMRqqUQJBUjVogk5EqJRAkVaMWyGSkSgkESdWoBTIZqVICQVI1aoFMRqqUQJBUjVogk5EqJRAkVaMWyGSkSgkESdWoBTIZqVICkjsPHTx0iuYGGi6NJwD1T3/NxHecxxco3s51n5sBT/vDpVuzX98GGC+GS3UpHjk+HoGuxodP8+2aC5oTmhtN80ISQOrk/j27LjGz/8o8eDOUB6Fi1MoSFZz9BhWLcUGUCVdl9htUbEScMMKejp+XHzcvcexrDmCBZaEJQP2+Z/fOv9mHI7crE+rdi5LJ3OsoteiVMXW+I7LOfo9Djs/wccMRsor48Kw4rqjN7Xy8XWNeY19zYJG88ATgnd/zqbuVCZcMTzHg49wVeFbO0nIcAKyjcfDxJRRP2b931yXgmEcLSjsSQAzEPXuu/eS+PbueBvTOYxq+YXxmTxk6yxwnjgGQfcVupbxBY1pjW2M8DvdWiFYlgBSRfXuue9++vdeeYcCLDbbTDDD9Z4OSJpIh+wfjkuIBG27P/hCXBuKz0wq8eD/HssY0WlhamQBSnJgE3sOsyV8L7Dlc5T7IBM+NgTI8XLIiLePsD3FJcWBwSDk+KR5VyeCQluMzQ/8H+TvNc/bvufbxGsNpPLdRtjoBpIDt37Prw8yizzu0ZI9i1r6MC9uXtIqBIEhqNIJlEBsGMSo4+3N84GV4HKYYH8CXYLhMY1RjVWPWL9zyqhMJIMXwh7t33bR/z7W/x6x6aq/o
::IC:nUP77zNr7+S655k8S61mXHuQJXeMHB7zjgN2cvz9foHeORqTGpsao7xxZ6hTCaAc1Xv3Xv9ZZtrXkvmKUJzIDH4e/W+HGROCMrcRkugADGYGFTNJ62MqNC9jMxvA2T8YD7NBvLHio7G1pH/9+rwCxYkae+TXaixy0HSSOpsAytHmA7hFH1n2773uEmbhx+/fe8zmwnpn9QznoYfLgOJdRVF8DAVuoLyZD++uolcc8GswhdMfdxDUKpgOHsYz3J79jN9APNZDfNinA72iuIvyZo4LfrEvPkb9XSjssh6K87DUO2vfnmM2c7JzbO26RGNNY46B6DytiwSw8il84uD+3ddfex9/Tdh/27W/x8RwPvmZ+2+77gzKh92797pjqB9O3TJft+FjcO9t1x2uMXHvbdc/jONCY+SZHBfna+z4GOJYAj5xcOU4675lnSaA7j+Y3IMcgSYikBNAE1HO98gRaGkEcgJo6YPJzWouAhv5TjkBbOSnn/u+4SOQE8CGHwI5ABs5AjkBbOSnn/u+4SOQE8CGHwIbOwAbvff/HwAA//8FFDu7AAAABklEQVQDANybRbqNHNuMAAAAAElFTkSuQmCC
