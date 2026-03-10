# Copilot Instructions – flutter_quiz (latihan_kuis_a)

## AI Interaction Style
When the user asks a question or requests a feature:
- **Do NOT generate full code implementations upfront.**
- Instead, **guide and explain**: describe what widget/class/pattern fits best, why it's appropriate, what it does, and how it connects to the existing code.
- Offer options when multiple approaches exist, with trade-offs.
- Only write code when the user explicitly asks ("show me", "implement this", "write the code").

## Project Overview
A Flutter learning project (quiz/exercise) built around a **movie app** with the following intended screens:
1. `LoginPage` – credential input with validation feedback via `SnackBar`
2. `MovieListPage` – displays a list of movies from dummy data
3. `MovieDetailPage` – (not yet created) shows details of a selected movie

All screens live in `lib/screen/`. The single data source is a hardcoded `List<MovieModel>` in `lib/models/movie_model.dart`.

## Data Model
`MovieModel` fields: `title`, `year`, `genre`, `director`, `casts (List<String>)`, `rating`, `synopsis`, `imgUrl`, `movieUrl`.
The global `movieList` variable in `movie_model.dart` is the sole data source — no API or database is used.

## Folder Structure
```
lib/
  main.dart              # Entry point, currently shows Hello World placeholder
  models/
    movie_model.dart     # MovieModel class + movieList dummy data
  screen/
    login_page.dart      # LoginPage (to be implemented)
    moviel_list_page.dart # MovieListPage (to be implemented, note typo in filename)
```

## Key Patterns in This Project
- All screens are `StatelessWidget` by default; convert to `StatefulWidget` when local state (e.g., form input, controllers) is needed.
- Navigation uses `Navigator.push` with `MaterialPageRoute`.
- User feedback uses `ScaffoldMessenger.of(context).showSnackBar(...)`.
- No state management library is used — keep it plain Flutter.
- `TextEditingController` is required for reading `TextField` values; dispose it in `StatefulWidget`.

## Development Commands
```bash
flutter pub get       # Install dependencies
flutter run           # Run on connected device/emulator
flutter analyze       # Static analysis (flutter_lints configured)
```

## Dependencies
Only Flutter SDK — no third-party packages are added yet (`pubspec.yaml` is minimal).
