# Example

Fresher is a command-line tool, and its example is the tool itself: `example/main.dart` points at the real usage, which lives in `bin/fresher.dart` and the test suite.

## Prerequisites

- A Dart SDK matching the package constraint in `pubspec.yaml`.
- Package dependencies installed in the repository root.

## Run

The meaningful demonstration is the tool maintaining a test fleet — see `test/bin/main.dart` for usage examples, or run the CLI help:

```sh
dart pub get
dart run bin/fresher.dart --help
```

For a live instance, the [`dart_flutter_fresher`](https://github.com/syrokomskyi/dart_flutter_fresher) repository is the author's own base project maintaining his published packages with this tool.
