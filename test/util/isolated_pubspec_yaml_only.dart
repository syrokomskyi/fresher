import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';

Directory createIsolatedPubspecYamlOnly() {
  final sourceDir = Directory.systemTemp.createTempSync(
    'fresher_pubspec_yaml_only_',
  );
  final projectDir = Directory(p.join(sourceDir.path, 'pubspec_yaml_only'))
    ..createSync(recursive: true);
  File(p.join('test', 'data', 'pubspec_yaml_only', 'pubspec.original.yaml'))
      .copySync(p.join(projectDir.path, 'pubspec.yaml'));

  addTearDown(() {
    if (sourceDir.existsSync()) {
      sourceDir.deleteSync(recursive: true);
    }
  });

  return sourceDir;
}
