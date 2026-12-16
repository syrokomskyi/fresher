part of '_.dart';

class FreshAllResultRunner extends ResultRunner {
  FreshAllResultRunner(this.options)
    : projects = [],
      filesWithStatus = {},
      packagesWithStatus = {},
      gitLogs = {};

  /// See [o].
  final FresherOptions options;

  /// Alias for [options].
  FresherOptions get o => options;

  Iterable<FreshProject> projects;
  Map<String, Iterable<FileWithStatus>> filesWithStatus;
  Map<String, Iterable<PackageWithStatus>> packagesWithStatus;
  Map<String, WFile> gitLogs;

  /// All rewieved projects.
  String statProjects() {
    var r = '';

    for (final project in projects) {
      if (o.filter.isNotEmpty && !o.filter.contains(project.id)) {
        // skip, because [filter]
        continue;
      }

      final key = project.key;

      // files
      final files = filesWithStatus[key];
      if (files != null && files.isNotEmpty) {
        r += '$newLine${key.blueBright}$newLine';
        final rows = <List<String>>[];
        // group and sort
        final sorted = List.of(files, growable: false)..sort();
        for (final l in sorted) {
          final s = l.file.key;
          rows.add([l.status.coloredName, s]);
        }
        final table = renderTerminalTable(
          header: const ['Status', 'File'].map((s) => s.whiteBright).toList(),
          rows: rows,
          columnAlignment: const [
            TerminalTableAlign.right,
            TerminalTableAlign.left,
          ],
        );
        r += '$table$newLine';
      }

      // upgraded packages
      if (o.noUpgradeDependencies) {
        r += '${newLine}Result with option `No upgrade dependencies`.$newLine';
      } else {
        final packages = packagesWithStatus[key];
        if (packages != null && packages.isNotEmpty) {
          final rows = <List<String>>[];
          // group and sort
          final sorted = List.of(packages, growable: false)..sort();
          for (final l in sorted) {
            final resolvable = l.status == UpdatedPackageStatus.modified
                ? l.package.resolvable
                : '';
            rows.add([
              l.status.coloredName,
              l.package.id,
              l.package.currentYaml,
              resolvable,
            ]);
          }
          final table = renderTerminalTable(
            header: const [
              'Status',
              'Package',
              'version',
              'upgraded',
            ].map((s) => s.whiteBright).toList(),
            rows: rows,
            columnAlignment: const [
              TerminalTableAlign.right,
              TerminalTableAlign.left,
              TerminalTableAlign.right,
              TerminalTableAlign.right,
            ],
          );
          r += '$table$newLine';
        }
      }

      // git log
      if (o.noGitLogs) {
        r += '${newLine}Result with option `No git logs`.$newLine';
      } else {
        final log = gitLogs[key];
        if (log != null) {
          r += '${newLine}git log$newLine';
          var count = 0;
          final lines = log.readAsTextLines()!;
          var firstCommit = true;
          for (final line in lines) {
            final s = line.split(' ').sublist(1).join(' ').trim();
            if (s.isEmpty) {
              // skip empty line
              continue;
            }

            r += '* $s$newLine';

            ++count;
            if (count >= fresherMaxGitLogLines) {
              firstCommit = false;
              break;
            }
          }

          if (!firstCommit) {
            r += '* ...$newLine';
          }
        }
      }
    }

    return r;
  }

  @override
  String toString() => statProjects();
}
