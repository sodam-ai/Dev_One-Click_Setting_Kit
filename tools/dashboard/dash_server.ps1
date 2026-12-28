# Dashboard server for dev-one-click-setting-kit.bat. ASCII only (it is embedded in the bat as ::DB: lines).
# Started by the bat with env DASH_DIR (work folder) and KIT_SELF (full path of the bat).
$ErrorActionPreference = 'Stop'
$dir = $env:DASH_DIR
$bat = $env:KIT_SELF
$batDir = Split-Path -Parent $bat
$enc = [Text.Encoding]::GetEncoding(949)
$script:child = $null
$script:childLog = $null
$script:runSeq = 0
$script:exportProc = $null
$script:exportRun = 0
$script:exportFile = Join-Path $dir 'export.json'
$script:lastPing = Get-Date
$script:byeAt = $null
$script:browser = $null
$script:quit = $false
$script:listener = $null

function Write-Mark([string]$name, [string]$text) {
  try { [IO.File]::WriteAllText((Join-Path $dir $name), $text) } catch {}
}

function Get-FreshPath {
  $m = [Environment]::ExpandEnvironmentVariables([string][Environment]::GetEnvironmentVariable('Path', 'Machine'))
  $u = [Environment]::ExpandEnvironmentVariables([string][Environment]::GetEnvironmentVariable('Path', 'User'))
  $all = New-Object System.Collections.ArrayList
  foreach ($part in (($m + ';' + $u + ';' + $env:Path) -split ';')) {
    if ($part -and (-not $all.Contains($part))) { [void]$all.Add($part) }
  }
  return ($all -join ';')
}

function Find-Browser {
  $c = @(
    ($env:ProgramFiles + '\Microsoft\Edge\Application\msedge.exe'),
    (${env:ProgramFiles(x86)} + '\Microsoft\Edge\Application\msedge.exe'),
    ($env:LOCALAPPDATA + '\Microsoft\Edge\Application\msedge.exe'),
    ($env:ProgramFiles + '\Google\Chrome\Application\chrome.exe'),
    (${env:ProgramFiles(x86)} + '\Google\Chrome\Application\chrome.exe'),
    ($env:LOCALAPPDATA + '\Google\Chrome\Application\chrome.exe')
  )
  foreach ($p in $c) { if ($p -and (Test-Path -LiteralPath $p)) { return $p } }
  return $null
}

function Find-Winget {
  $g = Get-Command winget -ErrorAction SilentlyContinue
  if ($g) { return $g.Source }
  $p = $env:LOCALAPPDATA + '\Microsoft\WindowsApps\winget.exe'
  if (Test-Path -LiteralPath $p) { return $p }
  return $null
}

