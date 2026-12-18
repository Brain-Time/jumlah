import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart' show FlutterError;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jumlah/core/content_i18n.dart';
import 'package:jumlah/core/database/database_helper.dart';
import 'package:jumlah/models/root.dart';
import 'package:jumlah/models/sentence.dart';
import 'package:jumlah/models/word.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'sqlite_ffi_test_setup.dart';

/// Minimaler Asset-Bundle aus einer Map (Pfad → Text); fehlende Pfade werfen.
class _MapBundle extends CachingAssetBundle {
  _MapBundle(this.files);
  final Map<String, String> files;

  @override
  Future<ByteData> load(String key) async {
    final text = files[key];
    if (text == null) {
      throw FlutterError('Asset nicht gefunden: $key');
    }
    final bytes = Uint8List.fromList(utf8.encode(text));
    return ByteData.sublistView(bytes);
  }
}

const _word = Word(
  id: 1,
  arabic: 'كَتَبَ',
  german: 'schreiben',
  root: 'ك-ت-ب',
  group: 'A1',
  frequencyRank: 1,
  transliteration: 'kataba',
  masdar: 'كِتَابَة',
  masdarTransliteration: 'kitāba',
  masdarGerman: 'das Schreiben',
);

const _noun = Word(
  id: 2,
  arabic: 'كِتَابٌ',
  german: 'Buch',
  root: 'ك-ت-ب',
  group: 'A1',
  frequencyRank: 2,
  transliteration: 'kitāb',
);

const _sentence = Sentence(
  wordId: 1,
  arabic: 'كَتَبَ الطَّالِبُ الدَّرْسَ.',
  german: 'Der Student schrieb die Lektion.',
  transliteration: 'Kataba aṭ-ṭālibu ad-darsa.',
  wordAnalysis: [
    WordAnalysis(word: 'كَتَبَ', translation: 'schrieb'),
    WordAnalysis(word: 'الطَّالِبُ', translation: 'der Student'),
    WordAnalysis(word: 'الدَّرْسَ', translation: 'die Lektion'),
  ],
  targetIndex: 0,
);

const _root = WordRoot(
  root: 'ك-ت-ب',
  classicalDefinition: 'schreiben',
  source: 'Quelle',
  relatedWordIds: [1, 2],
);

String _j(Object o) => jsonEncode(o);

