import 'dart:async';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import '../util/cli.dart';

({String runner, String script, String source}) prepareCliSandbox() {
  final root = Directory.systemTemp.createTempSync('fresher_cli_sandbox');
  addTearDown(() async {
    for (var attempt = 0; attempt < 10 && root.existsSync(); attempt++) {
      try {
        root.deleteSync(recursive: true);
      } on FileSystemException {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
    }
  });

  final runner = Directory(p.join(root.path, 'runner'))
    ..createSync(recursive: true);
  final project = Directory(p.join(root.path, 'id_gen'))
    ..createSync(recursive: true);
  File(p.join(project.path, 'pubspec.yaml')).writeAsStringSync(
    File(p.join('test', 'data', 'pubspec_yaml_only', 'pubspec.original.yaml'))
        .readAsStringSync(),
  );
  File(p.join('test', 'data', 'pubspec_yaml_only', 'pubspec.lock'))
      .copySync(p.join(project.path, 'pubspec.lock'));

  return (
    runner: p.absolute(runner.path),
    script: p.absolute('bin/fresher.dart'),
    source: p.absolute('test/data/all_projects'),
  );
}

Future<void> main() async {
  const cli = Cli();

  group('call dart.exe, fast check', () {
    test('pub get', () async {
      final process = await cli.run(['--version']);
      await expectLater(process.stdout, emits(startsWith('Dart SDK version:')));
    });
  }, tags: ['windows']);

  group(
    'fresher.dart --projects=id_gen --no-changes --no-upgrade --no-git-logs',
    () {
      test('check maintained projects', () async {
        final sandbox = prepareCliSandbox();
        final process = await cli.run([
          sandbox.script,
          '--projects=id_gen',
          '--no-changes',
          '--no-upgrade',
          '--no-git-logs',
          sandbox.source,
        ], workingDirectory: sandbox.runner);
        await expectLater(
          process.stdout,
          emitsThrough(startsWith('Maintained ')),
        );
        await expectLater(process.stdout, emitsThrough('Result prepared.'));
      });
    },
    tags: ['windows'],
  );

  group('fresher.dart --projects=id_gen --no-changes --no-git-logs', () {
    test('check upgraded dependencies', () async {
      final sandbox = prepareCliSandbox();
      final process = await cli.run([
        sandbox.script,
        '--projects=id_gen',
        '--no-changes',
        '--no-git-logs',
        sandbox.source,
      ], workingDirectory: sandbox.runner);
      await expectLater(
        process.stdout,
        emitsThrough(startsWith('Upgraded dependencies for project')),
      );
      await expectLater(process.stdout, emitsThrough('Result prepared.'));
    });

    // Defect F-0023: dry-run upgrade analysis must not delete project lockfiles.
    test('keeps pubspec.lock during no-changes upgrade analysis', () async {
      final sandbox = prepareCliSandbox();
      final lockFile = File(
        p.join(p.dirname(sandbox.runner), 'id_gen', 'pubspec.lock'),
      );
      final lockBytesBefore = lockFile.readAsBytesSync();

      final process = await cli.run([
        sandbox.script,
        '--projects=id_gen',
        '--no-changes',
        '--no-git-logs',
        sandbox.source,
      ], workingDirectory: sandbox.runner);
      await expectLater(process.stdout, emitsThrough('Result prepared.'));

      expect(lockFile.existsSync(), isTrue);
      expect(lockFile.readAsBytesSync(), lockBytesBefore);
    });
  }, tags: ['windows']);
}
