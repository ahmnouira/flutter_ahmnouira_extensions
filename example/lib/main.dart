import 'package:ahmnouira_extensions/ahmnouira_extensions.dart';
import 'package:flutter/material.dart';

void main() => runApp(const ExtensionsExampleApp());

class ExtensionsExampleApp extends StatelessWidget {
  const ExtensionsExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    const names = ['Ada Lovelace', 'Grace Hopper', 'Alan Turing', 'Ada Byron'];
    final matchingNames = names.search('ada');
    final user = <String, dynamic>{'name': 'Ada Lovelace', 'active': true};

    return MaterialApp(
      title: 'Extensions example',
      home: Scaffold(
        appBar: AppBar(title: const Text('ahmnouira_extensions')),
        body: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text('Capitalize: ${'hello flutter'.capitalize()}'),
            Text('Unique: ${['red', 'blue', 'red'].uL()}'),
            Text('Search names: $matchingNames'),
            Text('Name from map: ${user.getString('name')}'),
            Text('Active: ${user.getTrue('active')}'),
          ],
        ),
      ),
    );
  }
}
