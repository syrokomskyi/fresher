import 'dart:math' as math;

enum TerminalTableAlign { left, right }

final _ansiEscapeSequence = RegExp(r'\x1B\[[0-9;]*m');

String renderTerminalTable({
  required List<String> header,
  required List<List<String>> rows,
  required List<TerminalTableAlign> columnAlignment,
}) {
  final columnCount = header.length;
  if (columnCount == 0) {
    return '';
  }
  if (columnAlignment.length != columnCount) {
    throw ArgumentError.value(
      columnAlignment.length,
      'columnAlignment.length',
      'must match header length',
    );
  }
  for (final row in rows) {
    if (row.length != columnCount) {
      throw ArgumentError.value(
        row.length,
        'rows[].length',
        'must match header length',
      );
    }
  }

  final widths = List<int>.generate(columnCount, (index) {
    var width = _visibleWidth(header[index]);
    for (final row in rows) {
      width = math.max(width, _visibleWidth(row[index]));
    }
    return width;
  });

  String border(String left, String middle, String right) {
    final segments = widths.map((width) => '─' * (width + 2)).join(middle);
    return '$left$segments$right';
  }

  String line(List<String> values) {
    final cells = <String>[
      for (var index = 0; index < columnCount; index++)
        _padded(values[index], widths[index], columnAlignment[index]),
    ];
    return '│ ${cells.join(' │ ')} │';
  }

  final lines = <String>[
    border('┌', '┬', '┐'),
    line(header),
    border('├', '┼', '┤'),
  ];
  for (var index = 0; index < rows.length; index++) {
    lines.add(line(rows[index]));
    if (index + 1 < rows.length) {
      lines.add(border('├', '┼', '┤'));
    }
  }
  lines.add(border('└', '┴', '┘'));
  return lines.join('\n');
}

int _visibleWidth(String value) =>
    value.replaceAll(_ansiEscapeSequence, '').length;

String _padded(String value, int width, TerminalTableAlign align) {
  final count = width - _visibleWidth(value);
  if (count <= 0) {
    return value;
  }
  final padding = ' ' * count;
  return align == TerminalTableAlign.right
      ? '$padding$value'
      : '$value$padding';
}
