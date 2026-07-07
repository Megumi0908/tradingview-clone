# TradingView clone launcher
# Edge 137+ removed --app support, so use Chrome in app mode.
# A dedicated profile forces an independent Chrome instance; otherwise a
# running Chrome swallows the launch and ignores --app.
$u = ([System.Uri](Join-Path $PSScriptRoot 'index.html')).AbsoluteUri
$chrome = @(
  "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
  "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe"
) | Where-Object { Test-Path $_ } | Select-Object -First 1
if ($chrome) {
  Start-Process $chrome @(
    "--app=$u",
    "--user-data-dir=$env:LOCALAPPDATA\TVCloneProfile",
    "--no-first-run",
    "--no-default-browser-check"
  )
} else {
  # No Chrome: open in the default browser as a normal page
  Start-Process $u
}
