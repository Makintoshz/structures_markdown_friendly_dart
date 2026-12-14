//dart run structures_markdown_friendly.dart
import 'dart:io';

String nameOf(FileSystemEntity entity) =>
    entity.path.split(Platform.pathSeparator).last;

List<FileSystemEntity> childrenOf(Directory dir) =>
    dir.listSync().where((e) => nameOf(e) != '.DS_Store').toList()
      ..sort((a, b) => a.path.compareTo(b.path));

void buildTree(Directory dir, String prefix, IOSink sink) {
  final entries = childrenOf(dir);

  for (var i = 0; i < entries.length; i++) {
    final entity = entries[i];
    final isLast = i == entries.length - 1;
    final icon = entity is Directory ? '📂' : '📄';
    sink.writeln('$prefix${isLast ? '┗' : '┣'} $icon ${nameOf(entity)}');

    if (entity is Directory) {
      buildTree(entity, '$prefix${isLast ? '  ' : '┃ '}', sink);
      if (!isLast && childrenOf(entity).isNotEmpty) sink.writeln('$prefix┃');
    }
  }
}

void main() {
  final dir = Directory('demo');
  final output = File('structure.txt').openWrite();

  if (dir.existsSync()) {
    output.writeln('📂 ${nameOf(dir)}');
    output.writeln('┃');
    buildTree(dir, '', output);
    output.close();
    print('Saved to structure.txt');
  } else {
    print('File not found');
  }
}
