import 'package:fresher/fresher.dart';
import 'package:fresher/src/command/_.dart';
import 'package:test/test.dart';

import '../util/isolated_pubspec_yaml_only.dart';

Future<void> main() async {
  group('correct data', () {
    test('run', () async {
      final sourceDir = createIsolatedPubspecYamlOnly();
      final options = FresherOptions()..sourceDirectory = sourceDir;
      const project = FreshProject(sdk: '', id: 'pubspec_yaml_only');
      final command = UpgradeProject(
        options,
        pathPrefix: sourceDir.path,
        project: project,
      );

      final r = await command.run();
      expect(r.length, 4);
    });
  });
}
