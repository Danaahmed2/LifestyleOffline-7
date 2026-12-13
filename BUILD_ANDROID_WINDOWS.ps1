$ErrorActionPreference = 'Stop'

param(
  [Parameter(Mandatory=$true)]
  [string]$ApiUrl
)

if ($ApiUrl -notmatch '^https://') {
  throw 'For a release APK, provide the public HTTPS URL of the deployed Mind Garden API.'
}

if (-not (Get-Command flutter -ErrorAction SilentlyContinue)) {
  throw 'Flutter SDK is not installed or not on PATH. Install Flutter and Android Studio, then reopen PowerShell.'
}

if (-not (Test-Path '.\android\app\src\main\AndroidManifest.xml')) {
  flutter create . --platforms=android
  if ($LASTEXITCODE -ne 0) { throw 'flutter create failed.' }
}

$manifest = '.\android\app\src\main\AndroidManifest.xml'
$content = Get-Content $manifest -Raw
if ($content -notmatch 'android.permission.INTERNET') {
  $content = $content -replace '(<manifest[^>]*>)', '$1' + "`r`n    <uses-permission android:name=`"android.permission.INTERNET`" />"
  Set-Content -Path $manifest -Value $content -Encoding UTF8
}

flutter pub get
if ($LASTEXITCODE -ne 0) { throw 'flutter pub get failed.' }

flutter build apk --release "--dart-define=ML_API_URL=$ApiUrl"
if ($LASTEXITCODE -ne 0) { throw 'Flutter APK build failed.' }

Write-Host 'APK created at: build\app\outputs\flutter-apk\app-release.apk'
