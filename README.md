# Intern-al Security Game

## Intro

**Intern-al Security** is an interactive cybersecurity awareness game designed to help players recognize and avoid email phishing attacks. Through 10 progressively challenging levels, players learn to identify suspicious emails by analyzing sender address, subject line, content, and URLs. The game combines education with engaging gameplay to build practical skills in detecting real-world phishing attempts.

## Solved Problem - Email Phishing

Email phishing remains one of the most common and dangerous cybersecurity threats. Many people fall victim to these scams because they don't know what warning signs to look for.

**Intern-al Security** addresses this problem by:
- Teaching players to recognize common phishing tactics (urgency, fake domains, suspicious links)
- Providing hands-on practice in a safe, simulated environment
- Offering immediate feedback to reinforce learning
- Gradually increasing difficulty to build confidence and expertise

By playing this game, users develop the critical thinking skills needed to protect themselves and their organizations from phishing attacks in real life.

## Gameplay

Players take on the role of a security analyst reviewing incoming emails. For each email, you must decide whether to **ACCEPT** (legitimate) or **REJECT** (phishing).

**Game Flow:**
1. **Splash Screen** - Brief introduction to the game
2. **Main Menu** - Start your security training
3. **Email Review** - Analyze emails and make decisions
   - Read the sender address carefully
   - Check the subject line for urgency or suspicious wording
   - Examine the email content for red flags
   - Look for fake URLs or domains
4. **Immediate Feedback** - Learn from correct and incorrect answers
5. **Level Summary** - Review your performance and learn phishing detection tips
6. **Progress** - Advance through 10 levels of increasing difficulty

**Scoring:**
- You must achieve a **perfect score** (100% correct) to unlock the next level
- Can retry levels to improve your skills
- Each level contains 3-7 emails with varying difficulty

**Progression:**
- **Levels 1-2:** 3 emails - Easy (obvious phishing indicators)
- **Levels 3-4:** 4 emails - Moderate (more subtle clues)
- **Levels 5-6:** 5 emails - Medium-Hard (requires careful analysis)
- **Levels 7-8:** 6 emails - Difficult (very convincing phishing)
- **Levels 9-10:** 7 emails - Expert (extremely realistic threats)

**Demo Video:** https://youtu.be/isYiJ42IZwo

## Why This Game is Educative?

**Intern-al Security** is a practical training tool that teaches real-world cybersecurity skills:

### 1. **Learning by Doing**
Instead of passively reading about phishing, players actively analyze emails and make decisions, which leads to better retention and understanding.

### 2. **Progressive Difficulty**
The game starts with obvious phishing examples and gradually introduces more sophisticated attacks.

### 3. **Educational Tips**
After each level, players receive actionable security tips based on real phishing tactics.

### 4. **Safe Practice Environment**
Players can make mistakes and learn from them without real-world consequences, building the muscle memory needed to spot threats in actual email inboxes.

### 5. **Realistic Scenarios**
All emails in the game are based on real phishing techniques used by attackers today, making the skills directly transferable to real life.

### 6. **Gamification Encourages Engagement**
The challenge of achieving perfect scores and unlocking levels motivates players to stay engaged and continue learning.

## Used Technologies

### Godot Engine (v4.5.1)
**Godot** is a free, open-source game engine that powers the entire game. We chose Godot because:
- Cross-platform support (Windows, Android, Web, Linux, macOS)
- Lightweight and efficient performance
- Powerful UI system ideal for menu-driven games
- Active community and excellent documentation

**Key Godot features used in this project:**
- Scene system for modular game design
- Control nodes for UI elements (buttons, labels, panels)
- JSON parsing for dynamic email content
- Scene transitions for smooth gameplay flow

### GDScript
**GDScript** is Godot's built-in scripting language. All game logic is written in GDScript:
- Email loading and parsing from JSON files
- Score tracking and level progression
- Button interactions and user input handling
- Scene management and transitions
- Game state management through Global autoload

### AI Usage

Please check `./ai_usage.md`.

## How to Install

**Supported Operating Systems:**
* Windows (10 or later)
* Android (API level 16 or later)

**Requirements:**
No additional programs are required except a tool to extract ZIP archives.

### How to Install on Windows

1. Download `Intern-al Security - Windows.zip`
2. Extract the archive to a folder of your choice
3. Open the extracted folder
4. Double-click `Intern-al Security.exe`
5. Play and enjoy!

**Note:** Windows may show a security warning for unsigned applications. Click "More info" -> "Run anyway" to proceed.

### How to Install on Android

1. Download `Intern-al Security - Android.zip` to your Android device
2. Extract the archive using a file manager app
3. Locate and tap `Intern-al Security.apk`
4. If prompted, allow installation from unknown sources:
   - Go to **Settings** -> **Security** -> Enable **Unknown sources**
   - Or grant permission for your file manager to install apps
5. Android may ask to scan the app via **Play Protect**—allow this to proceed
6. Tap **Install**
7. Once installed, tap **Open** to play!

**Note:** The "unknown sources" setting can be disabled after installation for security.

---

## Developer Instructions

The following sections are for developers who want to build or export the game themselves.

## How to Build

**Prerequisites:**
- Godot Engine 4.5.1 or later installed
- Project files cloned or downloaded

**Steps:**
1. Open Godot Engine
2. Click **Import** and select the project folder
3. Once the project loads, press **F5** or click the **▶ Play** button (top-right corner)
4. If successful, the game will launch and you can test it immediately

**Troubleshooting:**
- If assets fail to load, go to **Project** -> **Reload Current Project**
- Ensure all JSON files are in the `res://data/` directory

## How to Export

### How to Export for Windows

1. Open your project in Godot Engine
2. Go to **Project** -> **Export...**
3. If this is your first time exporting for Windows:
   - Click **Add...** -> Select **Windows Desktop**
   - Download export templates if prompted
4. Select **Windows Desktop (Runnable)** -> Click **Export Project...**
5. Create a `build` directory, then a `Intern-al Security - Windows` subdirectory
6. Enter filename: `Intern-al Security.exe`
7. Click **Save**
8. Test the exported game by opening `build/Intern-al Security - Windows/Intern-al Security.exe`
9. Compress the entire `Intern-al Security - Windows` folder into a ZIP archive
10. Share `Intern-al Security - Windows.zip` with others!

**Export Settings Recommendations:**
- Enable **Embed PCK** to bundle all resources into the .exe
- Enable **64-bit** for better performance

### How to Export for Android

1. Open your project in Godot Engine
2. Go to **Project** -> **Export...**
3. If this is your first time exporting for Android:
   - Click **Add...** -> Select **Android**
   - Configure Android SDK paths if needed
   - Download export templates if prompted
4. Select **Android (Runnable)** -> Click **Export Project...**
5. Create a `build` directory, then an `Intern-al Security - Android` subdirectory
6. Enter filename: `Intern-al Security.apk`
7. Click **Save**
8. Transfer the APK to an Android device and test
9. Compress the exported directory into a ZIP archive
10. Share `Intern-al Security - Android.zip` with others!

**Android Export Notes:**
- Minimum SDK version: 21 (Android 5.0)
- Target SDK version: 34 (Android 14)
