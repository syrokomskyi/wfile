[warpgogol®](https://warpgogol.com) · open engineering

Read and write JSON, image, text, binary, and XML files with one-line calls in Dart: typed content accessors, MIME type detection, and platform-independent path handling.
Depends on `dart:io`; it runs on the VM — command-line and server — not in the browser.

[![Pub version](https://img.shields.io/pub/v/wfile.svg)](https://pub.dev/packages/wfile)
[![CI](https://github.com/syrokomskyi/wfile/actions/workflows/dart-ci.yml/badge.svg)](https://github.com/syrokomskyi/wfile/actions/workflows/dart-ci.yml)
[![Pub points](https://img.shields.io/pub/points/wfile)](https://pub.dev/packages/wfile/score)

[pub.dev](https://pub.dev/packages/wfile) | [API reference](https://pub.dev/documentation/wfile/latest/) | [Repository](https://github.com/syrokomskyi/wfile) | [License](https://github.com/syrokomskyi/wfile/blob/master/LICENSE)

## Quick start

### AI-agent-assisted use

Copy one of these prompts into your coding agent. Each prompt is a single line in the source; the page wraps it visually, and copying still yields the complete prompt.

**Integrate the package into your project:**

> Add the Dart package `wfile` to this project. Use `package:wfile/wfile.dart` and the package's typed file accessors instead of handwritten file-reading boilerplate. Create a minimal working example and make any required `pubspec.yaml` changes.

**Read configuration and data files in a CLI tool:**

> Read a JSON configuration file, a text template, and an image with `wfile` in a Dart command-line application. Load each file through the typed accessors of one `WFile` rooted at a data directory, print a summary of what was loaded, and make any required project changes.

### Deterministic setup

Install the package:

```sh
dart pub add wfile
```

Import it:

```dart
import 'package:wfile/wfile.dart';
```

Read typed content through one rooted file accessor:

```dart
final f = WFile('path/prefix');

final config = f.readAsJsonMap('map.json');
final image = f.readAsImage('photos/1.webp');
final type = f.mime('photos/1.webp');
```

Paths are segment-aware and platform-independent: `f.readAsImage(['photos', 1, 'happy.png'])` joins the segments with the correct system separator.

## Capability map

One `WFile` instance anchors a root path; every accessor takes a relative path below it. Constructors accept a string, a `File`, a `Directory`, or a list of path segments.

| Member | Kind | Description |
| --- | --- | --- |
| `readAsText` / `readAsTextLines` | methods | Text content, whole or line-by-line, with configurable encoding. |
| `readAsBytes` | method | Raw file bytes. |
| `readAsJsonMap` / `readAsJsonMapT` / `readAsJsonMapString` | methods | JSON object decoded into a map, typed or string-valued. |
| `readAsJsonList` / `readAsJsonListT` / `readAsJsonListString` / `readAsJsonListListT` | methods | JSON array decoded into typed lists. |
| `readAsImage` | method | Decoded image; optional `numChannels`/`alpha` guarantee an alpha channel. |
| `readAsXml` | method | Parsed XML document. |
| `writeAsText` / `writeAsBytes` / `writeAsImage` / `writeAsXml` | methods | Write content back; image encoding follows the file extension. |
| `copy` | method | Copies a file, creating the destination path when needed. |
| `mime` | method | MIME type by extension lookup, falling back to a printable-characters heuristic. |
| `application` / `audio` / `binary` / `font` / `image` / `text` / `video` | methods | Type predicates derived from `mime`. |
| `existsAny` / `existsFile` / `existsDir` | methods | Existence probes. |
| `Broker` abstraction | classes | Key-value storage over the filesystem for text, image, and XML content. |

Read accessors return `null` for missing files unless `exceptionWhenFileNotExists` is set. JSON writing is not part of the current API surface: encode with `jsonEncode` and write through `writeAsText`.

## Usage

The examples assume the import:

```dart
import 'package:wfile/wfile.dart';
```

### Read files

```dart
final f = WFile('example/data');

f.readAsText('notes.txt');
f.readAsJsonMap('config.json');
f.readAsImage('photos/happy.png');
f.readAsXml('layout.xml');
```

### Write files

```dart
f.writeAsText('hello', 'out/notes.txt');
f.writeAsBytes(bytes, 'out/raw.bin');
f.writeAsImage(image, 'out/copy.webp');
```

`writeAsImage` picks the encoder from the file extension, so `copy.webp` writes WebP and `copy.png` writes PNG.

### Copy files

```dart
f.copy('path/source.webp', 'path/destination.webp');
```

### Identify file types

```dart
final f = WFile('image.webp');

f.image();   // true
f.text();    // false
f.mime();    // image/webp
```

`mime` resolves the type from the file extension when the extension is known; otherwise it scans the content and reports `text` for printable files or an empty string for binary ones.

Use the capability map for the complete API surface. Generated API documentation gives member-level signatures.

## Platform notes and limitations

The package depends on `dart:io` and runs on the Dart VM — command-line and server. It does not compile for the browser.

All operations are synchronous. Image decoding is delegated to the `image` package, so the supported formats are the ones that package decodes.

MIME detection is extension-first: an unknown or misleading extension falls through to a simple printable-character heuristic, which can misclassify formats it does not know. An empty string from `mime` means "binary, type undetermined", not an error.

## Verification

CI runs on Dart stable on Ubuntu. The workflow checks formatting, runs static analysis, and executes unit tests.

See [Dart CI](https://github.com/syrokomskyi/wfile/actions/workflows/dart-ci.yml) and the [test suite](https://github.com/syrokomskyi/wfile/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/wfile/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/wfile/issues) for bug reports and feature proposals.

## Acknowledgements

No additional acknowledgements are recorded for this package.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/wfile/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

[![fresher](https://img.shields.io/badge/maintained%20using-fresher-darkgreen.svg?style=for-the-badge)](https://github.com/syrokomskyi/fresher "Keeps Projects Up to Date")

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) · open engineering
