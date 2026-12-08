<#
  Publishes a test APK as a GitHub pre-release in HackerShiv7/CyberSafeAiTestApp.
  Needs GitHub CLI (winget install GitHub.cli) and a one-time `gh auth login`.
  Usage:
    powershell -ExecutionPolicy Bypass -File .\scripts\publish-test-apk.ps1 -Apk <path to .apk> [-Notes "what changed"]
#>
param(
  [Parameter(Mandatory = $true)][string]$Apk,
  [string]$Notes = "Test build",
  [string]$Repo = "HackerShiv7/CyberSafeAiTestApp"
)
$ErrorActionPreference = 'Stop'
if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
  Write-Host 'GitHub CLI not found. Install it with: winget install GitHub.cli  then run: gh auth login' -ForegroundColor Red
  exit 1
}
if (-not (Test-Path $Apk)) { Write-Host "APK not found: $Apk" -ForegroundColor Red; exit 1 }

$day = Get-Date -Format 'yyyyMMdd'
$existing = @(gh release list --repo $Repo --limit 100 --json tagName --jq '.[].tagName' | Where-Object { $_ -like "test-$day-*" })
$tag = "test-$day-$($existing.Count + 1)"

$tmp = Join-Path $env:TEMP "CyberSafeAi-tester-$tag.apk"
Copy-Item $Apk $tmp -Force
$hash = (Get-FileHash $tmp -Algorithm SHA256).Hash.ToLower()
$body = "$Notes`n`nSHA-256: $hash"

gh release create $tag $tmp --repo $Repo --title $tag --notes $body --prerelease
$code = $LASTEXITCODE
Remove-Item $tmp -ErrorAction SilentlyContinue
if ($code -eq 0) { Write-Host "Published: https://github.com/$Repo/releases/tag/$tag" -ForegroundColor Green }
exit $code
