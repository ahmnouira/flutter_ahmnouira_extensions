import 'package:ahmnouira_extensions/ahmnouira_extensions.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('string extensions', () {
    test('capitalize handles empty and mixed-case strings', () {
      expect(''.capitalize(), '');
      expect('hELLO'.capitalize(), 'Hello');
    });

    test('search predicates trim and ignore case', () {
      expect('  Flutter '.startsWithAny(' flu '), isTrue);
      expect('Dart and Flutter'.containsAny(' FLUT '), isTrue);
      expect('Dart'.containsAny(''), isFalse);
    });

    test('isFile recognizes file URIs and local paths', () {
      expect('file:///tmp/example.txt'.isFile(), isTrue);
      expect('/data/user/0/app/file'.isFile(), isTrue);
      expect('https://example.com'.isFile(), isFalse);
    });
  });

  group('list extensions', () {
    test('unique trims, removes empty values and preserves order', () {
      expect([' a ', '', 'b', 'a'].unique(), ['a', 'b']);
    });

    test('duplicates are reported once', () {
      expect([1, 2, 1, 1, 2].hasDuplicates(), isTrue);
      expect([1, 2, 1, 1, 2].getDuplicates(), [1, 2]);
      expect([1, 2].hasDuplicates(), isFalse);
    });

    test('string list search is case-insensitive', () {
      const values = ['Ada Lovelace', 'Grace Hopper', 'Alan Turing'];
      expect(values.search('ada'), ['Ada Lovelace']);
      expect(values.searchSameAny('hopper'), ['Grace Hopper']);
      expect(values.search(''), values);
      expect(values.found('grace hopper'), isTrue);
      expect(values.notFound('unknown'), isTrue);
    });

    test('sorting returns a sorted copy', () {
      final values = ['z', 'a'];
      expect(values.sorted(), ['a', 'z']);
      expect(values, ['z', 'a']);
      expect({'z', 'a'}.sorted(), ['a', 'z']);
    });
  });

  group('map extensions', () {
    test('reads valid values and handles missing or invalid values', () {
      final data = <String, dynamic>{
        'name': 'Ada',
        'count': '42',
        'enabled': true,
        'items': ['a', 2, 'b'],
      };
      expect(data.getString('name'), 'Ada');
      expect(data.getString('missing'), '');
      expect(data.getInt('count'), 42);
      expect(data.getInt('invalid'), 0);
      expect(data.getTrue('enabled'), isTrue);
      expect(data.getFalse('missing'), isFalse);
      expect(data.getList<String>('items'), ['a', 'b']);
      expect(data.getList<String>('missing'), isEmpty);
    });

    test('maps list entries safely', () {
      final data = <String, dynamic>{
        'users': [
          {'name': 'Ada'},
          'invalid',
          {'name': 'Grace'},
        ],
      };
      expect(data.getListT<String>('users', (user) => user['name'] as String), [
        'Ada',
        'Grace',
      ]);
    });
  });
}
