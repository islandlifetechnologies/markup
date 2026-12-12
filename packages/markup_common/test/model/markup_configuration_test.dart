import 'package:markup_common/markup_common.dart';
import 'package:test/test.dart';

void main() {
  test('single string include', () {
    final yml = '''
include: README.md
log: ALL
''';
    final config = MarkupConfiguration.fromJson(yaon.parse(yml));
    expect(config.include, ['README.md']);
  });

  test('inline list include', () {
    final yml = '''
include: [README.md, example/**/*.md]
log: ALL
''';
    final config = MarkupConfiguration.fromJson(yaon.parse(yml));
    expect(config.include, ['README.md', 'example/**/*.md']);
  });

  test('multiline list include', () {
    final yml = '''
include: 
  - README.md
  - example/**/*.md
log: ALL
''';
    final config = MarkupConfiguration.fromJson(yaon.parse(yml));
    expect(config.include, ['README.md', 'example/**/*.md']);
  });
}
