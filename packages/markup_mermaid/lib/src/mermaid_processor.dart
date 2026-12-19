import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:markup_common/markup_common.dart';
import 'package:path/path.dart' as p;

part 'mermaid_processor.g.dart';

typedef MermaidProcessRunner = Future<String> Function({
  required List<String> args,
  required String diagramContent,
  required MarkdownDocument doc,
  required MarkupFence fence,
  required Logger logger,
  required File outFile,
  required MarkupRegistry registry,
  required String? title,
});

class MermaidProcessor(
  super.section, {
  final MermaidProcessRunner runner = _defaultProcessRunner,
  required super.registry,
  required super.type,
}) extends MarkupProcessor {
  this : assert(section is MarkupFence), fence = section as MarkupFence {
    _params = _Params.fromJson(fence.params);
  }

  static Future<String> _defaultProcessRunner({
    required List<String> args,
    required String diagramContent,
    required MarkdownDocument doc,
    required MarkupFence fence,
    required Logger logger,
    required File outFile,
    required MarkupRegistry registry,
    required String? title,
  }) async {
    try {
      logger.info('Preparing to run: mmdc ${args.join(' ')}');

      final process = await Process.start(
        'mmdc',
        args,
        environment: {'PUPPETEER_ARGS': '--no-sandbox'},
      );

      logger.finest(diagramContent);
      logger.info('Waiting for process result.');
      final out = await utf8.decodeStream(process.stdout);
      final err = await utf8.decodeStream(process.stderr);

      final exitCode = await process.exitCode;
      if (exitCode != 0) {
        for (final (name, io) in [('stdio', out), ('stderr', err)]) {
          logger.finest('$name\n$io');
        }

        throw Exception('mmdc failed with exit code $exitCode');
      }

      if (logger.isLoggable(Level.FINEST)) {
        for (final (name, io) in [('stdio', out), ('stderr', err)]) {
          logger.finest('$name\n$io');
        }
      }

      logger.finest('mmdc completed with exit code of $exitCode');

      final cd = registry.fs.directory(doc.path);
      final path = p.relative(outFile.absolute.path, from: cd.absolute.path);
      final content = '![${title ?? path}]($path)';
      return content;
    } catch (e, stack) {
      logger.severe('Error running plugin', e, stack);
      await Future.delayed(const Duration(seconds: 1));
      exit(1);
    }
  }

  final MarkupFence fence;
  late final _Params _params;

  @override
  FutureOr<MarkupOutput> process(MarkdownDocument doc) async {
    final lines = section.content.trim().split('\n');

    // Remove the first and last line as those are the fence lines.
    final diagramContent = lines.sublist(1, lines.length - 1).join('\n');
    final hash = sha256.convert(utf8.encode(diagramContent)).toString();

    final outType =
        _params.outputFormat ??
        (_params.output == null ? null : p.extension(_params.output!)) ??
        'svg';
    final outFile = getEntity<File>(
      doc,
      (_params.output ?? p.join(doc.outPath, 'mermaid-$hash.$outType')),
    );

    if (!outFile.parent.existsSync()) {
      outFile.parent.createSync(recursive: true);
    }

    final pc = registry.fs.file('puppeteerConfig.json');
    if (!pc.existsSync()) {
      pc.createSync(recursive: true);
      pc.writeAsStringSync(
        '{ "args": ["--no-sandbox", "--disable-setuid-sandbox"] }',
        flush: true,
      );
    }

    final tempDir = registry.fs.systemTempDirectory.createTempSync(
      'markup_mermaid_',
    );
    try {
      final inFile = tempDir.childFile('diagram.mmd');
      inFile.writeAsStringSync(diagramContent, flush: true);

      final args = [
        if (_params.backgroundColor != null) ...[
          '--backgroundColor',
          _params.backgroundColor,
        ],
        '--input',
        inFile.absolute.path,
        if (_params.scale != null) ...['--scale', _params.scale],
        if (_params.size != null) ...['--size', _params.size],
        if (_params.theme != null) ...['--theme', _params.theme],
        '--outputFormat',
        outType,
        '--output',
        outFile.absolute.path,
        '--puppeteerConfigFile',
        pc.absolute.path,
      ].map((arg) => arg.toString()).toList();

      final content = await runner(
        args: args,
        diagramContent: diagramContent,
        doc: doc,
        fence: fence,
        logger: logger,
        outFile: outFile,
        registry: registry,
        title: _params.title,
      );

      logger.finer('Output:\n$content');
      return MarkupOutput.fromSection(content, section: section);
    } finally {
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    }
  }
}

@JsonSerializable()
class _Params(
  final String? backgroundColor,
  final String? output,
  final String? outputFormat,
  @JsonKey(fromJson: JsonClass.maybeParseInt) final int? scale,
  @JsonKey(fromJson: JsonClass.maybeParseInt) final int? size,
  final String? theme,
  final String? title,
) {
  factory fromJson(Map<String, dynamic> json) => _$ParamsFromJson(json);
}
