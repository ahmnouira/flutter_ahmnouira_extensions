/// Convenience operations for strings.
extension StringExtension on String {
  /// Capitalizes the first character and lowercases the remainder.
  String capitalize() =>
      isEmpty ? '' : '${this[0].toUpperCase()}${substring(1).toLowerCase()}';

  /// Whether this string starts with [query], ignoring surrounding whitespace
  /// and letter case.
  bool startsWithAny(String query) =>
      query.trim().isNotEmpty &&
      trim().toLowerCase().startsWith(query.trim().toLowerCase());

  /// Whether this string contains [query], ignoring surrounding whitespace
  /// and letter case.
  bool containsAny(String query) =>
      query.trim().isNotEmpty &&
      trim().toLowerCase().contains(query.trim().toLowerCase());

  /// Whether this string looks like a local file URI/path.
  bool isFile() => startsWith('file://') || startsWith('/data/user');
}
