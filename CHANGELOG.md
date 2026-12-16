# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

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
