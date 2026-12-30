/// Sorting helpers for sets of strings.
extension SetExtension on Set<String> {
  /// Returns a new list sorted lexicographically without changing this set.
  List<String> sorted() => toList()..sort();
}
