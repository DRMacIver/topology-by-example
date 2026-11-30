import sys, dataclasses, json
SP = 'notes/grid-completion/batch-1/data/'
argv = sys.argv[1:]
exec(open(SP + 'final.py').read().split("exec(open(SP + 'run.py')")[0])
from topology_by_example.content import space_row
L = lambda s: {x.lstrip('~'): not x.startswith('~') for x in s.split()}
ROWS = {
 # id: (pibase, book, construction, assumed)
 'real-line': (['S000025'], [28], None, 'completely-metrizable sigma-compact weakly-locally-compact ~compact path-connected locally-path-connected'),
 'half-open-interval': (['S000210'], [], None, 'metrizable sigma-compact weakly-locally-compact ~compact path-connected locally-path-connected'),
 'circle': (['S000170'], [], None, 'metrizable compact path-connected locally-path-connected ~finite'),
 'sphere': (['S000169'], [], None, 'metrizable compact path-connected locally-path-connected ~finite'),
 'finite-discrete': (['S000001', 'S000189'], [1], None, 'discrete finite ~subsingleton'),
 'pp-finite': (['S000007'], [8], None, 'hyperconnected scattered alexandrov ~ultraconnected finite'),
 'pp-countable': (['S000008'], [9], None, 'hyperconnected scattered alexandrov ~ultraconnected ~limit-point-compact countable'),
 'pp-uncountable': (['S000009'], [10], None, 'hyperconnected scattered alexandrov ~ultraconnected ~limit-point-compact ~countable ~lindelof'),
 'ep-countable': (['S000011', 'S000012'], [13, 14], None, 'compact ultraconnected semiregular almost-discrete alexandrov countable ~subsingleton'),
 'ep-uncountable': (['S000013'], [15], None, 'compact ultraconnected semiregular almost-discrete alexandrov ~countable'),
 'cocountable-reals': (['S000017'], [20], None, 't1 hyperconnected ~separable anticompact sequentially-discrete lindelof second-category ~countable'),
 'open-ordinal-countable': (['S000033'], [40], None, 'countable linearly-orderable scattered ~compact weakly-locally-compact ~discrete'),
 'closed-ordinal-countable': (['S000034'], [41], None, 'countable linearly-orderable scattered compact ~discrete'),
 'fort-countable': (['S000020'], [23], None, 'compact t2 almost-discrete zero-dimensional first-countable countable ~discrete'),
 'fort-uncountable': (['S000154'], [24], None, 'compact t2 almost-discrete zero-dimensional ~first-countable sequentially-compact ~countable'),
 'r1': (['S000187', 'S000166'], [49], None, 't0 hereditarily-connected compact scattered first-countable countable ~subsingleton'),
 'r2': (['S000200'], [49], None, 't0 hereditarily-connected compact ~second-category first-countable countable'),
 'r3': (['S000199'], [49], None, 't0 hereditarily-connected ~countably-compact scattered first-countable countable weakly-locally-compact'),
 'r4': (['S000160', 'S000167', 'S000159', 'S000151'], [49], None, 't0 hereditarily-connected compact second-category second-countable ~scattered'),
 'r5': (['S000042'], [49, 50], None, 't0 hereditarily-connected ~countably-compact ~second-category second-countable weakly-locally-compact'),
 'r6': (['S000221'], [49], None, 't0 hereditarily-connected compact second-category first-countable ~separable'),
}
CONS_V = {
 'plane': (['S000176'], [], 'product(real-line, real-line)', ''),
 'closed-half-plane': (['S000225'], [], 'product(real-line, half-open-interval)', ''),
 'torus': (['S000224'], [], 'product(circle, circle)', ''),
 'cantor-set': (['S000026'], [29], 'countable-power(finite-discrete)', ''),
 'hilbert-cube': (['S000032'], [38], 'countable-power(unit-interval)', ''),
 'real-power': (['S000030'], [37], 'countable-power(real-line)', ''),
 'rationals-power': (['S000146'], [], 'countable-power(rationals)', ''),
 'baire-metric-c': (['S000102'], [104], 'countable-power(discrete-reals)', ''),
 'omega-one-plus-one': (['S000036'], [43], 'one-point-compactification(omega-one)', 'linearly-orderable ~first-countable'),
 'opc-rationals': (['S000029'], [35], 'one-point-compactification(rationals)', 'strongly-connected ~first-countable ~semiregular countable ~has-isolated-point sequentially-compact'),
 'double-pointed-cocountable': (['S000018'], [21], 'product(cocountable-reals, indiscrete-pair)', ''),
 'odd-even': (['S000005'], [6], 'product(discrete-naturals, indiscrete-pair)', ''),
}
CONS_V2 = {
 'tychonoff-plank': (['S000078'], [86], 'product(omega-one-plus-one, fort-countable)', '~completely-normal'),
 'omega-one-times-successor': (['S000218'], [], 'product(omega-one, omega-one-plus-one)', '~normal'),
}
if 'NOC8' not in argv:
    T2('product', [['~arg2.indiscrete', '~arg1.countably-paracompact', 'result.countably-paracompact'],
                   ['~arg2.indiscrete', '~result.countably-paracompact', 'arg1.countably-paracompact']], (('arg2', 'nonempty'),))
    for p in ['lindelof', 'second-category']:
        T2('product', [['~arg2.indiscrete', '~arg1.'+p, 'result.'+p], ['~arg2.indiscrete', '~result.'+p, 'arg1.'+p]], (('arg2', 'nonempty'),))
    cc2 = dataclasses.replace(cc, theorems=ths)
