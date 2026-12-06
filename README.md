# Persian Localization Tool for Flutter

A Dart static AST and data-flow analysis CLI and library built on `package:analyzer` to automate extracting hardcoded Persian UI strings from Flutter codebases, generating `.arb` localization files, and rewriting Dart source files to use `AppLocalizations`.

## Why Static AST + Data-Flow Analysis?

Regex-based string extractors break on multi-line strings, string interpolation, non-UI keys/routes, and strings passed through custom wrapper widgets. This tool uses Dart's full `AnalysisContextCollection` type resolution to trace `String` values from fields, getters, and constructor parameters into UI text primitives.

## Architecture (`lib/src/`)

* **`analyzer/`:** `UiVocabularyAnalyzer`, `TypedEvidenceVisitor`, and `_DataFlowVisitor` propagate `Widget` inheritance across project classes and score evidence to distinguish UI text from internal identifiers or asset paths.
* **`domain/models/`:** Core models (`UiVocabulary`, `StringLocation`, `ExtractionState`, `Replacement`, `ConcatenationAnalysis`).
* **`infrastructure/`:** `extractor.dart`, `file_generator.dart`, and `source_replacer.dart` (performs offset-sorted reverse source rewriting with `.backup` safety copies).
* **`application/` & `presentation/cli/`:** `LocalizationService` and `CliRunner` (`all`, `analyze-ui`, `extract`, `build`, `replace`, `append`, `analyze`, `help`).

## Usage

```bash
dart pub get
dart run bin/localize_persian.dart all --project /path/to/flutter_app
```

## Known Limitations & Roadmap

* `test` is declared in `pubspec.yaml`, but unit tests for the AST visitors and `SourceReplacer` still need to be added under `test/`.
* A legacy entrypoint `localize_persian.dart` exists at the repository root alongside `bin/localize_persian.dart` and should be consolidated.
