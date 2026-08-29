# Kitchen Assistant

A cross-platform Flutter application for discovering, sharing, and managing
recipes — built as a graduation project. Users can create an account, browse
and search community recipes, save favorites, upload their own recipes with
photos, comment and like recipes, manage per-user shopping lists, and get
recipe ideas from an AI assistant powered by OpenAI's API.

## Features

- **Authentication** — email/password sign up, login, and password reset via
  Firebase Authentication.
- **Recipe feed** — browse all community recipes with live search by title.
- **Recipe details** — tabbed view (overview / ingredients / steps), likes,
  and a comment section.
- **Favorites** — save recipes to a personal favorites list.
- **Add your own recipe** — upload a photo (Firebase Storage), title,
  description, ingredients, and steps (Cloud Firestore).
- **Profile** — view and delete your own recipes.
- **Shopping lists** — create multiple named shopping lists, add/edit/check
  off items.
- **AI Assistant** — ask for recipe ideas; powered by the OpenAI Chat
  Completions API.

## Tech Stack

- **Framework:** Flutter (Dart)
- **Backend:** Firebase (Authentication, Cloud Firestore, Storage)
- **AI:** OpenAI API (`gpt-3.5-turbo`)
- **Packages:** `cloud_firestore`, `firebase_auth`, `firebase_storage`,
  `file_picker`, `http`

## Getting Started

### Prerequisites

- Flutter SDK (^3.7.2)
- A Firebase project with Authentication, Firestore, and Storage enabled
- An OpenAI API key (for the AI Assistant feature)

### Setup

1. Clone the repository and install dependencies:
   ```bash
   flutter pub get
   ```

2. **Firebase:** this project already includes `lib/firebase_options.dart`
   and `android/app/google-services.json` for the project's own Firebase
   instance. To run against your own Firebase project instead, run:
   ```bash
   flutterfire configure
   ```

3. **OpenAI key:** copy the example config file and add your own key —
   this file is git-ignored and will never be committed:
   ```bash
   cp lib/config.dart.example lib/config.dart
   ```
   Then edit `lib/config.dart`:
   ```dart
   const String openAIKey = 'your-real-key-here';
   ```

4. Run the app:
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── main.dart                 # App entry point & route definitions
├── firebase_options.dart     # Auto-generated Firebase config
├── config.dart                # Local-only: OpenAI key (git-ignored)
├── screens/
│   ├── login_screen.dart
│   ├── signup_screen.dart
│   ├── home_screen.dart
│   ├── add_recipe_screen.dart
│   ├── recipe_detail_screen.dart
│   └── profile_screen.dart
├── widgets/
│   └── recipe_card.dart
└── utils/
    └── ai_service.dart        # OpenAI API integration
```

## Known Limitations / Next Steps

- Shopping lists are kept in memory only and are not yet persisted to
  Firestore, so they reset on logout or app restart.
- Firestore security rules are not included in this repo; production use
  would require rules restricting writes to authenticated owners.
- No automated tests beyond a basic widget smoke test.

## Security Notes

- `lib/config.dart` (contains the OpenAI key) and any `.env` files are
  git-ignored and must never be committed. Use `lib/config.dart.example`
  as a template.
- The Firebase `apiKey` values in `firebase_options.dart` are public client
  identifiers (not secrets) — access is controlled by Firebase security
  rules, so it's standard practice for them to be present in the repo.
