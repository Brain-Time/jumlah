import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show AssetBundle, rootBundle;

import '../models/root.dart';
import '../models/sentence.dart';
import '../models/word.dart';

/// Übersetzungsschicht für die Lerninhalte (Wörter, Sätze, Wurzeln, Stories).
///
/// Die Quelle bleibt Deutsch (`assets/data/*.json`, `quiz_provider.dart`).
/// Für jede weitere Inhaltssprache liegen Überlagerungsdateien unter
/// `assets/data/i18n/<sprache>/`; sie verweisen per ID auf das Original:
///
/// * `words.json`     `[{"id": 1, "translation": "...", "masdar_translation": "..."}]`
/// * `sentences.json` `[{"word_id": 1, "index": 0, "translation": "...", "analysis": ["...", ...]}]`
///   (`index` = Position des Satzes innerhalb des Wortes, 0–2)
/// * `roots.json`     `[{"root": "ك-ت-ب", "definition": "..."}]`
/// * `stories.json`   `[{"word_id": 1, "translation": "..."}]`
///   (je Story-Satz eindeutig über die Wort-ID)
///
/// **Rückfall:** Fehlt eine Übersetzung (oder die Sprache ganz), bleibt der
/// deutsche Text stehen. Dadurch kann eine Sprache etappenweise ausgeliefert
/// werden. Die Felder `german`/`masdarGerman`/`classicalDefinition` der Modelle
/// bedeuten damit „Text in der Inhaltssprache“.
class ContentI18n {
  ContentI18n._();

  static final ContentI18n instance = ContentI18n._();

  /// Sprachen, für die Überlagerungsdateien existieren dürfen. Alle anderen
  /// UI-Sprachen (z. B. Arabisch) nutzen die deutschen Inhalte.
  static const Set<String> contentLanguages = {'fr', 'en'};

  /// Standard-Inhaltssprache (Quellsprache der Assets).
  static const String sourceLanguage = 'de';

  String _language = sourceLanguage;
  final Map<int, ({String translation, String masdar})> _words = {};
  final Map<int, Map<int, ({String translation, List<String> analysis})>>
  _sentences = {};
  final Map<String, String> _roots = {};
  final Map<int, String> _stories = {};

  /// Aktive Inhaltssprache (`de`, wenn keine Überlagerung geladen ist).
  String get language => _language;

  /// Ob die aktive Sprache Deutsch/ohne Überlagerung ist.
  bool get isSource => _language == sourceLanguage;

  /// Anzahl geladener Wort-Übersetzungen (für Diagnose/Tests).
  int get wordCount => _words.length;

  /// Stellt die Inhaltssprache passend zur UI-Sprache [code] ein. Unbekannte
  /// oder nicht unterstützte Sprachen fallen auf Deutsch zurück. Fehlende oder
  /// kaputte Dateien lassen die jeweilige Tabelle leer (→ deutscher Rückfall).
  Future<void> setLanguage(String code, {AssetBundle? bundle}) async {
    final lang = contentLanguages.contains(code) ? code : sourceLanguage;
    _clear();
    _language = lang;
    if (lang == sourceLanguage) {
      return;
    }
    final b = bundle ?? rootBundle;
    final words = await _loadList(b, lang, 'words');
    final sentences = await _loadList(b, lang, 'sentences');
    final roots = await _loadList(b, lang, 'roots');
    final stories = await _loadList(b, lang, 'stories');
    // Zwischenzeitlich geändert (schneller Sprachwechsel)? Dann verwerfen.
    if (_language != lang) {
      return;
    }
    for (final e in words) {
      final id = e['id'];
      final tr = e['translation'];
      if (id is int && tr is String && tr.trim().isNotEmpty) {
        _words[id] = (
          translation: tr,
          masdar: (e['masdar_translation'] as String?) ?? '',
        );
      }
    }
    for (final e in sentences) {
      final id = e['word_id'];
      final idx = e['index'];
      final tr = e['translation'];
      if (id is int && idx is int && tr is String && tr.trim().isNotEmpty) {
        final analysis = (e['analysis'] as List<dynamic>? ?? const [])
            .map((a) => a as String)
            .toList();
        _sentences.putIfAbsent(id, () => {})[idx] = (
          translation: tr,
          analysis: analysis,
        );
      }
    }
    for (final e in roots) {
      final root = e['root'];
      final def = e['definition'];
      if (root is String && def is String && def.trim().isNotEmpty) {
        _roots[root] = def;
      }
    }
    for (final e in stories) {
      final id = e['word_id'];
      final tr = e['translation'];
      if (id is int && tr is String && tr.trim().isNotEmpty) {
        _stories[id] = tr;
      }
    }
  }

