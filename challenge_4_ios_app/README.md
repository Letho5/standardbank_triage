# Challenge 4: Fix My Broken App

## The Scenario

You've joined a small team building **Loadshed Tracker** — an iOS app that shows load shedding schedules for South African suburbs. The app lets users browse areas, view upcoming outage slots, and save favourite areas.

The previous developer left mid-sprint. The app *mostly* works, but it has several bugs that are causing crashes, incorrect data, and poor performance. Your manager says: *"Users are complaining. The schedules show wrong times, the app freezes sometimes, and it leaks memory like crazy. Fix it and ship it."*

Your job: **Find the bugs, fix them, and add one new feature.**

---

## Setup

### Requirements

- **macOS** with **Xcode 15+** (free from the Mac App Store)
- **iOS 17+ Simulator** (installed via Xcode)
- No external dependencies — the app uses only Apple frameworks

### Project Setup

1. Open Xcode → **File → New → Project**
2. Choose **App** (iOS) → Next
3. Set:
   - Product Name: `LoadshedTracker`
   - Interface: **SwiftUI**
   - Language: **Swift**
   - Uncheck "Include Tests" (you can add them later if you want)
4. Create the project
5. **Replace** the generated source files with the files from the `LoadshedTracker/` folder in this challenge
6. **Add** the `MockData/schedules.json` file to your project (drag into Xcode, check "Copy items if needed" and add to the LoadshedTracker target)
7. Build and run on the iOS Simulator

See `SETUP.md` for detailed step-by-step instructions with screenshots descriptions.

---

## Your Task

### Part 1: Find and Fix the Bugs

There are **5 intentional bugs** in the codebase. They range from obvious (app crashes) to subtle (wrong data displayed).

For each bug you find:
1. Describe the symptom (what goes wrong from the user's perspective)
2. Explain the root cause (why it happens technically)
3. Show your fix (the code change)
4. Explain how you verified it's fixed

### Part 2: Add a Feature

Implement **one** of the following features (your choice):

**Option A: Search & Filter**
- Add a search bar to the area list
- Filter areas by name as the user types
- Handle empty states ("No areas match your search")

**Option B: Local Notifications**
- Let users opt in to notifications for their favourite areas
- Send a notification 30 minutes before a scheduled outage
- Handle notification permissions gracefully

**Option C: Offline Support**
- Cache the schedule data locally so the app works without internet
- Show a "last updated" timestamp
- Display a banner when showing cached (potentially stale) data

### Part 3: Document Your Work

Write a brief `README.md` covering:
- Each bug you found and how you fixed it
- Which feature you chose and why
- Any architectural decisions you made
- What you'd improve with more time

---

## Hints

- Run the app and USE it before reading the code. Notice what feels wrong.
- The Xcode debugger, Memory Graph, and Instruments are your friends.
- Pay attention to the console output — some bugs log warnings.
- Think about what happens when the network is slow or unavailable.
- SwiftUI previews can help you iterate on UI fixes quickly.
- The mock data file is your "API" — look at its structure carefully.

---

## What We're Evaluating

| Criteria | What we're looking for |
|----------|----------------------|
| Bugs found and fixed | Did you identify the real issues and resolve them correctly? |
| Explanation quality | Do you understand *why* each bug happens, not just *what* to change? |
| Feature implementation | Does your chosen feature work well and fit the app's architecture? |
| Code quality | Does it follow Swift conventions and SwiftUI patterns? |
| Prompt log | How did you use AI to help you debug and build? |

> Remember: you'll walk us through your submission in an interview. Make sure you can explain every bug fix and demonstrate your feature live.

---

## Files

```
LoadshedTracker/
├── LoadshedTrackerApp.swift          ← App entry point
├── Models/
│   ├── Area.swift                    ← Area data model
│   └── Schedule.swift                ← Schedule/slot data model
├── Services/
│   ├── APIService.swift              ← Network layer
│   └── StorageService.swift          ← Local persistence
├── ViewModels/
│   └── ScheduleViewModel.swift       ← Business logic
└── Views/
    ├── ContentView.swift             ← Main tab view
    ├── ScheduleListView.swift        ← Area list
    └── AreaDetailView.swift          ← Schedule detail

MockData/
└── schedules.json                    ← Mock API response data
```

---

## Time Expectation

This should take **4–6 hours**. Finding 3+ bugs and implementing one feature well is a strong result. Don't over-engineer — clean, working code that you can explain beats a complex solution you can't.

> Simple and explainable always wins over impressive and opaque.
