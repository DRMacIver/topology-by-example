import sys, dataclasses, json
from collections import Counter
SP = 'notes/grid-completion/batch-1/data/'
exec(open(SP + 'aug.py').read())
from topology_by_example.content import Property, Theorem

# new secondary properties, candidates
SEC2 = {'alexandrov': 'P000090', 'almost-discrete': 'P000203', 'hereditarily-connected': 'P000196',
        'ordinal-space': 'P000190', 'anticompact': 'P000136'}
CANDS = {
 'C1 countable & first countable => second countable': [(['countable', 'first-countable'], 'second-countable')],
 'C2 alexandrov theory (Mathlib: =>FC, =>LPC, =>loc.compact; &T1=>discrete)': [(['alexandrov'], 'first-countable'), (['alexandrov'], 'locally-path-connected'), (['alexandrov'], 'locally-compact'), (['alexandrov', 't1'], 'discrete')],
 'C3 almost discrete => scattered, completely normal; & ccc => countable': [(['almost-discrete'], 'scattered'), (['almost-discrete'], 'completely-normal'), (['almost-discrete', 'countable-chain-condition'], 'countable')],
 'C4 hereditarily connected (nested) => completely normal, hyperconnected, ultraconnected, path conn., loc. path conn.': [(['hereditarily-connected'], 'completely-normal'), (['hereditarily-connected'], 'hyperconnected'), (['hereditarily-connected'], 'ultraconnected'), (['hereditarily-connected'], 'path-connected'), (['hereditarily-connected'], 'locally-path-connected')],
 'C5 ordinal space => scattered (+ linearly orderable)': [(['ordinal-space'], 'scattered'), (['ordinal-space'], 'linearly-orderable')],
 'C6 anticompact: &T1 => TPD; & infinite => ~compact; & uncountable => ~sigma-compact': [(['anticompact', 't1'], 'totally-path-disconnected'), (['anticompact', '~finite'], '~compact'), (['anticompact', '~countable'], '~sigma-compact')],
 'C7 R0 & T0 => T1': [(['r0', 't0'], 't1')],
}
which = sys.argv[1:] or list(CANDS)

def build(selected):
    props2 = dict(c.properties)
    ths2 = dict(c.theorems)
    for p, pb in SEC2.items():
        props2[p] = Property(p, p, (), {'pi-base': pb}, None, '', Path(p), role='secondary')
    for k in selected:
        for i, (h, cc) in enumerate(CANDS[k]):
            tid = f'cand-{k[:3].strip()}-{i}'
            ths2[tid] = Theorem(tid, k, 'implication', (), 'lean', 'x', None, {}, (), '', Path(tid),
                                hypotheses=tuple(lit(x) for x in h), conclusion=lit(cc))
    return dataclasses.replace(c, properties=props2, theorems=ths2)

B1 = ['S000025', 'S000210', 'S000170', 'S000169', 'S000001', 'S000189', 'S000007', 'S000008', 'S000009', 'S000011', 'S000012',
      'S000013', 'S000017', 'S000033', 'S000034', 'S000020', 'S000154', 'S000187', 'S000200', 'S000199', 'S000160', 'S000166',
      'S000167', 'S000159', 'S000151', 'S000042', 'S000221', 'S000176', 'S000225', 'S000224', 'S000026', 'S000032', 'S000030',
      'S000146', 'S000102', 'S000036', 'S000029', 'S000018', 'S000005', 'S000078', 'S000218']

def count(cc, all_=False):
    idx2 = R.SourceIndex.build(cc, sources)
    if all_:
        targets = [t for t in R.all_targets(cc, sources) if t.where == 'new']
    else:
        targets = [R.new_target(sources, s, None, c=cc) for s in B1]
    reps = R.build_reports(cc, idx2, targets, 'lean', ['nonempty'])
    nb = Counter()
    for r in reps:
        for n in r.necessary:
            nb['gap' if n.gap else 'direct'] += 1
        nb['suggest'] += len(r.suggestion)
    return nb

base_b1 = count(build([]))
base_all = count(build([]), True)
print('baseline batch1 (base targets, no constructions):', dict(base_b1), ' all new source spaces:', dict(base_all))
for k in which:
    b1 = count(build([k])); al = count(build([k]), True)
    print(f'{k}\n    batch1 necessary {base_b1["gap"]+base_b1["direct"]} -> {b1["gap"]+b1["direct"]} (suggest {base_b1["suggest"]}->{b1["suggest"]});'
          f' all: necessary {base_all["gap"]+base_all["direct"]} -> {al["gap"]+al["direct"]} (suggest {base_all["suggest"]}->{al["suggest"]})')
allc = count(build(list(CANDS))); alla = count(build(list(CANDS)), True)
print('ALL candidates: batch1', dict(allc), 'all', dict(alla))
