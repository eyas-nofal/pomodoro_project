# Flutter Pomodoro Timer

A 25-minute Pomodoro focus countdown timer built with Flutter and an animated circular progress indicator.

**Flutter · Dart · `percent_indicator`**

---

## Features

- **25-Minute Focus Countdown:** Counts down from `25:00` in `MM:SS` format using 1-second ticks.
- **Circular Progress Ring:** Animates remaining session progress via `CircularPercentIndicator` from the `percent_indicator` package.
- **Session Controls:** Toggle between **START** and **STOP**, and use the **RESET** button (shown while the timer is active) to return to `25:00`. Automatically resets to `25:00` when the countdown reaches `00:00`.

## Implementation Detail

Uses `Timer.periodic` in `lib/main.dart` to decrement a `Duration(minutes: 25)` state every second and prevents duplicate timers when already running.

> **Scope note:** Implements the 25-minute focus countdown session; separate short/long break intervals are not implemented in this version.

---

## Prerequisites & Setup

### Prerequisites
- **Flutter SDK** and **Dart SDK** `^3.9.2`

### Run Locally
```bash
git clone https://github.com/eyas-nofal/pomodoro_project.git
cd pomodoro_project
flutter pub get
flutter run
```