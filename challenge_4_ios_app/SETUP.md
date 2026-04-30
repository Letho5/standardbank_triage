# Xcode Project Setup Guide

Follow these steps to get the Loadshed Tracker app running in Xcode.

---

## Prerequisites

- macOS 14 (Sonoma) or later
- Xcode 15 or later (free from the Mac App Store)
- An iOS 17+ Simulator (Xcode installs this automatically)

---

## Step-by-Step Setup

### 1. Create a New Xcode Project

1. Open Xcode
2. Select **File → New → Project** (or press ⇧⌘N)
3. Under **iOS**, select **App** → Click **Next**
4. Fill in:
   - **Product Name:** `LoadshedTracker`
   - **Team:** Your personal team (or "None")
   - **Organization Identifier:** `com.yourname` (anything works)
   - **Interface:** SwiftUI
   - **Language:** Swift
   - **Storage:** None
   - Uncheck "Include Tests" (optional — you can add tests later)
5. Click **Next** → Choose a location → Click **Create**

### 2. Replace the Source Files

1. In Xcode's Project Navigator (left sidebar), **delete** the auto-generated files:
   - `ContentView.swift`
   - `LoadshedTrackerApp.swift`
   - (Move to Trash when prompted)

2. In Finder, open the `LoadshedTracker/` folder from this challenge

3. **Drag the entire contents** of `LoadshedTracker/` into the Xcode Project Navigator:
   - `LoadshedTrackerApp.swift`
   - `Models/` folder
   - `Services/` folder
   - `ViewModels/` folder
   - `Views/` folder

4. When prompted:
   - ✅ Check "Copy items if needed"
   - ✅ Check "Create groups"
   - ✅ Ensure `LoadshedTracker` target is selected
   - Click **Finish**

### 3. Add the Mock Data

1. In Finder, open the `MockData/` folder from this challenge
2. Drag `schedules.json` into the Xcode Project Navigator (into the LoadshedTracker group)
3. When prompted:
   - ✅ Check "Copy items if needed"
   - ✅ Ensure `LoadshedTracker` target is selected
   - Click **Finish**

### 4. Build and Run

1. Select an iOS Simulator from the device dropdown (e.g., "iPhone 15")
2. Press **⌘R** (or click the Play button)
3. The app should build and launch in the Simulator

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| "No such module" error | Clean build folder: **Product → Clean Build Folder** (⇧⌘K) |
| Files not found | Make sure all files show the target membership checkbox (select file → File Inspector → Target Membership) |
| Simulator won't launch | Try **Window → Devices and Simulators** → Delete and re-add the simulator |
| Build succeeds but app crashes | This is expected — some bugs cause crashes. Check the console for clues. |

---

## Project Structure After Setup

Your Xcode project should look like this in the Navigator:

```
LoadshedTracker/
├── LoadshedTrackerApp.swift
├── Models/
│   ├── Area.swift
│   └── Schedule.swift
├── Services/
│   ├── APIService.swift
│   └── StorageService.swift
├── ViewModels/
│   └── ScheduleViewModel.swift
├── Views/
│   ├── ContentView.swift
│   ├── ScheduleListView.swift
│   └── AreaDetailView.swift
├── schedules.json
└── Assets.xcassets
```

---

## Notes

- The app uses **no external dependencies** — no CocoaPods, SPM packages, or Carthage
- Everything runs on Apple's built-in frameworks (SwiftUI, Foundation, Combine)
- The app loads data from the bundled `schedules.json` file (simulating an API call)
- You're free to add packages if your feature implementation needs them, but it's not required
