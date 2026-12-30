import 'string_extension.dart';

/// Search and filtering helpers for lists of strings.
extension StringListExtension on List<String> {
  /// Returns a sorted copy of this list.
  List<String> sorted() => toList()..sort();

  /// Returns values equal to [value], ignoring case.
  List<String> q(String value) =>
      where((item) => item.trim().toLowerCase() == value.trim().toLowerCase())
          .toList();

  /// Returns values not equal to [value], ignoring case.
  List<String> without(String value) =>
      where((item) => item.trim().toLowerCase() != value.trim().toLowerCase())
          .toList();

  /// Whether no value equals [value], ignoring case.
  bool notFound(String value) => q(value).isEmpty;

  /// Whether a value equals [value], ignoring case.
  bool found(String value) => q(value).isNotEmpty;

  /// Returns values starting with [query], ignoring case. An empty query
  /// returns a copy of the list.
  List<String> search(String query) => query.trim().isEmpty
      ? toList()
      : where((item) => item.startsWithAny(query)).toList();

  /// Returns values containing [query], ignoring case. An empty query returns
  /// a copy of the list.
  List<String> searchSameAny(String query) => query.trim().isEmpty
      ? toList()
      : where((item) => item.containsAny(query)).toList();

  /// Whether any value starts with [query], ignoring case.
  bool searchContains(String query) => search(query).isNotEmpty;

  /// Whether any value contains [query], ignoring case.
  bool searchSameAnyContains(String query) => searchSameAny(query).isNotEmpty;

  /// Returns the values satisfying [cond].
  List<String> filter({required bool Function(String value) cond}) =>
      where(cond).toList();
}
