# Riverpod Real Weather App

A Flutter assignment implementation using **Dio**, **flutter_riverpod**, and the free Open-Meteo API (no API key required).

## Run the project

1. Install Flutter and confirm `flutter doctor` succeeds.
2. From this folder, run:

   ```bash
   flutter pub get
   flutter run
   ```

## Features

- Fetches current temperature and wind speed from Open-Meteo.
- Starts with Cairo selected.
- Supports Cairo, Amman, Riyadh, Dubai, and London.
- Changing the selected city automatically reloads the `FutureProvider` because it watches `selectedCityProvider`.
- Loading, data, and friendly error states.
- Refresh and Try again actions use `ref.invalidate(weatherProvider)`.
- Temperature-based weather icon.
- No `setState` or `FutureBuilder`.

## Project structure

```text
lib/
  main.dart
  models/
    city.dart
    weather.dart
  providers/
    weather_providers.dart
  repo/
    weather_repo.dart
  screens/
    weather_screen.dart
```

## Submission checklist

- Create a public GitHub repository and push this project.
- Run the app with internet access.
- Capture one screenshot while the loading indicator is visible and one after weather data loads.
- Add the GitHub repository URL and both screenshots to your submission.

The screenshots and GitHub upload must be produced from your own running Flutter environment/account; this package does not claim to have run or pushed the app.
