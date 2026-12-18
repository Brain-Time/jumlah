#!/usr/bin/env python3
"""Gibt die Quelltexte eines Wort-ID-Bereichs kompakt aus (Arbeitsvorlage zum Übersetzen).

    python3 scripts/i18n_fr/make_batch.py 1 50
"""
import json, sys
a, b = int(sys.argv[1]), int(sys.argv[2])
words = {w['id']: w for w in json.load(open('assets/data/words.json', encoding='utf-8'))}
sents = {}
for s in json.load(open('assets/data/sentences.json', encoding='utf-8')):
    sents.setdefault(s['word_id'], []).append(s)
for i in range(a, b + 1):
    w = words[i]
    m = f" | masdar: {w['masdar_german']}" if w.get('masdar_german') else ''
    print(f"#{i} {w['arabic']} = {w['german']}{m}")
    for k, s in enumerate(sents[i]):
        an = '; '.join(f"{x['word']}={x['translation']}" for x in s['word_analysis'])
        print(f"  {k}: {s['german']}  [{an}]")
