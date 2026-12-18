#!/usr/bin/env python3
"""Zieht die deutschen Story-Sätze aus lib/providers/quiz_provider.dart.

Die Stories stehen als Dart-Konstanten im Code (je Story-Satz eindeutige
word_id). Dieses Skript erzeugt die Arbeitsdatei für Übersetzer:

    python3 scripts/i18n_fr/extract_stories.py  ->  scripts/i18n_fr/source_stories_de.json
    [{"word_id": 1, "lesson_const": "_lessonOneStory", "arabic": "...", "german": "..."}]

Die fertige Übersetzung kommt nach assets/data/i18n/<sprache>/stories.json als
[{"word_id": 1, "translation": "..."}].
"""
import json, re, sys

SRC = 'lib/providers/quiz_provider.dart'
OUT = 'scripts/i18n_fr/source_stories_de.json'
STR = r"'((?:[^'\\]|\\.)*)'"


def unescape(s):
    return s.replace("\\'", "'").replace('\\\\', '\\').replace('\\$', '$')


src = open(SRC, encoding='utf-8').read()
rows, seen = [], {}
for name, body in re.findall(r"List<Sentence> (_lesson\w+Story) = \[(.*?)\n\];", src, re.S):
    for m in re.finditer(r"wordId: (\d+),\s*arabic: " + STR + r",\s*german: " + STR, body):
        wid = int(m.group(1))
        assert wid not in seen, f'doppelte word_id {wid} in {name} und {seen[wid]}'
        seen[wid] = name
        rows.append({'word_id': wid, 'lesson_const': name,
                     'arabic': unescape(m.group(2)), 'german': unescape(m.group(3))})
# Plausibilität: so viele wordId-Felder wie extrahierte Sätze
total = len(re.findall(r"wordId: \d+,\s*arabic: ", src))
rows.sort(key=lambda r: r['word_id'])
json.dump(rows, open(OUT, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print(f'{len(rows)} Story-Sätze, {len(set(r["lesson_const"] for r in rows))} Stories -> {OUT}')
if total != len(rows):
    print(f'WARNUNG: {total} Sentence-Einträge mit wordId im Code, aber {len(rows)} extrahiert '
          f'(Differenz sind Sätze außerhalb der _lesson*Story-Listen, z. B. Test-Konstanten).')
