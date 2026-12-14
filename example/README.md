# Example

This example demonstrates `wfile` in a single-file Dart program: reading a text file, detecting a file type, and resolving a MIME type through one rooted accessor.

## Prerequisites

- A Dart SDK matching the package constraint in `pubspec.yaml`.
- Package dependencies installed in the repository root.

## Run

From the package repository root:

```sh
dart pub get
dart run example/main.dart
```

The example reads its fixtures from `example/data/`. The example source is `example/main.dart`; it resolves the package through the repository root rather than its own `pubspec.yaml`.
