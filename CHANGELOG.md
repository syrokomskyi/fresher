# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

### Fixed

- Constrained the transitive `platform` dependency to `^3.2.0` so lower-resolution installs no longer compile against `platform` 3.0.0, which references the removed `Platform.packageRoot` API on current SDKs.

## 1.1.2

### Changed

- Narrowed runtime dependency constraints to explicit current-version caret ranges: `collection` `^1.19.1`, `meta` `^1.19.0`, `path` `^1.9.1`.

## 1.1.1

### Changed

- Shortened the pubspec description to the PubDev-compatible length without changing the documented product scope.
- Updated `chalkdart` to the 3.x line and replaced the external `cli_table` dependency with a small internal terminal-table renderer, because `cli_table` 1.0.2 still constrains `chalkdart` to 2.x.

### CI/Infra

- Regenerated the Dart CI workflow from the Fresher template; the format gate now scans tracked Dart files instead of generated or ignored build output.

## 1.1.0

### Changed

- Raised the minimum Dart SDK constraint to `>=3.14.0 <4.0.0` for the current runtime dependency line.
- Updated runtime dependency constraints to the maximum resolvable line: `collection` `>=1.19.1 <3.0.0`, `meta` `>=1.19.0 <3.0.0`, `path` `>=1.9.1 <3.0.0`, `process` `^5.0.6`.
- Updated fleet-internal dependency constraints to the new published line: `json_dart` `^1.1.0`, `wfile` `^1.1.0`.
- Updated development dependency constraints: `test` `^1.34.0`.
- Kept `chalkdart` on the highest resolvable 2.x line because `cli_table` 1.0.2 still requires `chalkdart` 2.x; the 3.x line is not resolvable without replacing that table dependency.

## 1.0.0

### Changed

- Advanced the package to the 1.x stabilization baseline as part of the fleet-wide major version reset.
- Narrowed the `json_dart` and `wfile` constraints to the 1.x stabilization line for publication, preventing mixed 0.x/1.x resolution across the fleet API surface.
- Mechanically advanced the pubspec test fixture to 5.0.0 as part of the same fleet-wide reset.

### Fixed

- Made the CLI integration tests run in a hermetic sandbox and skip unrelated git-log generation, so they no longer mutate sibling product checkouts or spend their timeout budget outside the behavior under test.
- Dependency upgrade analysis no longer deletes `pubspec.lock`, including during `--no-changes` dry runs.

## 0.1.5

### Docs

- Added the webduet.de link and refreshed the Fresher badge.

### CI/Infra

- Upgraded dependencies.

## 0.1.4

### Docs

- Improved README.

## 0.1.3

### Docs

- Clarified README usage and added screenshots.

## 0.1.2

### Fixed

- Reduced log output and fixed loss of output when multiple projects are present.

### Docs

- Expanded and reformatted README.

## 0.1.1

### Fixed

- Corrected syntax.

## 0.1.0

### Added

- Initial release.
