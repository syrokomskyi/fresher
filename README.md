[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/fresher/master/images/warpgogol-mark.png) open engineering

Keep many Dart and Flutter projects up to date from one external base: project files, READMEs, and dependency versions are regenerated from a three-tier template hierarchy, so fleet maintenance rules live outside the maintained repositories.
All maintained projects must live in the same folder as the base project; fresher resolves them as siblings by name.

API fingerprint:

```dart
final options = ToolOptions()
  ..sourceFolder = 'maintenance_base'
  ..projectIds = ['id_gen']
  ..noChanges = true;

await Tool(options).freshAll();
```

[![Pub version](https://img.shields.io/pub/v/fresher.svg)](https://pub.dev/packages/fresher)
[![CI](https://github.com/syrokomskyi/fresher/actions/workflows/dart-ci.yml/badge.svg)](https://github.com/syrokomskyi/fresher/actions/workflows/dart-ci.yml)
[![Pub points](https://img.shields.io/pub/points/fresher)](https://pub.dev/packages/fresher/score)

[pub.dev](https://pub.dev/packages/fresher) | [API reference](https://pub.dev/documentation/fresher/latest/) | [Repository](https://github.com/syrokomskyi/fresher) | [License](https://github.com/syrokomskyi/fresher/blob/master/LICENSE)

## Quick start

### For coding agents

Copy a task into your coding agent.

**Integrate the package:**

```text
Add the Dart package `fresher` to this project.

Inspect the installed package version and public API. Use `package:fresher/tool_fresher.dart` and the package's `Tool` class instead of handwritten file-projection scripts while preserving existing behavior. Handle relevant failures and resource ownership. Add a minimal working example and relevant tests.

Run static analysis and tests. Report the package version, changed files, and verification results.
```

**Set up a maintenance base for a fleet of packages:**

```text
Set up a fresher base project that maintains several Dart packages with `fresher` in a Dart command-line program.

Define root-tier variables in `+.yaml`, project README templates through `+` folders, and run a `--no-changes` dry run first. Use a scratch fleet rather than production repositories and report which files would change per project.

Inspect the installed package version and public API before changing code. Preserve existing behavior, handle relevant failures and resource ownership, and make any required project changes. Keep the implementation self-contained, add or update a minimal working example and relevant tests, then run static analysis and tests. Report the package version, changed files, and verification results.
```

### Deterministic setup

Install the package:

```sh
dart pub add fresher
```

Import it:

```dart
import 'package:fresher/tool_fresher.dart';
```

From the base project folder — the directory holding the `+` tier folders:

```sh
dart path/to/fresher/bin/fresher.dart --projects id_gen,title_widget --no-upgrade .
```

Omit `--projects` to maintain every project the base knows; add `--no-changes` for a dry run that only reports.

## Capability map

Fresher is a command-line tool with a small library core. The CLI is the primary surface.

| Element | Kind | Description |
| --- | --- | --- |
| `--projects` | option | Comma-separated project IDs to maintain; empty means all known projects. |
| `--no-changes` | flag | Dry run: report what would change without writing destination files. |
| `--no-upgrade` | flag | Skip the dependency-upgrade step. |
| `--no-git-logs` | flag | Skip fetching git logs of maintained projects. |
| `--leave-spaces` | flag | Preserve trailing spaces instead of trimming them. |
| `+` folder | concept | Files and folders copied into every maintained project. |
| `+NAME` folder | concept | Partials substituting into the placeholders of file `NAME`. |
| `+.yaml` file | concept | Variables and file-conflict resolutions per tier. |
| `doNotOverwrite` | resolution | A present file is kept; a missing one is added. |
| `overwrite` | resolution | A file is always replaced — the default. |
| `Tool` | class | Library entry point for embedding fresher in other programs. |

## Usage

### The three tiers

A fresher base is a plain project folder sitting next to the projects it maintains:

![Root folders of a base next to any Dart project](https://raw.githubusercontent.com/syrokomskyi/fresher/master/images/screenshots/root_dart_any_base.png)

Inside the base, three tiers inherit into each other — root applies to everything, the SDK tier refines per language, and the project tier refines per package:

![Root folders for the base](https://raw.githubusercontent.com/syrokomskyi/fresher/master/images/screenshots/root_base.png)

| Tier folders | Contents |
| --- | --- |
| `+` — files copied to every project | ![Files copied from the root base](https://raw.githubusercontent.com/syrokomskyi/fresher/master/images/screenshots/files_for_add_from_root_base.png) |
| `dart` — Dart projects | ![Files copied from the Dart SDK base](https://raw.githubusercontent.com/syrokomskyi/fresher/master/images/screenshots/files_for_add_from_dart_sdk_base.png) |
| `flutter` — Flutter projects | ![Files copied from the Flutter SDK base](https://raw.githubusercontent.com/syrokomskyi/fresher/master/images/screenshots/files_for_add_from_flutter_sdk_base.png) |

A maintained project can carry its own tier inside the base — here `id_gen` adds project-specific partials:

![Files copied from the id_gen project tier](https://raw.githubusercontent.com/syrokomskyi/fresher/master/images/screenshots/files_for_add_from_id_gen_dart_sdk_base.png)

Variables and files with the same name resolve downward: the deeper tier wins.

### Variables and templating

Each tier declares variables in `+.yaml` — project identity at the project tier:

```yaml
variables:
  project_id: id_gen
  project_title: IdGen
```

SDK-wide facts at the SDK tier:

```yaml
variables:
  workflow_file_name: dart-ci.yml
```

And shared ownership plus conflict policy at the root tier:

```yaml
file_conflict_resolutions:
  - name: CHANGELOG.md
    resolution: doNotOverwrite

variables:
  owner_id: syrokomskyi
  publisher_id: syrokomskyi.com
```

Values template with [mustache syntax](https://mustache.github.io): `syrokomskyi` inside any file or variable is substituted at projection time, variables can reference other variables, and nesting resolves to any depth.

A folder named after a file — `+README.md` next to the `README.md` template — provides partials: each file inside it is a variable whose name is the file name and whose value is the file content.

![README template with placeholder files in the root base](https://raw.githubusercontent.com/syrokomskyi/fresher/master/images/screenshots/readme_md_from_root_base.png)

### File-conflict resolution

Fresher is invisible to the projects it maintains: nothing inside them references the tool, and dropping it costs nothing. The conflict policy protects hand-edited files — with `doNotOverwrite`, an existing `CHANGELOG.md` survives every run while a missing one is created. The default resolution is `overwrite`.

### Running

```sh
# maintain everything the base knows
dart path/to/fresher/bin/fresher.dart .

# maintain selected projects only
dart path/to/fresher/bin/fresher.dart --projects id_gen,title_widget .

# dry run: report without writing
dart path/to/fresher/bin/fresher.dart --no-changes --no-upgrade .
```

The log output reports every file per project as modified, unchanged, or skipped:

![Log output — per-file status report](https://raw.githubusercontent.com/syrokomskyi/fresher/master/images/screenshots/log_1.png)

![Log output — summary tables per project](https://raw.githubusercontent.com/syrokomskyi/fresher/master/images/screenshots/log_2.png)

### How fresher compares

The maintenance-tool landscape for Dart overlaps only partially — fresher concentrates on keeping files, READMEs, and dependencies current across many independent repositories:

| Capability | Cider | Fresher | Melos | PublishTools | Sidekick |
| --- | :-: | :-: | :-: | :-: | :-: |
| Keep README up to date | — | yes | — | yes | — |
| Keep other files up to date | — | yes | — | — | — |
| Upgrade dependencies | — | yes | yes | — | — |
| Keep CHANGELOG up to date | yes | — | yes | yes | yes |
| Multirepos | yes | yes | — | yes | yes |
| Monorepos | yes | yes | yes | yes | yes |
| Analyze and format code | — | — | yes | yes | yes |
| Publish to pub.dev | — | — | yes | yes | — |
| Set versions | yes | — | yes | — | yes |

The tools compose rather than compete: a fleet can run Melos for analysis and publishing while fresher keeps documentation and shared files in projection.

Use the capability map for the complete CLI surface.

## Contracts and limitations

The positional argument is the base-project path, and maintained projects resolve as its siblings — a fleet that lives in one parent folder. There is no per-project configuration inside the maintained projects themselves; the base knows them by folder name.

A run that upgrades dependencies shells out to `pub` and mutates `pubspec.lock`; `--no-changes` still deletes lock files as part of its dependency analysis. Treat lock files as regenerated artifacts on maintenance runs.

Fresher projects any file structure, not only Dart ones — the tier mechanics apply to any text-file fleet, though the dependency-upgrade step is Dart-specific.

## Verification

CI runs on Dart stable on Ubuntu. The workflow checks formatting, runs static analysis, and executes unit tests.

The workflow does not measure coverage, test the lower Dart SDK bound, or run matrix builds across operating systems.

See [Dart CI](https://github.com/syrokomskyi/fresher/actions/workflows/dart-ci.yml) and the [test suite](https://github.com/syrokomskyi/fresher/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/fresher/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/fresher/issues) for bug reports and feature proposals.

## Acknowledgements

Early design feedback that shaped the tool came from the Reddit Dart community — thanks to [f3ath](https://reddit.com/user/f3ath), [passsy](https://reddit.com/user/passsy), [salakarr](https://reddit.com/user/Salakarr), and [unnghabunga](https://reddit.com/user/unnghabunga).

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/fresher/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

Maintained using [fresher](https://github.com/syrokomskyi/fresher).

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/fresher/master/images/warpgogol-mark.png) open engineering
