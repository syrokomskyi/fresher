import 'package:fresher/src/tool/fresh_all/terminal_table.dart';
import 'package:test/test.dart';

final ansiEscapeSequence = RegExp(r'\x1B\[[0-9;]*m');

void main() {
  group('renderTerminalTable', () {
    test('renders aligned rows without counting ANSI color sequences', () {
      final output = renderTerminalTable(
        header: const ['Status', 'File'],
        rows: const [
          ['\x1B[33m modified \x1B[39m', 'a.dart'],
          ['unchanged', 'longer/path.dart'],
        ],
        columnAlignment: const [
          TerminalTableAlign.right,
          TerminalTableAlign.left,
        ],
      );

      final lines = output.split('\n');
      expect(lines, hasLength(7));
      expect(lines.first, startsWith('┌'));
      expect(lines.last, startsWith('└'));

      final visibleWidths = lines
          .map((line) => line.replaceAll(ansiEscapeSequence, '').length)
          .toSet();
      expect(visibleWidths, hasLength(1));

      final header = lines[1].replaceAll(ansiEscapeSequence, '');
      final coloredRow = lines[3].replaceAll(ansiEscapeSequence, '');
      expect(header, contains('    Status'));
      expect(coloredRow, contains(' modified '));
      expect(coloredRow, contains(' a.dart'));
    });

    test('rejects rows with a different column count', () {
      expect(
        () => renderTerminalTable(
          header: const ['Status', 'File'],
          rows: const [
            ['modified'],
          ],
          columnAlignment: const [
            TerminalTableAlign.right,
            TerminalTableAlign.left,
          ],
        ),
        throwsArgumentError,
      );
    });
  });
}