else:
    cc2 = cc
cc2.property_order = c.property_order
idx3 = R.SourceIndex.build(cc2, sources)
main = [p for p in cc2.property_order if cc2.properties[p].main]
COND = ['nonempty', 'nontrivial']
def tg(sid, spec):
    pbs, books, cons, ass = spec
    return R.Target(sid, sid, 'new', tuple(pbs), tuple(books), R.parse_expr(cons) if cons else None, L(ass))
def check(aug, sid):
    t = None
    row = space_row(aug, sid)
    rep = R.analyse(aug, idx3, R.Target(sid, sid, 'new', tuple(ALL[sid][0]), tuple(ALL[sid][1]), None, {}))
    bad = []
    for p in main:
        d = row.derivations.get(p)
        pr = rep.cells[p].prediction
        if d is None:
            bad.append(('UNSETTLED', p, pr))
        elif pr is not None and d.value != pr:
            bad.append(('DISAGREE', p, d.value, pr))
    if row.contradictions:
        bad.append(('CONTRA', row.contradictions))
    nA = sum(1 for p in main if row.derivations.get(p) and row.derivations[p].asserted)
    return bad, nA
ALL = {**ROWS, **CONS_V, **CONS_V2}
a1 = R.augment(cc2, [tg(s, v) for s, v in ROWS.items()], COND)
a2 = R.augment(a1, [tg(s, v) for s, v in CONS_V.items()], COND)
a3 = R.augment(a2, [tg(s, v) for s, v in CONS_V2.items()], COND)
for sid in ALL:
    bad, nA = check(a3, sid)
    print(sid.ljust(28), 'asserted main', nA, 'OK' if not bad else bad)

AB = {'t0':'T₀','t1':'T₁','t2':'T₂','urysohn':'T₂½','functionally-hausdorff':'FH','regular':'Reg','semiregular':'SR','completely-regular':'CR','normal':'Nor','completely-normal':'CN','perfectly-normal':'PN','first-countable':'1C','second-countable':'2C','separable':'Sep','countable-chain-condition':'ccc','lindelof':'Lin','paracompact':'Pa','countably-paracompact':'CPa','metrizable':'Met','completely-metrizable':'CM','second-category':'2Ca','compact':'K','sigma-compact':'σK','countably-compact':'CC','sequentially-compact':'SK','limit-point-compact':'LPC','pseudocompact':'PsK','weakly-locally-compact':'WLC','locally-relatively-compact':'LRC','sigma-locally-compact':'σLC','connected':'Con','path-connected':'PC','locally-connected':'LC','locally-path-connected':'LPC₁','hyperconnected':'HC','ultraconnected':'UC','strongly-connected':'SC','totally-disconnected':'TD','totally-separated':'TS','zero-dimensional':'ZD','totally-path-disconnected':'TPD','scattered':'Sc','extremally-disconnected':'ED','discrete':'Dis'}
AB2 = {p: AB[p] for p in main}
out = []
out.append('| row | ' + ' | '.join(AB2[p] for p in main) + ' |')
out.append('|---|' + '---|' * len(main))
from collections import Counter
tot = Counter()
for sid in ALL:
    row = space_row(a3, sid)
    cells = []
    for p in main:
        d = row.derivations[p]
        k = 'a' if d.asserted else ('x' if cc2.theorems.get(d.theorem) is not None and cc2.theorems[d.theorem].kind == 'transfer' else '')
        tot[k or 'd'] += 1
        cells.append(('+' if d.value else '−') + k)
    out.append(f'| {sid} | ' + ' | '.join(cells) + ' |')
open(SP + 'table.md', 'w').write('\n'.join(out) + '\n')
print(tot)
