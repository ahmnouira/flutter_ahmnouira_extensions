/// Convenience operations for lists of strings.
extension ListExtension on List<String> {
  /// Returns trimmed, non-empty values in their first-seen order.
  ///
  /// Comparison is performed after trimming, so values such as `' a '` and
  /// `'a'` produce a single result.
  List<String> unique() {
    final values = <String>{};
    for (final value in this) {
      final trimmed = value.trim();
      if (trimmed.isNotEmpty) values.add(trimmed);
    }
    return values.toList();
  }

  /// Whether this list contains equal values more than once.
  bool hasDuplicates() => length != toSet().length;

  /// Returns distinct values in their first-seen order.
  List<String> uL() => toSet().toList();

  /// Returns duplicate values once each, in the order their second occurrence
  /// is encountered.
  List<String> getDuplicates() {
    final seen = <String>{};
    final duplicates = <String>{};
    for (final value in this) {
      if (!seen.add(value)) duplicates.add(value);
    }
    return duplicates.toList();
  }
}
