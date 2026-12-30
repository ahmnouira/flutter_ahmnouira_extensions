/// List conversion helpers for values that are lists at runtime.
extension ObjectExtension on Object {
  /// Converts this object to a typed list.
  ///
  /// Throws [TypeError] when this object is not a list or contains values that
  /// cannot be assigned to [T].
  List<T> list<T>() => List<T>.from(this as List);

  /// Converts this object to a list of strings.
  List<String> lStr() => list<String>();
}
