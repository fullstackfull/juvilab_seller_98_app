import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:syriacosmeticsmanger/utill/app_constants.dart';

/// The shop speaks French, Italian, English and Arabic, and each of them says everything the others say.
void main() {
  Map<String, String> wordsOf(String language) =>
      (json.decode(File('assets/language/$language.json').readAsStringSync())
              as Map<String, dynamic>)
          .cast<String, String>();

  List<String> holesOf(String words) => RegExp(r'\{[^}]*\}|%s|%d')
      .allMatches(words)
      .map((Match hole) => hole.group(0)!)
      .toList()
    ..sort();

  final Map<String, String> english = wordsOf('en');

  test('the languages stand in the order of the shop', () {
    expect(<String?>[
      for (final language in AppConstants.languages) language.languageCode
    ], <String>[
      'fr',
      'it',
      'en',
      'ar'
    ]);
    for (final language in AppConstants.languages) {
      expect(File(language.imageUrl!).existsSync(), isTrue,
          reason: language.languageName);
    }
  });

  test('Arabic has a word for every text of the app', () {
    expect(
        english.keys.toSet().difference(wordsOf('ar').keys.toSet()), isEmpty);
  });

  for (final String language in <String>['fr', 'it']) {
    group(language, () {
      final Map<String, String> words = wordsOf(language);

      test('has every text and none of its own', () {
        expect(words.keys.toSet().difference(english.keys.toSet()), isEmpty);
        expect(english.keys.toSet().difference(words.keys.toSet()), isEmpty);
      });

      test('leaves no text empty and none in Arabic', () {
        expect(<String>[
          for (final MapEntry<String, String> text in words.entries)
            if ((text.value.trim().isEmpty &&
                    english[text.key]!.trim().isNotEmpty) ||
                text.value.contains(RegExp(r'[\u0600-\u06FF]')))
              text.key
        ], isEmpty);
      });

      test('keeps what is filled in and where a line ends', () {
        expect(<String>[
          for (final MapEntry<String, String> text in words.entries)
            if (holesOf(text.value).join() !=
                    holesOf(english[text.key]!).join() ||
                '\n'.allMatches(text.value).length !=
                    '\n'.allMatches(english[text.key]!).length)
              text.key
        ], isEmpty);
      });

      test('leaves no sentence in English', () {
        expect(<String>[
          for (final MapEntry<String, String> text in words.entries)
            if (text.value == english[text.key] &&
                RegExp('[A-Za-z]{2,}')
                        .allMatches(
                            text.value.replaceAll(RegExp(r'\{[^}]*\}'), ''))
                        .length >
                    3)
              '${text.key}: ${text.value}'
        ], isEmpty);
      });
    });
  }
}
