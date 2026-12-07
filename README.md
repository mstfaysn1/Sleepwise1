# SleepWise 🌙

SleepWise is a Flutter mobile app that estimates suggested bedtimes or wake-up times using approximate 90-minute sleep cycles and a 15-minute allowance to fall asleep.

## Features
- Wake-up time and bedtime modes
- Time picker
- Suggestions for 4, 5, and 6 sleep cycles
- Dark purple interface
- Responsive layout

## Run locally

1. Install Flutter: https://docs.flutter.dev/get-started/install
2. Create a Flutter app scaffold:
   ```bash
   flutter create sleepwise
   ```
3. Replace `sleepwise/lib/main.dart` with the `lib/main.dart` file in this repository.
4. From the project directory, run:
   ```bash
   flutter pub get
   flutter run
   ```

## GitHub setup

Create a new repository on GitHub named `sleepwise` (do not initialize it with a README if you are pushing this folder as-is). Then, from the Flutter project directory:

```bash
git init
git add .
git commit -m "Initial SleepWise Flutter app"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/sleepwise.git
git push -u origin main
```

Replace `YOUR-USERNAME` with your GitHub username. Your repository link will be:

`https://github.com/YOUR-USERNAME/sleepwise`

## Note
Sleep-cycle timings are estimates, not medical recommendations. Sleep cycles vary between people, and adults generally need 7–9 hours of sleep.
