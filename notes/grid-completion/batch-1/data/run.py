import sys, dataclasses, json
sys.argv = [sys.argv[0]] + sys.argv[1:]
exec(open('notes/grid-completion/batch-1/data/aug.py').read())
from topology_by_example.content import space_row

EXTRA_TH = [x for x in sys.argv[1:] if x.startswith('TH:')]
for x in EXTRA_TH:
    h, cc = x[3:].split('=>')
    add_extra(x[3:], [y for y in h.split('&')], None if cc.strip() == 'false' else cc.strip())
c = dataclasses.replace(c, theorems=ths)
idx = R.SourceIndex.build(c, sources)

BASE = [
 ('real-line', ['S000025'], [28]),
 ('half-open-interval', ['S000210'], []),
 ('circle', ['S000170'], []),
 ('sphere', ['S000169'], []),
 ('finite-discrete', ['S000001', 'S000189'], [1]),
 ('pp-finite', ['S000007'], [8]),
 ('pp-countable', ['S000008'], [9]),
 ('pp-uncountable', ['S000009'], [10]),
 ('ep-finite', ['S000011'], [13]),
 ('ep-countable', ['S000012'], [14]),
 ('ep-uncountable', ['S000013'], [15]),
 ('cocountable-reals', ['S000017'], [20]),
 ('open-ordinal-countable', ['S000033'], [40]),
 ('closed-ordinal-countable', ['S000034'], [41]),
 ('fort-countable', ['S000020'], [23]),
 ('fort-uncountable', ['S000154'], [24]),
]
for s in ['S000187', 'S000200', 'S000199', 'S000160', 'S000166', 'S000167', 'S000159', 'S000151', 'S000042', 'S000221', 'S000150', 'S000220']:
    BASE.append(('ray-' + s.lower(), [s], [50] if s == 'S000042' else []))
CONS = [
 ('plane', ['S000176'], [], 'product(real-line, real-line)'),
 ('closed-half-plane', ['S000225'], [], 'product(real-line, half-open-interval)'),
 ('torus', ['S000224'], [], 'product(circle, circle)'),
 ('cantor-set', ['S000026'], [29], 'countable-power(finite-discrete)'),
 ('hilbert-cube', ['S000032'], [38], 'countable-power(unit-interval)'),
 ('real-power', ['S000030'], [36], 'countable-power(real-line)'),
 ('rationals-power', ['S000146'], [], 'countable-power(rationals)'),
 ('baire-metric-c', ['S000102'], [104], 'countable-power(discrete-reals)'),
 ('omega-one-plus-one', ['S000036'], [43], 'one-point-compactification(omega-one)'),
 ('fort-countable-opc', ['S000020'], [23], 'one-point-compactification(discrete-naturals)'),
 ('fort-uncountable-opc', ['S000154'], [24], 'one-point-compactification(discrete-reals)'),
 ('opc-rationals', ['S000029'], [35], 'one-point-compactification(rationals)'),
 ('double-pointed-cocountable', ['S000018'], [21], 'product(cocountable-reals, indiscrete-pair)'),
 ('odd-even', ['S000005'], [6], 'product(discrete-naturals, indiscrete-pair)'),
]
CONS2 = [
 ('tychonoff-plank', ['S000078'], [86], 'product(omega-one-plus-one, fort-countable-opc)'),
 ('omega-one-times-successor', ['S000218'], [], 'product(omega-one, omega-one-plus-one)'),
]
only = [x for x in sys.argv[1:] if not x.startswith('TH:') and x != 'PRODDISC']

def mk(sid, pbs, books, cons=None, assumed=None):
    t = R.Target(sid, sid, 'new', tuple(pbs), tuple(books), R.parse_expr(cons) if cons else None, dict(assumed or {}))
    return t

def report(aug, t):
    rep = R.analyse(aug, idx, t)
    out = {'sid': t.sid, 'cons': cons_of.get(t.sid), 'suggest': [('' if v else '~') + p for p, v in rep.suggestion],
           'necessary': [(('' if n.value else '~') + n.property, 'GAP' if n.gap else 'direct', n.missing[:6], n.outside[:4]) for n in rep.necessary],
           'contra': rep.contradictions, 'unpredicted': rep.unpredicted,
           'notes': {p: x.note for p, x in rep.cells.items() if x.note},
           'gives': {p: v for p, v in rep.construction_gives.items() if c.properties[p].main} if rep.construction else None,
           'pred': {p: x.prediction for p, x in rep.cells.items() if x.main},
           'pb': {p: [y.get('value') for y in (x.pibase or [])] for p, x in rep.cells.items() if x.main},
           'book': {p: [y.get('value') for y in (x.book or [])] for p, x in rep.cells.items() if x.main}}
    return out, rep

cons_of = {s: k for s, _, _, k in CONS + CONS2}
results = {}
base_targets = [mk(s, p, b) for s, p, b in BASE]
aug = R.augment(c, base_targets)
for t in base_targets:
    results[t.sid], _ = report(aug, t)
# give the base targets their predicted rows (all predicted values, main and secondary)
def predicted(aug, t):
    rep = R.analyse(aug, idx, t)
    return {p: x.prediction for p, x in rep.cells.items() if x.prediction is not None}
base_with = [dataclasses.replace(t, assumed=predicted(aug, t)) for t in base_targets]
aug1 = R.augment(c, base_with)
cons_targets = [mk(s, p, b, k) for s, p, b, k in CONS]
aug2 = R.augment(aug1, cons_targets)
for t in cons_targets:
    results[t.sid], _ = report(aug2, t)
cons_with = [dataclasses.replace(t, assumed=predicted(aug2, t)) for t in cons_targets if t.sid in ('omega-one-plus-one', 'fort-countable-opc')]
aug3 = R.augment(aug1, cons_with)
c2 = [mk(s, p, b, k) for s, p, b, k in CONS2]
aug4 = R.augment(aug3, c2)
for t in c2:
    results[t.sid], _ = report(aug4, t)
json.dump(results, open('notes/grid-completion/batch-1/data/results.json', 'w'), indent=1, default=str)
for sid, r in results.items():
    if only and sid not in only:
        continue
    print('=====', sid, r['cons'] or '')
    print('  suggest:', ' '.join(r['suggest']))
    for n in r['necessary']:
        print('  necessary:', n)
    if r['contra']: print('  CONTRA:', r['contra'])
    if r['unpredicted']: print('  unpredicted:', r['unpredicted'])
    if r['notes']: print('  notes:', r['notes'])
    if r['gives'] is not None: print('  construction gives', len(r['gives']), 'of 44')
