#!/usr/bin/env python3
"""Prüft die Arbeitsdateien gegen die Quelldaten (IDs, Anzahl Analyse-Einträge, Reststücke, Typografie).

    python3 scripts/i18n_fr/check.py            # alle Arbeitsdateien (fr)
    I18N=en python3 scripts/i18n_fr/check.py    # englisch (Arbeitsdateien in scripts/i18n_en/work)
"""
import glob, json, os, re, sys
L = os.environ.get('I18N', 'fr')  # Zielsprache: fr | en
words = {w['id']: w for w in json.load(open('assets/data/words.json', encoding='utf-8'))}
sents = {}
for s in json.load(open('assets/data/sentences.json', encoding='utf-8')):
    sents.setdefault(s['word_id'], []).append(s)
roots = {r['root'] for r in json.load(open('assets/data/roots.json', encoding='utf-8'))}
stories = {r['word_id']: r for r in json.load(open('scripts/i18n_fr/source_stories_de.json', encoding='utf-8'))}
# typische deutsche Reststücke (ganze Wörter, klein geschrieben)
DE = re.compile(r"\b(der|die|das|ein|eine|einen|und|ist|nicht|mit|für|wurde|sein|seine|ihr|ihre|zu|von|dem|den)\b")
errs, warns, n = [], [], {'words': 0, 'sentences': 0, 'roots': 0, 'stories': 0}


def typo(where, t):
    if L != 'fr':
        if t != t.strip() or '  ' in t: errs.append(f'{where}: Leerzeichen-Fehler: {t[:50]!r}')
        return
    if re.search(r'\S[:;?!]( |$)', t) and ' ' not in t:
        warns.append(f'{where}: Satzzeichen ohne geschütztes Leerzeichen: {t[:50]}')
    if t != t.strip() or '  ' in t:
        errs.append(f'{where}: Leerzeichen-Fehler: {t[:50]!r}')


for f in sorted(glob.glob(f'scripts/i18n_{L}/work/*.json')):
    d = json.load(open(f, encoding='utf-8'))
    for i, v in d.get('words', {}).items():
        i = int(i); n['words'] += 1; w = words.get(i)
        if not w: errs.append(f'{f}: Wort {i} unbekannt'); continue
        if not v[0].strip(): errs.append(f'Wort {i} leer')
        if w.get('masdar_german') and (len(v) < 2 or not v[1].strip()): errs.append(f'Wort {i}: Masdar-Übersetzung fehlt')
        if not w.get('masdar_german') and len(v) > 1 and v[1]: errs.append(f'Wort {i}: Masdar ohne Original')
        if w['german'] == v[0] and len(v[0]) > 6: warns.append(f'Wort {i}: unverändert deutsch? {v[0]}')
    for i, lst in d.get('sentences', {}).items():
        i = int(i); src = sents.get(i)
        if src is None: errs.append(f'{f}: Sätze für {i} unbekannt'); continue
        if len(lst) != len(src): errs.append(f'Wort {i}: {len(lst)} statt {len(src)} Sätze'); continue
        for k, (t, an) in enumerate(lst):
            n['sentences'] += 1
            if not t.strip(): errs.append(f'{i}/{k}: leerer Satz')
            if len(an) != len(src[k]['word_analysis']): errs.append(f'{i}/{k}: {len(an)} statt {len(src[k]["word_analysis"])} Analyse-Einträge')
            if any(not a.strip() for a in an): errs.append(f'{i}/{k}: leerer Analyse-Eintrag')
            if DE.search(t): warns.append(f'{i}/{k}: deutsches Restwort? {t}')
            typo(f'{i}/{k}', t)
    for r, t in d.get('roots', {}).items():
        n['roots'] += 1
        if r not in roots: errs.append(f'Wurzel {r} unbekannt')
        if not t.strip(): errs.append(f'Wurzel {r} leer')
    for i, t in d.get('stories', {}).items():
        n['stories'] += 1
        if int(i) not in stories: errs.append(f'Story-Satz {i} unbekannt')
        if DE.search(t): warns.append(f'Story {i}: deutsches Restwort? {t}')
        typo(f'Story {i}', t)
print(n)
for w in warns[:60]: print('WARN', w)
for e in errs[:60]: print('FEHLER', e)
print(f'{len(warns)} Warnungen, {len(errs)} Fehler')
sys.exit(1 if errs else 0)
