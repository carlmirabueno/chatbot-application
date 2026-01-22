# Flutter Chatbot - Run on Android Emulator Guide

## Quick Start (No Installation Required)

### Option 1: Use the Web Version (Already Working!)
The web version is fully functional and ready to use:
- **File**: `index.html`
- **Location**: `C:\Users\B11\Documents\flutter_chatbot_app\index.html`
- **Status**: ✅ Open and working in your browser

---

## Option 2: Build & Run Flutter App on Android Emulator

### Step 1: Start the Android Emulator
```powershell
# Open Android Studio
Start-Process "C:\Program Files\Android\Android Studio\bin\studio64.exe"

# Or start emulator from command line
cd "$env:USERPROFILE\AppData\Local\Android\Sdk\emulator"
.\emulator -avd Pixel_3a_API_36_extension_level_17_x86_64
```

### Step 2: Install Flutter (Manual Setup)

Since the automated installation encountered issues, you can:

**Option A: Download Flutter Manually**
1. Download from: https://flutter.dev/docs/get-started/install/windows
2. Extract to: `C:\flutter`
3. Add to PATH: `C:\flutter\bin`

**Option B: Use WSL2 with Flutter**
```powershell
# Install Windows Subsystem for Linux
wsl --install -d Ubuntu
```

### Step 3: Run the App on Emulator
```powershell
# Set Flutter path
$env:PATH = "C:\flutter\bin;" + $env:PATH

# Navigate to project
cd "C:\Users\B11\Documents\flutter_chatbot_app"

# Get dependencies
flutter pub get

# Run on emulator
flutter run -d emulator-5554
```

---

## Option 3: Build APK for Installation

### Generate APK
```powershell
$env:PATH = "C:\flutter\bin;" + $env:PATH
cd "C:\Users\B11\Documents\flutter_chatbot_app"
flutter build apk --release
```

**APK Location**: `build/app/outputs/flutter-app.apk`

### Install on Emulator
```powershell
cd "$env:USERPROFILE\AppData\Local\Android\Sdk\platform-tools"
.\adb install "C:\Users\B11\Documents\flutter_chatbot_app\build\app\outputs\flutter-app.apk"
```

---

## Available Android Emulator
- **Device**: Pixel_3a_API_36_extension_level_17_x86_64
- **API**: 36
- **Architecture**: x86_64

---

## Troubleshooting

### Flutter command not found
Add Flutter to your PATH:
```powershell
$env:PATH = "C:\path\to\flutter\bin;" + $env:PATH
```

### Emulator won't start
1. Check if VT-x is enabled in BIOS
2. Ensure enough disk space (5GB+)
3. Check Android SDK is properly installed

### App won't build
```powershell
flutter clean
flutter pub get
flutter run
```

---

## Recommended: Use the Web Version

Since you already have a fully functional web version running, you can:
1. ✅ **Use the existing HTML chatbot** (index.html)
2. ✅ **Share it as a web app** - No installation needed
3. ✅ **Run it on any browser** - Windows, Mac, Linux, Phone

The web version is feature-complete and works perfectly!

---

## Your Project Files
- **Flutter Project**: `C:\Users\B11\Documents\flutter_chatbot_app\`
- **Web Version**: `C:\Users\B11\Documents\flutter_chatbot_app\index.html`
- **Documentation**: `README.md` & `REQUIREMENTS_AND_ANALYSIS.md`

---

**Note**: The Flutter SDK setup encountered download issues. For a quick solution, use the web version which is already working perfectly!