function Test-Admin {
  return ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

function Child-Running { return ($script:child -ne $null -and -not $script:child.HasExited) }

function To-Json($o) { return (ConvertTo-Json -InputObject $o -Compress -Depth 6) }

function Send-Reply($ctx, [string]$body, [string]$type, [int]$code, [string]$csp) {
  $b = [Text.Encoding]::UTF8.GetBytes($body)
  $r = $ctx.Response
  $r.StatusCode = $code
  $r.ContentType = $type + '; charset=utf-8'
  $r.Headers.Add('Cache-Control', 'no-store')
  $r.Headers.Add('X-Content-Type-Options', 'nosniff')
  if ($csp) { $r.Headers.Add('Content-Security-Policy', $csp) }
  $r.ContentLength64 = $b.Length
  $r.OutputStream.Write($b, 0, $b.Length)
  $r.OutputStream.Close()
}

function Read-Body($req) {
  $sr = New-Object IO.StreamReader($req.InputStream, [Text.Encoding]::UTF8)
  $t = $sr.ReadToEnd()
  if ($t) { return (ConvertFrom-Json -InputObject $t) }
  return $null
}

function Read-Log([long]$from) {
  $text = ''
  $off = $from
  $running = Child-Running
  if ($script:childLog -and (Test-Path -LiteralPath $script:childLog)) {
    $fs = New-Object IO.FileStream($script:childLog, [IO.FileMode]::Open, [IO.FileAccess]::Read, [IO.FileShare]::ReadWrite)
    try {
      if ($from -lt $fs.Length) {
        [void]$fs.Seek($from, [IO.SeekOrigin]::Begin)
        $n = [int]($fs.Length - $from)
        $buf = New-Object byte[] $n
        $read = $fs.Read($buf, 0, $n)
        $end = $read
        if ($running -and $read -gt 0) { $end = [Array]::LastIndexOf($buf, [byte]10, $read - 1) + 1 }
        if ($end -gt 0) { $text = $enc.GetString($buf, 0, $end); $off = $from + $end }
      }
    } finally { $fs.Close() }
  }
  $rc = $null
  if ($script:child -ne $null -and $script:child.HasExited) { $rc = $script:child.ExitCode }
  return @{ off = $off; text = $text; running = $running; rc = $rc }
}

function Start-Run([string]$act, [string]$upg) {
  if (Child-Running) { return $false }
  $env:Path = Get-FreshPath
  $script:runSeq++
  $script:childLog = Join-Path $dir ('run-' + $script:runSeq + '.log')
  $psi = New-Object System.Diagnostics.ProcessStartInfo
  $psi.FileName = $env:ComSpec
  $psi.Arguments = '/c ""' + $bat + '" --gui-run ' + $act + ' ' + $upg + ' >"' + $script:childLog + '" 2>&1"'
  $psi.UseShellExecute = $false
  $psi.CreateNoWindow = $true
  $psi.RedirectStandardInput = $true
  $psi.WorkingDirectory = $batDir
  $p = [System.Diagnostics.Process]::Start($psi)
  $p.StandardInput.Close()
  $script:child = $p
  return $true
}

function Stop-Tree($p) {
  if ($p -ne $null -and -not $p.HasExited) {
    try { & "$env:SystemRoot\System32\taskkill.exe" /PID $p.Id /T /F | Out-Null } catch {}
  }
}

function Get-Installed {
  if ($script:exportProc -and $script:exportProc.HasExited -and $script:exportRun -ne $script:runSeq -and -not (Child-Running)) { $script:exportProc = $null }
  if (-not $script:exportProc) {
    $script:exportRun = $script:runSeq
    Remove-Item -LiteralPath $script:exportFile -Force -ErrorAction SilentlyContinue
    $wg = Find-Winget
    if (-not $wg) { return @{ ready = $true; ids = @(); fail = $true } }
    try {
      $script:exportProc = Start-Process -FilePath $wg -ArgumentList @('export', '-o', ('"' + $script:exportFile + '"'), '--source', 'winget', '--accept-source-agreements') -WindowStyle Hidden -PassThru
    } catch { return @{ ready = $true; ids = @(); fail = $true } }
  }
  if (-not $script:exportProc.HasExited) { return @{ ready = $false } }
  $ids = @()
  if (Test-Path -LiteralPath $script:exportFile) {
    try {
      $j = ConvertFrom-Json -InputObject (Get-Content -LiteralPath $script:exportFile -Raw)
      foreach ($s in $j.Sources) { foreach ($p in $s.Packages) { $ids += [string]$p.PackageIdentifier } }
    } catch {}
  }
  $env:Path = Get-FreshPath
  $flutter = [bool](Get-Command flutter -ErrorAction SilentlyContinue)
  $scoop = [bool](Get-Command scoop -ErrorAction SilentlyContinue)
  return @{ ready = $true; ids = $ids; flutter = $flutter; scoop = $scoop; fail = (@($ids).Count -eq 0 -and $script:exportProc.ExitCode -ne 0) }
}

function Test-Net {
  try {
    $ping = New-Object System.Net.NetworkInformation.Ping
    $r = $ping.Send('8.8.8.8', 2500)
    return ($r.Status -eq [System.Net.NetworkInformation.IPStatus]::Success)
  } catch { return $false }
}

# desktop shortcut: the icon is stored inside the bat itself as ::IC: lines (base64 of a .ico)
function Get-ShortcutPath {
  $n = [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String('6rCc67CcIO2ZmOqyvSDshKTsuZgg64+E7Jqw66+4')) + '.lnk'
  return (Join-Path ([Environment]::GetFolderPath('Desktop')) $n)
}

function Test-ShortcutExists {
  try { return [bool](Test-Path -LiteralPath (Get-ShortcutPath)) } catch { return $false }
}

function Make-Shortcut {
  try {
    $rows = @([IO.File]::ReadAllLines($bat, [Text.Encoding]::GetEncoding(949)) | Where-Object { $_.StartsWith('::IC:') })
    if ($rows.Count -eq 0) { return 'noicon' }
    $bytes = [Convert]::FromBase64String((($rows | ForEach-Object { $_.Substring(5) }) -join ''))
    $icoDir = Join-Path $env:LOCALAPPDATA 'DevOneClickKit'
    New-Item -ItemType Directory -Path $icoDir -Force | Out-Null
    $ico = Join-Path $icoDir 'devkit.ico'
    [IO.File]::WriteAllBytes($ico, $bytes)
    $lnk = Get-ShortcutPath
    $sh = (New-Object -ComObject WScript.Shell).CreateShortcut($lnk)
    $sh.TargetPath = $bat
    $sh.WorkingDirectory = $batDir
    $sh.IconLocation = $ico + ',0'
    $sh.Description = 'Dev One-Click Setting Kit'
    $sh.Save()
    if (Test-Path -LiteralPath $lnk) { return '' }
    return 'save'
  } catch { return 'fail' }
}

function Handle-Api($ctx, [string]$path, $req) {
  $method = $req.HttpMethod
  if ($path -eq '/api/ping') { $script:lastPing = Get-Date; $script:byeAt = $null; Send-Reply $ctx '{"ok":true}' 'application/json' 200 ''; return }
  if ($path -eq '/api/bye') { $script:byeAt = Get-Date; Send-Reply $ctx '{"ok":true}' 'application/json' 200 ''; return }
  if ($path -eq '/api/info') {
    $free = -1
    try { $free = [int][math]::Floor((New-Object System.IO.DriveInfo($env:SystemDrive.Substring(0, 1))).AvailableFreeSpace / 1GB) } catch {}
    $rs = [string]$env:KIT_RESUME
    if ($rs -notmatch '^(1|2|3|4|easy)\z') { $rs = '' }
    $ru = [string]$env:KIT_RESUME_UPG
    if ($ru -notmatch '^(1|2)\z') { $ru = '1' }
    $o = @{ admin = (Test-Admin); build = [Environment]::OSVersion.Version.Build; freeGB = $free; winget = [bool](Find-Winget); batDir = $batDir; running = (Child-Running); shortcut = (Test-ShortcutExists); resume = $rs; resumeUpg = $ru }
    Send-Reply $ctx (To-Json $o) 'application/json' 200 ''; return
  }
  if ($path -eq '/api/net') { Send-Reply $ctx (To-Json @{ net = (Test-Net) }) 'application/json' 200 ''; return }
  if ($path -eq '/api/installed') { Send-Reply $ctx (To-Json (Get-Installed)) 'application/json' 200 ''; return }
  if ($path -eq '/api/log') {
    $from = 0
    $q = $req.QueryString['from']
    if ($q) { $from = [long]$q }
    Send-Reply $ctx (To-Json (Read-Log $from)) 'application/json' 200 ''; return
  }
  if ($method -ne 'POST') { Send-Reply $ctx '{"err":"method"}' 'application/json' 405 ''; return }
  $body = Read-Body $req
  if ($path -eq '/api/run') {
    $act = [string]$body.act
    $upg = [string]$body.upg
    if ($act -notmatch '^(1|2|3|4|easy|check)\z') { Send-Reply $ctx '{"err":"act"}' 'application/json' 400 ''; return }
    if ($upg -notmatch '^(1|2)\z') { $upg = '1' }
    if (Start-Run $act $upg) { Send-Reply $ctx '{"ok":true}' 'application/json' 200 '' } else { Send-Reply $ctx '{"err":"busy"}' 'application/json' 409 '' }
    return
  }
  if ($path -eq '/api/stop') { Stop-Tree $script:child; Send-Reply $ctx '{"ok":true}' 'application/json' 200 ''; return }
  if ($path -eq '/api/menu') {
    $go = [string]$body.go
    if ($go -notmatch '^(5|6|7|8|V|S|M|D)?\z') { Send-Reply $ctx '{"err":"go"}' 'application/json' 400 ''; return }
    $mArg = '/k ""' + $bat + '" --menu'
    if ($go) { $mArg += ' ' + $go }
    Start-Process -FilePath $env:ComSpec -ArgumentList ($mArg + '"')
    Send-Reply $ctx '{"ok":true}' 'application/json' 200 ''; return
  }
  if ($path -eq '/api/open') {
    $kind = [string]$body.kind
    if ($kind -eq 'url') {
      $u = [string]$body.url
      if ($u -match '^https://[A-Za-z0-9._~:/?#@!$&+,;=%-]+$') { Start-Process -FilePath $u; Send-Reply $ctx '{"ok":true}' 'application/json' 200 '' }
      else { Send-Reply $ctx '{"err":"url"}' 'application/json' 400 '' }
      return
    }
    if ($kind -eq 'dir') { Start-Process -FilePath 'explorer.exe' -ArgumentList ('"' + $batDir + '"'); Send-Reply $ctx '{"ok":true}' 'application/json' 200 ''; return }
    if ($kind -eq 'report') {
      $f = Get-ChildItem -LiteralPath $batDir -Filter 'install-report-*.txt' -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1
      if ($f) { Start-Process -FilePath 'notepad.exe' -ArgumentList ('"' + $f.FullName + '"'); Send-Reply $ctx '{"ok":true}' 'application/json' 200 '' }
      else { Send-Reply $ctx '{"err":"none"}' 'application/json' 404 '' }
      return
    }
    if ($kind -eq 'code') {
      $env:Path = Get-FreshPath
      if (Get-Command code -ErrorAction SilentlyContinue) {
        Start-Process -FilePath $env:ComSpec -ArgumentList '/c start "" code' -WindowStyle Hidden
        Send-Reply $ctx '{"ok":true}' 'application/json' 200 ''
      } else { Send-Reply $ctx '{"err":"none"}' 'application/json' 404 '' }
      return
    }
    Send-Reply $ctx '{"err":"kind"}' 'application/json' 400 ''; return
  }
  if ($path -eq '/api/elevate') {
    # keep the chosen plan across the UAC prompt (environment variables do not cross it)
    $act = [string]$body.act
    $upg = [string]$body.upg
    $more = ''
    if ($act -match '^(1|2|3|4|easy)\z') {
      if ($upg -notmatch '^(1|2)\z') { $upg = '1' }
      $more = ' --resume ' + $act + ' ' + $upg
    }
    try {
      Start-Process -FilePath $env:ComSpec -ArgumentList ('/c ""' + $bat + '"' + $more + '"') -Verb RunAs
      $script:quit = $true
      Send-Reply $ctx '{"ok":true}' 'application/json' 200 ''
    } catch { Send-Reply $ctx '{"err":"cancel"}' 'application/json' 200 '' }
    return
  }
  if ($path -eq '/api/shortcut') {
    $e = Make-Shortcut
    if ($e) { Send-Reply $ctx (To-Json @{ err = $e }) 'application/json' 500 '' } else { Send-Reply $ctx '{"ok":true}' 'application/json' 200 '' }
    return
  }
  if ($path -eq '/api/quit') { $script:quit = $true; Send-Reply $ctx '{"ok":true}' 'application/json' 200 ''; return }
  Send-Reply $ctx '{"err":"route"}' 'application/json' 404 ''
}

function Test-Exit {
  if (Test-Path -LiteralPath (Join-Path $dir 'abort')) { return $true }
  if (Child-Running) { return $false }
  if ($script:quit) { return $true }
  $now = Get-Date
  if ($script:byeAt -and (($now - $script:byeAt).TotalSeconds -gt 6)) { return $true }
  if ($script:browser -and $script:browser.HasExited -and (($now - $script:lastPing).TotalSeconds -gt 15)) { return $true }
  if (($now - $script:lastPing).TotalSeconds -gt 300) { return $true }
  return $false
}

try {
  $lines = [IO.File]::ReadAllLines($bat, $enc)
  $page = (($lines | Where-Object { $_.StartsWith('::HT:') } | ForEach-Object { $_.Substring(5) }) -join "`n")
  if ($page.Length -lt 500) { throw 'page-missing' }
  $exe = Find-Browser
  if (-not $exe) { throw 'no-browser' }
  $rng = [Security.Cryptography.RandomNumberGenerator]::Create()
  $tb = New-Object byte[] 16
  $rng.GetBytes($tb)
  $token = -join ($tb | ForEach-Object { $_.ToString('x2') })
  $port = 0
  for ($i = 0; $i -lt 40 -and -not $script:listener; $i++) {
    $try = Get-Random -Minimum 20000 -Maximum 60000
    $l = New-Object System.Net.HttpListener
    $l.Prefixes.Add('http://127.0.0.1:' + $try + '/')
    try { $l.Start(); $script:listener = $l; $port = $try } catch { $l.Close() }
  }
  if (-not $script:listener) { throw 'no-port' }
  $env:Path = Get-FreshPath
  $prof = Join-Path $dir 'profile'
  $argStr = '--app=http://127.0.0.1:' + $port + '/?k=' + $token + ' --user-data-dir="' + $prof + '" --no-first-run --no-default-browser-check --window-size=1200,900'
  if (Test-Path -LiteralPath (Join-Path $dir 'abort')) { throw 'aborted' }
  $script:browser = Start-Process -FilePath $exe -ArgumentList $argStr -PassThru
  Write-Mark 'ready' ([string]$port + ' ' + $token)

  while ($true) {
    $ar = $script:listener.BeginGetContext($null, $null)
    $got = $false
    while (-not $got) {
      $got = $ar.AsyncWaitHandle.WaitOne(500)
      if (-not $got -and (Test-Exit)) { break }
    }
    if (-not $got) { break }
    $ctx = $script:listener.EndGetContext($ar)
    try {
      $req = $ctx.Request
      $path = $req.Url.AbsolutePath
      $okHost = ($req.Headers['Host'] -eq ('127.0.0.1:' + $port))
      $k = $req.QueryString['k']
      if (-not $k) { $k = $req.Headers['X-Kit-Token'] }
      if (-not $okHost -or $k -ne $token) {
        Send-Reply $ctx '{"err":"auth"}' 'application/json' 403 ''
      } elseif ($path -eq '/') {
        $nonce = [Guid]::NewGuid().ToString('N')
        $html = $page.Replace('__KIT_TOKEN__', $token).Replace('__KIT_NONCE__', $nonce)
        $csp = "default-src 'none'; script-src 'nonce-" + $nonce + "'; style-src 'unsafe-inline'; img-src data:; connect-src 'self'; base-uri 'none'; form-action 'none'"
        Send-Reply $ctx $html 'text/html' 200 $csp
      } elseif ($path.StartsWith('/api/')) {
        Handle-Api $ctx $path $req
      } else {
        Send-Reply $ctx '' 'text/plain' 404 ''
      }
    } catch {
      try { Send-Reply $ctx '{"err":"server"}' 'application/json' 500 '' } catch {}
    }
    if ($script:quit -and -not (Child-Running)) { break }
  }
} catch {
  Write-Mark 'fail' ([string]$_.Exception.Message)
} finally {
  try { if ($script:listener) { $script:listener.Stop(); $script:listener.Close() } } catch {}
  try { Stop-Tree $script:child } catch {}
  try { Stop-Tree $script:browser } catch {}
  try { Start-Sleep -Milliseconds 800; Remove-Item -LiteralPath $dir -Recurse -Force -ErrorAction SilentlyContinue } catch {}
}
