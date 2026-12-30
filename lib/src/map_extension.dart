/// Typed convenience accessors for maps with string keys.
extension MapExtension on Map<String, dynamic> {
  /// Returns a string value, or [defaultValue] if missing or not a string.
  String getString(String key, {String defaultValue = ''}) {
    final value = this[key];
    return value is String ? value : defaultValue;
  }

  /// Returns a date value unchanged, converting an integer day serial (based
  /// on 1900-01-01) to a [DateTime]. Other values are returned unchanged.
  dynamic getDateV(String key) {
    final value = this[key];
    final serial = value is int ? value : int.tryParse(value?.toString() ?? '');
    if (serial != null) return DateTime(1900).add(Duration(days: serial - 2));
    return value;
  }

  /// Alias for [getString].
  String v(String key) => getString(key);

  /// Returns an integer value or [defaultValue] when it cannot be parsed.
  int getInt(String key, {int defaultValue = 0}) {
    final value = this[key];
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? defaultValue;
  }

  /// Returns the map's `index` as an integer, or `0` if absent/invalid.
  int getIndex() => getInt('index');

  String getId() => getString('id');
  String getAvatar() => getString('avatar');
  String getFirstName() => getString('firstName');
  String getLastName() => getString('lastName');
  String getEmail() => getString('email');
  String getPhone() => getString('phone');
  String getCode() => getString('code');
  String getApi() => getString('api');
  String getName() => getString('name');
  String getError() => getString('error');

  /// Returns a boolean value, defaulting to `false` for missing/invalid data.
  bool getFalse(String key) => this[key] is bool ? this[key] as bool : false;

  /// Returns a boolean value, defaulting to `true` for missing/invalid data.
  bool getTrue(String key) => this[key] is bool ? this[key] as bool : true;

  /// Returns the keys as a list.
  List<String> keysL() => keys.toList();

  /// Returns a list value, or an empty list if the value is not a list.
  List<T> getList<T>(String key) {
    final value = this[key];
    return value is List ? value.whereType<T>().toList() : <T>[];
  }

  /// Maps list entries that are string-keyed maps using [mapper].
  /// Non-map or non-string-keyed entries are ignored.
  List<T> getListT<T>(String key, T Function(Map<String, dynamic>) mapper) {
    final value = this[key];
    if (value is! List) return <T>[];
    return value
        .whereType<Map>()
        .where((item) => item.keys.every((key) => key is String))
        .map((item) => mapper(Map<String, dynamic>.from(item)))
        .toList();
  }
}
