# CyberSafeAiTestApp

Test builds (APKs) of the Cyber Safe AI tester app (`com.cybersafe.ai.tester`).
Source code and backups live in the private repo **HackerShiv7/CyberSafeAi**; this repo only holds test APKs.

## Where the APKs go

Each test APK is attached to a **GitHub Release** in this repo (Releases tab), not committed to the code.
Releases keep the repo small, give every build a version tag and its own download link, and allow files up to 2 GB.

Tag format: `test-YYYYMMDD-N` (for example `test-20261208-1`).

## Upload a new test APK

### Option A: from the browser (no tools needed)
1. Build the APK on the PC (`D:\D\CyberSafeAi\test-app`, usually `app\build\outputs\apk\debug\app-debug.apk`).
2. Open this repo on GitHub > **Releases** > **Draft a new release**.
3. Tag: `test-YYYYMMDD-N`. Title: same. Tick **Set as a pre-release**.
4. Drag the `.apk` into the assets box, add notes (what changed, backend URL, model), and **Publish release**.

### Option B: one command (needs GitHub CLI, `winget install GitHub.cli`, then `gh auth login` once)
```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\publish-test-apk.ps1 -Apk "D:\D\CyberSafeAi\test-app\app\build\outputs\apk\debug\app-debug.apk" -Notes "What changed"
```
The script makes the tag, renames the APK to `CyberSafeAi-tester-<tag>.apk`, and publishes a pre-release.

## Rules
- Never commit APK/AAB files, keystores (`*.jks`, `*.keystore`), `google-services.json`, or tokens to this repo.
- Debug APKs use the Firebase App Check **debug** provider; never ship them to real users.
