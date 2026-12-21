# NutriLens

[![Flutter tests](https://github.com/RehanAhmadDev/nutri_lens/actions/workflows/flutter-tests.yml/badge.svg)](https://github.com/RehanAhmadDev/nutri_lens/actions/workflows/flutter-tests.yml)

**Nutrition journal** · Riverpod · Gemini · Supabase

Take a food photo, review estimated nutrients and explore previous entries. The estimates are approximate.

## Follow the data

**Food photo → Gemini response → nutrient model → history**

[Image analysis](lib/data/gemini_service.dart) · [Response parsing](lib/domain/food_model.dart) · [Weekly analytics](lib/presentation/providers/weekly_analytics_provider.dart)

## Test a specific behavior

The model accepts integer values and numeric strings. Unparseable values fall back to zero, so a zero may also mean missing data.

Use Flutter with Dart 3.11 or compatible later 3.x. The [model tests](test/widget_test.dart) use local fixtures and require no account.

```sh
git clone https://github.com/RehanAhmadDev/nutri_lens.git
cd nutri_lens
flutter pub get
flutter test
```

## Run the app

The app imports a local `lib/utils/api_constants.dart` that is excluded from the repository. For local development, provide an `ApiConstants` class with the static strings `supabaseUrl`, `supabaseAnonKey` and `geminiApiKey`. Keep local settings untracked. Use a backend for production AI requests.

This repository does not include a complete Supabase schema. Connect an isolated development project with matching tables and policies before running `flutter run` on an Android device.

[Explore other projects by Rehan Ahmad](https://github.com/RehanAhmadDev)
