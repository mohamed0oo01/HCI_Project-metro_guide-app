
library;

class Station {
  final String name;

  final int line;
  final List<String> next;

  final List<String> interchangeWith;

  const Station({
    required this.name,
    required this.line,
    required this.next,
    this.interchangeWith = const [],
  });

  bool get isInterchange => interchangeWith.isNotEmpty;

  @override
  String toString() => 'Station($name, Line $line)';
}
