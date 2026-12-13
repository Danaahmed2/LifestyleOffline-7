# Mind Garden — Flutter + trained ML models

## What's connected
- Flutter Insights screen calls the Python API for both predictions.
- `backend/models/` contains the four supplied artifacts.
- `POST /predict/adherence` loads the supplied Linear Regression model and its feature list.
- `POST /predict/productivity` loads the supplied XGBoost classifier and metadata.
- `GET /health` confirms that both models loaded.

## Run the ML API (Windows)
Open PowerShell in `mind_garden/backend`:

```powershell
py -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
uvicorn main:app --host 0.0.0.0 --port 8000
```

In a second PowerShell window, check:
```powershell
Invoke-RestMethod http://127.0.0.1:8000/health
python test_models.py
```

Keep the API running while using the app.

## Run Flutter
From the `mind_garden` folder:
```powershell
flutter create . --platforms=android
flutter pub get
flutter run
```
The default API URL is `http://10.0.2.2:8000`, which is the host PC from the Android Studio emulator.

Because this local demo uses HTTP (not HTTPS), after `flutter create . --platforms=android`, add `android:usesCleartextTraffic="true"` to the `<application ...>` element in `android/app/src/main/AndroidManifest.xml`. Ensure the manifest also contains `<uses-permission android:name="android.permission.INTERNET" />` directly under the `<manifest>` element.

For a real Android phone on the same Wi-Fi, start the API with `--host 0.0.0.0`, find the PC's LAN IPv4 address with `ipconfig`, then run:
```powershell
flutter run --dart-define=ML_API_URL=http://YOUR_PC_IPV4:8000
```
Allow Python/port 8000 through Windows Firewall on a private network if prompted.

## Input notes
The Insights screen asks for the exact feature values expected by the supplied models. Habit adherence rates are fractions from 0 to 1. Mood/productivity scales and `bedtime_num` must use the same definitions and encoding as the original training notebook. The example values prefilled in the screen are editable placeholders, not personal measurements.

## Compatibility and security
The model files are Python pickle/joblib artifacts. Only load model files from a trusted source. The API is intended for local development/demo use; before public deployment, restrict CORS, add authentication, HTTPS, rate limiting, and persistent user data storage.


## Release preparation
- `backend/Dockerfile` packages the API and the supplied model artifacts for a Docker host.
- See `FINAL_BUILD_GUIDE_AR.txt` for deployment and APK build steps in Arabic.
- On Windows, after deploying the API over HTTPS and installing Flutter + Android Studio, run:
  `./BUILD_ANDROID_WINDOWS.ps1 -ApiUrl "https://YOUR-API-HOST"`
- The generated APK path is `build/app/outputs/flutter-apk/app-release.apk`.

## Build APK through GitHub (no local Android Studio required)
This repository includes `.github/workflows/build-android-apk.yml`. It generates the Android platform files in the GitHub runner and builds a release APK.

1. Deploy `backend/` using the root `render.yaml` Blueprint, or deploy the Dockerfile yourself.
2. Copy the public HTTPS API base URL.
3. In GitHub, open **Actions** → **Build Mind Garden Android APK** → **Run workflow**.
4. Paste the API base URL into the `api_url` input and run the workflow.
5. Download `mind-garden-release-apk` from the successful run's **Artifacts** section.

See `GITHUB_UPLOAD_AND_APK_AR.txt` for Arabic step-by-step instructions. The workflow builds the APK; it does not automatically publish the API or sign the app with a personal Play Store key.
