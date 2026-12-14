//dart run structures_markdown_friendly.dart
import 'dart:io';

void buildTree(Directory dir, String indent, IOSink sink) {
  sink.writeln('$indent- ${dir.path.split(Platform.pathSeparator).last}');
  final newIndent = '$indent  ';
  final entries = dir.listSync()..sort((a, b) => a.path.compareTo(b.path));

  for (var entity in entries) {
    final name = entity.path.split(Platform.pathSeparator).last;
    if (name == '.DS_Store') continue;

    if (entity is Directory) {
      buildTree(entity, newIndent, sink);
    } else if (entity is File) {
      sink.writeln(
        '$newIndent- ${entity.path.split(Platform.pathSeparator).last}',
      );
    }
  }
}

void main() {
  final dir = Directory('demo');
  final output = File('structure.txt').openWrite();

  if (dir.existsSync()) {
    buildTree(dir, '', output);
    output.close();
    print('Saved to structure.txt');
  } else {
    print('File not found');
  }
}
