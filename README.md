# ahmnouira_extensions

A lightweight collection of Dart extensions for everyday string, list, set, and map operations in Flutter and Dart projects.

[![pub package](https://img.shields.io/pub/v/ahmnouira_extensions.svg)](https://pub.dev/packages/ahmnouira_extensions)

## Features

- Case-insensitive string and list search helpers.
- String capitalization and local-file path detection.
- List de-duplication, duplicate detection, and filtering.
- Safe typed reads from `Map<String, dynamic>` values.
- Sorted copies of string sets and lists.
- No third-party runtime dependencies.

## Requirements

- Dart SDK `^3.13.7`
- Flutter `>=1.17.0` (only needed when using Flutter; the extensions themselves use Dart core libraries)

## Installation

Add the package to your `pubspec.yaml`:

```yaml
dependencies:
  ahmnouira_extensions: ^0.0.1
```

Then run `flutter pub get` (or `dart pub get` for a Dart project).

## Usage

Import the package's public library:

```dart
import 'package:ahmnouira_extensions/ahmnouira_extensions.dart';

void main() {
  final words = [' Flutter ', 'Dart', 'Flutter', ''];
  print(words.unique()); // [Flutter, Dart]

  final names = ['Ada Lovelace', 'Grace Hopper', 'Alan Turing'];
  print(names.search('ada')); // [Ada Lovelace]
  print('hello WORLD'.capitalize()); // Hello world

  final response = <String, dynamic>{'count': '42', 'enabled': true};
  print(response.getInt('count')); // 42
  print(response.getTrue('enabled')); // true
  print(response.getString('missing')); // ''
}
```

### Available extensions

| Target                 | Examples                                                                                               |
| ---------------------- | ------------------------------------------------------------------------------------------------------ |
| `String`               | `capitalize()`, `startsWithAny(query)`, `containsAny(query)`, `isFile()`                               |
| `List<String>`         | `unique()`, `q(value)`, `without(value)`, `search(query)`, `searchSameAny(query)`, `filter(cond: ...)` |
| `List<T>`              | `hasDuplicates()`, `uL()`, `getDuplicates()`                                                           |
| `Set<String>`          | `sorted()`                                                                                             |
| `Map<String, dynamic>` | `getString(key)`, `getInt(key)`, `getList<T>(key)`, `getListT<T>(key, mapper)`                         |

The list extension helpers preserve the input collection; methods that return lists create a result rather than mutating the original. `unique()` trims entries and drops empty strings. `uL()` keeps values as-is and removes duplicates while preserving first-seen order.

A complete Flutter application is available in [`example/`](example/).

## Development

```sh
flutter test
flutter analyze
flutter pub publish --dry-run
```

## Contributing and issues

Bug reports and pull requests are welcome at [GitHub](https://github.com/ahmnouira/flutter_ahmnouira_extensions). Please include a focused reproduction or test when reporting a bug.

## License

This project is licensed under the MIT License. See [`LICENSE`](LICENSE).