_MapBundle _frBundle() => _MapBundle({
  'assets/data/i18n/fr/words.json': _j([
    {'id': 1, 'translation': 'écrire', 'masdar_translation': 'l’écriture'},
    {'id': 2, 'translation': 'livre', 'masdar_translation': 'ignoriert'},
  ]),
  'assets/data/i18n/fr/sentences.json': _j([
    {
      'word_id': 1,
      'index': 0,
      'translation': 'L’étudiant a écrit la leçon.',
      'analysis': ['a écrit', 'l’étudiant', 'la leçon'],
    },
    {
      // Falsche Anzahl Analyse-Einträge → Analyse bleibt deutsch.
      'word_id': 1,
      'index': 1,
      'translation': 'Phrase deux.',
      'analysis': ['un', 'deux'],
    },
    {'word_id': 5, 'index': 0, 'translation': '   ', 'analysis': []},
  ]),
  'assets/data/i18n/fr/roots.json': _j([
    {'root': 'ك-ت-ب', 'definition': 'écrire, consigner'},
  ]),
  'assets/data/i18n/fr/stories.json': _j([
    {'word_id': 1, 'translation': 'L’homme a écrit une lettre.'},
  ]),
});

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() => ContentI18n.instance.setLanguage('de'));

  test('Deutsch (Quellsprache): alles bleibt unverändert', () async {
    await ContentI18n.instance.setLanguage('de');
    expect(ContentI18n.instance.isSource, isTrue);
    expect(ContentI18n.instance.localizeWord(_word), same(_word));
    expect(
      ContentI18n.instance.localizeSentence(_sentence, 0),
      same(_sentence),
    );
    expect(ContentI18n.instance.localizeRoot(_root), same(_root));
    final story = [_sentence];
    expect(ContentI18n.instance.localizeStory(story), same(story));
  });

  test(
    'Nicht unterstützte Sprachen (ar, en) fallen auf Deutsch zurück',
    () async {
      for (final code in ['ar', 'en', 'xx']) {
        await ContentI18n.instance.setLanguage(code, bundle: _frBundle());
        expect(ContentI18n.instance.language, 'de', reason: code);
        expect(ContentI18n.instance.localizeWord(_word), same(_word));
      }
    },
  );

  test('Französisch: Wort, Masdar, Satz, Analyse, Wurzel, Story', () async {
    await ContentI18n.instance.setLanguage('fr', bundle: _frBundle());
    final i = ContentI18n.instance;
    expect(i.language, 'fr');

    final w = i.localizeWord(_word);
    expect(w.german, 'écrire');
    expect(w.masdarGerman, 'l’écriture');
    expect(w.arabic, _word.arabic);
    expect(w.transliteration, _word.transliteration);
    expect(w.id, 1);

    // Nomen ohne Masdar: Masdar-Übersetzung wird nicht eingeblendet.
    final n = i.localizeWord(_noun);
    expect(n.german, 'livre');
    expect(n.masdarGerman, '');

    final s = i.localizeSentence(_sentence, 0);
    expect(s.german, 'L’étudiant a écrit la leçon.');
    expect(s.wordAnalysis.map((a) => a.translation), [
      'a écrit',
      'l’étudiant',
      'la leçon',
    ]);
    expect(
      s.wordAnalysis.map((a) => a.word),
      _sentence.wordAnalysis.map((a) => a.word),
    );
    expect(s.arabic, _sentence.arabic);
    expect(s.targetIndex, 0);

    final bad = i.localizeSentence(_sentence, 1);
    expect(bad.german, 'Phrase deux.');
    expect(bad.wordAnalysis.map((a) => a.translation), [
      'schrieb',
      'der Student',
      'die Lektion',
    ]);

    // Index ohne Übersetzung → deutscher Rückfall.
    expect(i.localizeSentence(_sentence, 2), same(_sentence));

    final r = i.localizeRoot(_root);
    expect(r.classicalDefinition, 'écrire, consigner');
    expect(r.relatedWordIds, _root.relatedWordIds);

    final story = i.localizeStory([_sentence]);
    expect(story.single.german, 'L’homme a écrit une lettre.');
    expect(story.single.arabic, _sentence.arabic);
  });

  test(
    'Fehlende Dateien und leere Einträge: deutscher Rückfall, kein Absturz',
    () async {
      await ContentI18n.instance.setLanguage('fr', bundle: _MapBundle({}));
      expect(ContentI18n.instance.language, 'fr');
      expect(ContentI18n.instance.localizeWord(_word), same(_word));

      // Kaputtes JSON in einer Datei lässt die übrigen Tabellen gültig.
      await ContentI18n.instance.setLanguage(
        'fr',
        bundle: _MapBundle({
          'assets/data/i18n/fr/words.json': 'kein json',
          'assets/data/i18n/fr/roots.json': _j([
            {'root': 'ك-ت-ب', 'definition': 'écrire'},
          ]),
        }),
      );
      expect(ContentI18n.instance.localizeWord(_word), same(_word));
      expect(
        ContentI18n.instance.localizeRoot(_root).classicalDefinition,
        'écrire',
      );
    },
  );

  test('Zurück zu Deutsch leert die Überlagerung', () async {
    await ContentI18n.instance.setLanguage('fr', bundle: _frBundle());
    expect(ContentI18n.instance.localizeWord(_word).german, 'écrire');
    await ContentI18n.instance.setLanguage('de');
    expect(ContentI18n.instance.localizeWord(_word).german, 'schreiben');
    expect(ContentI18n.instance.wordCount, 0);
  });

  test(
    'Die ausgelieferten fr-Dateien sind gültige Listen und passen zu den Quelldaten',
    () {
      // Gilt auch, solange sie noch leer sind; ab Etappe 1 prüft das die IDs.
      final words =
          (json.decode(File('assets/data/words.json').readAsStringSync())
                  as List<dynamic>)
              .map((e) => (e as Map<String, dynamic>)['id'] as int)
              .toSet();
      final sentenceCount = <int, int>{};
      for (final e
          in json.decode(File('assets/data/sentences.json').readAsStringSync())
              as List<dynamic>) {
        final id = (e as Map<String, dynamic>)['word_id'] as int;
        sentenceCount[id] = (sentenceCount[id] ?? 0) + 1;
      }
      final roots =
          (json.decode(File('assets/data/roots.json').readAsStringSync())
                  as List<dynamic>)
              .map((e) => (e as Map<String, dynamic>)['root'] as String)
              .toSet();

      List<Map<String, dynamic>> load(String n) =>
          (json.decode(File('assets/data/i18n/fr/$n.json').readAsStringSync())
                  as List<dynamic>)
              .cast<Map<String, dynamic>>();

      final seenW = <int>{};
      for (final e in load('words')) {
        final id = e['id'] as int;
        expect(words, contains(id), reason: 'words.json fr: unbekannte id $id');
        expect(seenW.add(id), isTrue, reason: 'doppelte id $id');
        expect((e['translation'] as String).trim(), isNotEmpty);
      }
      final seenS = <String>{};
      for (final e in load('sentences')) {
        final id = e['word_id'] as int;
        final idx = e['index'] as int;
        expect(sentenceCount[id], isNotNull, reason: 'unbekanntes Wort $id');
        expect(idx, inInclusiveRange(0, sentenceCount[id]! - 1));
        expect(seenS.add('$id/$idx'), isTrue, reason: 'doppelt $id/$idx');
        expect((e['translation'] as String).trim(), isNotEmpty);
      }
      for (final e in load('roots')) {
        expect(roots, contains(e['root']));
        expect((e['definition'] as String).trim(), isNotEmpty);
      }
      final seenT = <int>{};
      for (final e in load('stories')) {
        final id = e['word_id'] as int;
        expect(words, contains(id));
        expect(seenT.add(id), isTrue, reason: 'doppelte Story-id $id');
        expect((e['translation'] as String).trim(), isNotEmpty);
      }
    },
  );

  test('Echte fr-Assets werden geladen (Etappe 1 läuft, A1 Wörter 1–50)', () async {
    await ContentI18n.instance.setLanguage('fr');
    expect(ContentI18n.instance.language, 'fr');
    expect(ContentI18n.instance.localizeWord(_word).german, 'écrire');
    expect(
      ContentI18n.instance.localizeSentence(_sentence, 0).german,
      'L’étudiant a écrit la leçon.',
    );
    expect(ContentI18n.instance.wordCount, greaterThanOrEqualTo(50));
  });

  group('SQLite-Anbindung', () {
    late Directory tempDir;

    setUpAll(() async {
      setUpLinuxSqlite3Fallback();
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfiNoIsolate;
      tempDir = Directory.systemTemp.createTempSync('jumlah_i18n_test_');
      await databaseFactory.setDatabasesPath(tempDir.path);
    });

    tearDownAll(() async {
      await DatabaseHelper.instance.close();
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    });

    setUp(() async {
      await DatabaseHelper.instance.close();
      final f = File(p.join(tempDir.path, DatabaseHelper.databaseName));
      if (f.existsSync()) {
        f.deleteSync();
      }
    });

    test(
      'Wörter, Sätze, Wurzeln und Suche liefern französische Texte',
      () async {
        final h = DatabaseHelper.instance;
        await h.importWordsIfNeeded();
        await h.importSentencesIfNeeded();
        await h.importRootsIfNeeded();

        await ContentI18n.instance.setLanguage('fr', bundle: _frBundle());

        final words = await h.getWordsByGroup('A1');
        expect(words.first.id, 1);
        expect(words.first.german, 'écrire');
        expect(words.first.masdarGerman, 'l’écriture');
        // Nicht übersetzte Wörter bleiben deutsch.
        expect(words.firstWhere((w) => w.id == 3).german, isNot('écrire'));

        final sentences = await h.getSentencesByWordIds({1});
        expect(sentences[1], hasLength(3));
        expect(sentences[1]![0].german, 'L’étudiant a écrit la leçon.');
        expect(sentences[1]![1].german, 'Phrase deux.');
        // Dritter Satz ist nicht übersetzt → deutsch (nicht der erste!).
        expect(sentences[1]![2].german, isNot('L’étudiant a écrit la leçon.'));

        final roots = await h.getRootsByKeys({'ك-ت-ب'});
        expect(roots['ك-ت-ب']!.classicalDefinition, 'écrire, consigner');

        // Suche findet sowohl den französischen als auch den deutschen Begriff.
        expect((await h.searchWords('écrire')).map((w) => w.id), contains(1));
        final de = await h.searchWords('schreiben');
        expect(de.map((w) => w.id), contains(1));
        expect(de.firstWhere((w) => w.id == 1).german, 'écrire');

        // Wieder Deutsch: Originaltexte.
        await ContentI18n.instance.setLanguage('de');
        expect((await h.getWordsByGroup('A1')).first.german, 'schreiben');
      },
    );
  });
}
