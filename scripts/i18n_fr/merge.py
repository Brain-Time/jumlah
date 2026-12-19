#!/usr/bin/env python3
"""Fügt alle Arbeitsdateien scripts/i18n_fr/work/*.json zu assets/data/i18n/fr/*.json zusammen.

Arbeitsdatei: {"words": {"1": ["écrire", "l’écriture"]},
               "sentences": {"1": [["Satz", ["a","b","c"]], ["Satz", [...]], ["Satz", [...]]]},
               "roots": {"ك-ت-ب": "définition"}, "stories": {"1": "Satz"}}
"""
import glob, json, os, re
L = os.environ.get('I18N', 'fr')  # Zielsprache: fr | en


def _walk(v):
    if isinstance(v, str): return norm(v)
    if isinstance(v, list): return [_walk(x) for x in v]
    return v


def norm(t):
    """Typografie: ’ statt ', geschützte Leerzeichen vor : ; ? ! und in « »."""
    t = t.replace("'", '\u2019')
    if L != 'fr':
        return t
    t = re.sub(r' ([:;?!»])', '\u00a0\\1', t)
    return t.replace('« ', '«\u00a0')

out = {'words': {}, 'sentences': {}, 'roots': {}, 'stories': {}}
for f in sorted(glob.glob(f'scripts/i18n_{L}/work/*.json')):
    d = json.load(open(f, encoding='utf-8'))
    for k in out:
        for key, v in d.get(k, {}).items():
            assert key not in out[k], f'{f}: doppelter Schlüssel {k}/{key}'
            out[k][key] = _walk(v)
base = f'assets/data/i18n/{L}/'
words = [{'id': int(i), 'translation': v[0], **({'masdar_translation': v[1]} if len(v) > 1 and v[1] else {})}
         for i, v in sorted(out['words'].items(), key=lambda x: int(x[0]))]
sents = [{'word_id': int(i), 'index': k, 'translation': s[0], 'analysis': s[1]}
         for i, lst in sorted(out['sentences'].items(), key=lambda x: int(x[0])) for k, s in enumerate(lst)]
roots = [{'root': r, 'definition': d} for r, d in sorted(out['roots'].items())]
stories = [{'word_id': int(i), 'translation': t} for i, t in sorted(out['stories'].items(), key=lambda x: int(x[0]))]
for name, data in (('words', words), ('sentences', sents), ('roots', roots), ('stories', stories)):
    json.dump(data, open(base + name + '.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
    open(base + name + '.json', 'a').write('\n')
print({k: len(v) for k, v in (('words', words), ('sentences', sents), ('roots', roots), ('stories', stories))})