  void _clear() {
    _language = sourceLanguage;
    _words.clear();
    _sentences.clear();
    _roots.clear();
    _stories.clear();
  }

  Future<List<Map<String, dynamic>>> _loadList(
    AssetBundle bundle,
    String lang,
    String name,
  ) async {
    final path = 'assets/data/i18n/$lang/$name.json';
    try {
      final raw = await bundle.loadString(path);
      return (jsonDecode(raw) as List<dynamic>)
          .map((e) => e as Map<String, dynamic>)
          .toList();
    } catch (error) {
      debugPrint(
        'ContentI18n: $path nicht geladen ($error) — deutscher Rückfall.',
      );
      return const [];
    }
  }

  /// [word] mit Bedeutung (und Masdar-Bedeutung) in der Inhaltssprache.
  Word localizeWord(Word word) {
    final tr = _words[word.id];
    if (tr == null) {
      return word;
    }
    return Word(
      id: word.id,
      arabic: word.arabic,
      german: tr.translation,
      root: word.root,
      group: word.group,
      frequencyRank: word.frequencyRank,
      transliteration: word.transliteration,
      masdar: word.masdar,
      masdarTransliteration: word.masdarTransliteration,
      masdarGerman: word.masdar.isNotEmpty && tr.masdar.isNotEmpty
          ? tr.masdar
          : word.masdarGerman,
    );
  }

  /// [sentence] (der [index]-te Satz seines Wortes) in der Inhaltssprache.
  /// Die Wort-für-Wort-Analyse wird nur ersetzt, wenn die Anzahl der Einträge
  /// übereinstimmt; sonst bleibt sie deutsch (kein Verrutschen möglich).
  Sentence localizeSentence(Sentence sentence, int index) {
    final tr = _sentences[sentence.wordId]?[index];
    if (tr == null) {
      return sentence;
    }
    final analysisFits =
        tr.analysis.length == sentence.wordAnalysis.length &&
        tr.analysis.every((a) => a.trim().isNotEmpty);
    return Sentence(
      wordId: sentence.wordId,
      arabic: sentence.arabic,
      german: tr.translation,
      transliteration: sentence.transliteration,
      wordAnalysis: analysisFits
          ? [
              for (var i = 0; i < sentence.wordAnalysis.length; i++)
                WordAnalysis(
                  word: sentence.wordAnalysis[i].word,
                  translation: tr.analysis[i],
                ),
            ]
          : sentence.wordAnalysis,
      targetIndex: sentence.targetIndex,
    );
  }

  /// Wurzel-Erklärung in der Inhaltssprache.
  WordRoot localizeRoot(WordRoot root) {
    final def = _roots[root.root];
    if (def == null) {
      return root;
    }
    return WordRoot(
      root: root.root,
      classicalDefinition: def,
      source: root.source,
      relatedWordIds: root.relatedWordIds,
      exampleNounArabic: root.exampleNounArabic,
    );
  }

  /// Story-Satz (eindeutig über die Wort-ID) in der Inhaltssprache.
  Sentence localizeStorySentence(Sentence sentence) {
    final tr = _stories[sentence.wordId];
    if (tr == null) {
      return sentence;
    }
    return Sentence(
      wordId: sentence.wordId,
      arabic: sentence.arabic,
      german: tr,
      transliteration: sentence.transliteration,
      wordAnalysis: sentence.wordAnalysis,
      targetIndex: sentence.targetIndex,
    );
  }

  /// Ganze Story in der Inhaltssprache.
  List<Sentence> localizeStory(List<Sentence> story) =>
      isSource ? story : [for (final s in story) localizeStorySentence(s)];
}
