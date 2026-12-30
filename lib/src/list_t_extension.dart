/// Convenience operations for lists of any type.
extension ListTExtension<T> on List<T> {
  /// Whether this list contains equal values more than once.
  bool hasDuplicates() => length != toSet().length;

  /// Returns distinct values in their first-seen order.
  List<T> uL() => toSet().toList();

  /// Returns duplicate values once each, in the order their second occurrence
  /// is encountered.
  List<T> getDuplicates() {
    final seen = <T>{};
    final duplicates = <T>{};
    for (final value in this) {
      if (!seen.add(value)) duplicates.add(value);
    }
    return duplicates.toList();
  }
}
