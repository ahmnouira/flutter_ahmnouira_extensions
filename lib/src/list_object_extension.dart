/// Typed conversion helpers for lists containing objects.
extension ListObjectExtension on List<Object> {
  /// Returns a typed copy of this list.
  List<T> list<T>() => List<T>.from(this);
}
