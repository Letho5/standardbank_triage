# 👋 START HERE

Welcome to the internship challenge. This document tells you everything you need to get going.

---

## Step 1: Pick Your Challenge

You only need to complete **one** challenge. Pick the one that matches the role you're applying for:

| Folder | Challenge | You should pick this if... |
|--------|-----------|---------------------------|
| `challenge_1_fix_broken_model/` | Fix My Broken Model | You're applying for an **ML Engineering** role |
| `challenge_2_llm_tool/` | Build an LLM-Powered Tool | You're applying for an **AI Engineering** role |
| `challenge_3_data_analysis/` | Make Sense of This Mess | You're applying for a **Data Analyst / Data Scientist** role |
| `challenge_4_ios_app/` | Fix My Broken App | You're applying for an **iOS / Mobile Engineer** role |
| `challenge_5_mobile_app/` | Build an App for Mama Thandi | You're applying for a **Software Engineer / Mobile Developer** role |

> Want to do more than one? Go for it — but one solid submission beats two rushed ones.

---

## Step 2: Read the Brief

Open the `README.md` inside your chosen challenge folder. It contains:
- The scenario and context
- Setup instructions
- Exactly what you need to deliver
- Hints and evaluation criteria

**Read the full brief before writing any code.**

---

## Step 3: Set Up Your Environment

### Challenges 1, 2, and 3 (Python)

- **Python 3.9+** (3.10 or 3.11 recommended)
- **pip** for installing dependencies

```bash
cd challenge_X_folder/
pip install -r requirements.txt
```

Challenge 2 also requires an LLM API key (free tier is fine — see that challenge's README for details).

### Challenge 4 (iOS / Swift)

- **macOS** with **Xcode 15+** (free from the Mac App Store)
- **iOS 17+ Simulator** (installed via Xcode)
- No external dependencies — the app uses only Apple frameworks

See `challenge_4_ios_app/SETUP.md` for detailed project creation steps.

### Challenge 5 (Mobile — Any Platform)

- Use whatever tools and platform you're strongest in (iOS, Android, Flutter, React Native, PWA — your choice)
- Include clear setup instructions in your submission so we can run it

---

## Step 4: Do the Work

- Use AI tools freely (ChatGPT, Claude, Copilot, etc.) — we expect you to
- **Save your full AI chat history** as you go — you'll need it for submission
- Commit to git often — we may look at your history
- If you get stuck, document what you tried and move on

---

## Step 5: Submit

Create a **Git repository** (GitHub or GitLab) and share it with us **at least 24 hours before your scheduled interview**.

See `SUBMISSION_GUIDE.md` for the exact folder structure and what goes in each file.

---

## How We Evaluate Your Work

We care about three things equally:

### Your solution
Does it work? Is it correct? Did you actually solve the problem? We'd love to run your code end-to-end — but if something broke, show us what you were trying to do and where it went wrong. Partial progress with clear thinking still counts.

### Your AI collaboration
Your prompt log is not a formality — it's a scored part of your submission. We want to see how you break down problems, iterate on solutions, and critically evaluate AI output. The best candidates use AI as a thinking partner: asking targeted questions, testing suggestions, and pushing back when something doesn't make sense.

### Your understanding
You will walk us through your submission in a follow-up interview. **You must be able to explain every part of what you submitted.** A simple, working solution that you understand deeply is worth far more than a complex one you can't explain or maintain.

> **The golden rule:** If you can't explain it, don't submit it.

---

## Important Rules

1. **You MUST include your AI prompt log.** This is not optional. We evaluate how you use AI, not whether you use it.

2. **Aim for working code.** We'd love to run your solution end-to-end. If something broke along the way, that's okay — document what went wrong and what you'd fix. We'd rather see an honest attempt with clear thinking than nothing at all.

3. **You must understand your own submission.** We will ask you to explain it in a follow-up interview. If you can't walk us through your code and decisions confidently, it doesn't matter how impressive the solution looks.

4. **Submit at least 24 hours before your interview.** We need time to review your work before we meet.

5. **Time budget:** Each challenge is designed for **4–6 hours**. If you're past 8 hours, simplify.

6. **Questions?** If something is unclear, make a reasonable assumption and document it. We're testing how you handle ambiguity, not whether you can follow instructions perfectly.

---

## What Happens After You Submit

We'll review your work and invite shortlisted candidates to a **video call** where you'll:
- Screen-share and walk us through your solution
- Explain your decisions and trade-offs
- Possibly make a small live change
- Discuss your prompt log — what worked, what didn't
- Make sure you can present on Microsoft Teams

It's a conversation, not an exam. We want to see that you understand what you built and can talk about it clearly.

**Tip:** Before the interview, re-read your own submission. Be ready to explain any part of it.

---

## Files in This Package

```
challenges/
├── START_HERE.md              ← You are here
├── SUBMISSION_GUIDE.md        ← Detailed submission requirements
├── challenge_1_fix_broken_model/
│   ├── README.md              ← Challenge 1 brief
│   ├── broken_classifier.py   ← The buggy code to fix
│   ├── generate_dataset.py    ← Run this to create the dataset
│   └── requirements.txt
├── challenge_2_llm_tool/
│   ├── README.md              ← Challenge 2 brief
│   ├── requirements.txt
│   └── test_inputs/
│       └── sample_tickets.json
├── challenge_3_data_analysis/
│   ├── README.md              ← Challenge 3 brief
│   ├── generate_dataset.py    ← Run this to create the dataset
│   ├── starter_analysis.py    ← Optional starter skeleton
│   └── requirements.txt
├── challenge_4_ios_app/
│   ├── README.md              ← Challenge 4 brief
│   ├── SETUP.md               ← Xcode project setup guide
│   ├── LoadshedTracker/       ← Swift source files (with bugs)
│   │   ├── LoadshedTrackerApp.swift
│   │   ├── Models/
│   │   ├── Services/
│   │   ├── ViewModels/
│   │   └── Views/
│   └── MockData/
│       └── schedules.json     ← Mock API data
└── challenge_5_mobile_app/
    └── README.md              ← Challenge 5 brief (open-ended)
```

---

Good luck! 🚀
