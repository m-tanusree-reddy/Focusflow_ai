# FocusFlow AI Productivity App 💙

FocusFlow is a premium, ADHD-friendly cognitive support and task-management application built with **Flutter**. Designed specifically to reduce cognitive load and sensory overwhelm, FocusFlow uses a visual style tailored for neurodiverse individuals, combined with smart task chunking, a Pomodoro timer, ambient virtual rewards, and daily scheduling recommendations.

---

## 🎨 The Core Idea: "Visual Quieting"

Individuals with ADHD often face sensory overload, executive dysfunction, and decision paralysis. Traditional productivity apps rely on dense lists, sharp borders, high-contrast primary colors, and intrusive popups—which can induce anxiety or fatigue.

FocusFlow mitigates these friction points through **Visual Quieting**:
* **Low-Arousal Palette ("Serene Focus"):** HSL-derived colors. Warm, soothing Lavender (`#7B61FF`), calming Powder Blue (`#B0E0E6`), and comforting Growth Green (`#98FB98`) washed over a soft off-white surface (`#F4FAFD`).
* **Sleek Organic Pebble Shapes:** Standard card structures feature **32dp organic rounded corners** to soothe visual processing. Buttons use full pill shapes (`999dp`).
* **Ambient Glow Shadows:** Diffused container backdrops (`blur: 32px`, `spread: -4px`) using primary lavender washes with very low opacities (`rgba(123,97,255, 0.08)`), replacing harsh, dark borders.
* **Friendly Companion Interactions:** Integrates an ambient conversational AI chatbot avatar that guides, simplifies, and encourages without inducing pressure.

---

## 🔄 Adaptive Screen-to-Screen Flow

FocusFlow translates 7 core design screens into an interactive, state-driven productivity loop:

1. **Step-by-Step Onboarding ([welcome_screen.dart](lib/screens/welcome_screen.dart)):** Toggles primary productivity goals (Study, Work, Fitness, Personal Tasks) alongside interactive energy moods (😴 Low energy, 🙂 Okay, ⚡ Motivated).
2. **Adaptive Focus Dashboard ([dashboard_screen.dart](lib/screens/dashboard_screen.dart)):** Adapts daily task recommendations dynamically depending on your current energy. Offers an encouraging conversational welcome bubble ("You seem low energy today. Let's start small.").
3. **Sub-Step Breakdown ([task_breakdown_screen.dart](lib/screens/task_breakdown_screen.dart)):** Alleviates decision anxiety by chunking massive tasks (e.g. *Prepare AI Assignment*) into checkable micro-goals, incorporating custom Pomodoro sprint guides.
4. **Active Focus Timer ([focus_mode_screen.dart](lib/screens/focus_mode_screen.dart)):** A large, real-time circular countdown clock ticking downwards with smooth responsive circular indicators and pause/skip controllers.
5. **Growth Garden ([garden_screen.dart](lib/screens/garden_screen.dart)):** Sprouts growing virtual flowers (Lavender Bloom, Mint Shoot, Sunflower Bud) based on cumulative focus minutes. Fully grown plants unlock achievements and bloom.
6. **Progress Analytics ([progress_screen.dart](lib/screens/progress_screen.dart)):** Displays custom weekly focus bar charts and suggests optimal workspaces (e.g., "Evening Flow State - you focus better during evenings. Consider deep work after 6:00 PM today").
7. **Break Reminders ([reminders_screen.dart](lib/screens/reminders_screen.dart)):** Prompts responsive break or task-reduction options when a timer concludes ("Just 5 minutes to breathe", "Make it easier").

---

## 📂 Project Architecture

The codebase is organized into clean, reusable modules:

```text
focusflow_app/
├── lib/
│   ├── main.dart              <- Root entrypoint, providers, and floating bottom navigation router
│   ├── theme/
│   │   └── focus_theme.dart   <- Visual tokens, pebble decorators, color schemes, and styles
│   ├── models/
│   │   └── focus_state.dart   <- Main ADHD support state manager, timer tick logic, and data structures
│   └── screens/
│       ├── welcome_screen.dart        <- Onboarding goals & mood selection
│       ├── dashboard_screen.dart      <- Home task hub & companion tips
│       ├── task_breakdown_screen.dart <- Sub-task checklist & Pomodoro sprint cards
│       ├── focus_mode_screen.dart     <- Circular count-down circular timer
│       ├── garden_screen.dart         <- Plant growth milestone grids
│       ├── progress_screen.dart       <- Analytical bar charts & optimization nudges
│       └── reminders_screen.dart      <- Session break review overlays
```

---

## ⚙️ Configuration & Prerequisites

To configure and run the FocusFlow application locally, ensure you have the following prerequisites installed:

### 1. Flutter SDK
* Ensure the Flutter SDK is installed on your machine.
* Verify the installation by running:
  ```powershell
  flutter --version
  ```
  *(Minimum SDK requirement: SDK `^3.11.5` / Flutter `3.41.0` or higher)*

### 2. Dependency Setup
We incorporate simple State Management and beautiful Typography:
* **`provider`:** Facilitates clean, ADHD-friendly reactive state updates.
* **`google_fonts`:** Dynamically imports Google Fonts, ensuring robust cross-platform terminal font rendering.

To fetch and install all dependencies:
```powershell
flutter pub get
```

---

## 🚀 Running the Project

FocusFlow is fully responsive and compiled for Web, Mobile, and Desktop platforms.

### 🌐 Option A: Run Dynamically in the Browser (Recommended)
You can launch the Flutter application inside a local Chrome or Edge sandbox:
```powershell
flutter run -d chrome
```

### 📦 Option B: Build and Host locally
To compile a lightweight, highly optimized web bundle and host it locally on your computer:
```powershell
# 1. Compile the production bundle
flutter build web

# 2. Host the compiled assets using a Python server
python -m http.server 8080 --directory build/web
```
Once started, you can navigate your browser to **`http://localhost:8080`** to test the complete visual onboarding, active timer, and growth mechanics!

### 📱 Option C: Run on Desktop or Emulators
To launch FocusFlow as a native app on your desktop (Windows/macOS) or mobile emulator:
```powershell
# List available device targets
flutter devices

# Run on selected target
flutter run -d windows
```

---

## 🧪 Running Widget Tests

Ensure all visual widgets and onboarding components render correctly:
```powershell
flutter test
```
