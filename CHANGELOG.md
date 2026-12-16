# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

### Changed

- Narrowed runtime dependency constraints to explicit current-version caret ranges: `path` `^1.9.1`.

## 1.1.0

### Changed

- Raised the minimum Dart SDK constraint to `>=3.14.0 <4.0.0` for the current runtime dependency line.
- Updated runtime dependency constraints to the maximum resolvable line: `path` `>=1.9.1 <3.0.0`.
- Updated fleet-internal dependency constraints to the new published line: `json_dart` `^1.1.0`.
- Updated development dependency constraints: `test` `^1.34.0`.

## 1.0.0

### Changed

- Advanced the package to the 1.x stabilization baseline as part of the fleet-wide major version reset.
- Narrowed the `json_dart` constraint to the 1.x stabilization line for publication, preventing mixed 0.x/1.x resolution across the fleet API surface.

## 0.5.6

### Fixed

- `writeAsXml` now writes to the requested destination path.
- Leading root separators are preserved when constructing `WFile` instances from root-led paths.
- Corrected the default pretty-print newline used by `XmlFilesystemBroker`.
- File copying no longer deletes an existing destination directory and its contents.
- Fallback MIME detection improved for tabbed and non-ASCII UTF-8 text; missing files now report an undetermined MIME instead of throwing a null-check error.

## 0.5.5

### CI/Infra

- Upgraded dependencies to the latest majors: `xml` 7.x, `mime` 2.x, `image` 4.13.x, and `json_dart` 0.1.5, unblocking that dependency line for downstream consumers.

## 0.5.4

### Docs

- Added the webduet.de link and refreshed the Fresher badge.

### CI/Infra

- Upgraded dependencies.

## 0.5.3

### Docs

- Updated shields, cover art, and the example README.

### CI/Infra

- Stabilized CI test execution, narrowed analysis exclusions, and upgraded dependencies.

## 0.5.2

### Docs

- Updated cover artwork.

## 0.5.1

### Docs

- Iterated on README presentation and platform metadata.

### CI/Infra

- Upgraded dependencies.

## 0.5.0

### Added

- Added construction of `WFile` from `File` or `Directory` and iterated their variants.
- Added `basename` and `basenameWithoutExtension` to `CanWorkWithFile` and `WFile`.
- Added an invitation for writers.

### Fixed

- Fixed file paths not being created.

### CI/Infra

- Upgraded dependencies.

## 0.4.4

### Docs

- Iterated on README badges, platform metadata, quality links, and curated content.

### CI/Infra

- Upgraded dependencies.

## 0.4.3

### Docs

- Added rationale and supported file-format documentation.

## 0.4.2

### Fixed

- Windows path delimiters are now detected correctly on Linux.

### Docs

- Added supported platforms, SDKs, badges, test links, and first-time-contribution guidance.

## 0.4.1

### CI/Infra

- Added CI, badges, and dependency upgrades.

## 0.4.0

### Added

- Introduced key-value brokers: `ImageFilesystemBroker`, `TextFilesystemBroker`, `XmlFilesystemBroker`, `FilesystemBroker<T>`, and `Broker<K, T>`.
- Introduced `readAsJsonListListT()` and `delete()`.
- Kept `createPathIfNotExists` in `WFile`.

### Docs

- Updated README and added example learning resources.

### CI/Infra

- Upgraded dependencies.

## 0.3.3

### Fixed

- Fixed wrong composite paths for `writeAs*()` and `readAsImage()`.

### CI/Infra

- Upgraded dependencies.

## 0.3.2

### Docs

- Added README examples.

## 0.3.1

### Fixed

- Fixed incorrect result paths when a prefix is present.

### CI/Infra

- Widened the supported `path` package range to avoid downstream conflicts.

## 0.3.0

### Added

- `WFile` path input now accepts strings and lists.
- Added configurable behavior for missing reads: return null or throw.
- Introduced `WFile.readOrDefaults<T>()`.
- Introduced path extensions and predefined path separators.

### Changed

- Shortened file/directory existence names.
- `WFile.readAsImage()` returns null instead of an empty image when a file is missing.

### CI/Infra

- Reinforced tests.

## 0.2.0

### Added

- Introduced reading and writing files as XML.

## 0.1.0

### Added

- Initial release.
