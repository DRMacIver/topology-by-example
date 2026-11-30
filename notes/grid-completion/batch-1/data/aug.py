"""Augmented 'remaining' analysis: the content plus the 18 new properties, the property-phase theory
(Lean-finished clauses of notes/grid-completion/properties/data/proposed.txt, minus the optional ones
not proved) and the property-phase transfer theorems. Planning tool only."""
import dataclasses, sys, json
from pathlib import Path
from topology_by_example.content import load_content, Property, Theorem
from topology_by_example import remaining as R
from topology_by_example.frontier import load_sources

ROOT = Path('.')
c = load_content(ROOT / 'content')

NEW = {
 'functionally-hausdorff': ('P000009', 'urysohn', ()),
 'semiregular': ('P000010', 'semiregular', ('t2',)),
 'pseudocompact': ('P000022', 'pseudocompact', ()),
 'locally-relatively-compact': ('P000024', 'strongly-locally-compact', ()),
 'sigma-locally-compact': ('P000025', 'sigma-locally-compact', ()),
 'paracompact': ('P000030', 'paracompact', ()),
 'countably-paracompact': ('P000032', 'countably-paracompact', ()),
 'hyperconnected': ('P000039', 'hyperconnected', ()),
 'ultraconnected': ('P000040', 'ultraconnected', ()),
 'totally-path-disconnected': ('P000046', 'totally-path-disconnected', ()),
 'extremally-disconnected': ('P000049', 'extremally-disconnected', ('t2',)),
 'scattered': ('P000051', 'scattered', ()),
 'completely-metrizable': ('P000055', 'topologically-complete', ()),
 'second-category': ('~P000056', 'second-category', ()),
 'strongly-connected': ('P000060', 'strongly-connected', ()),
}
SEC = {'baire': 'P000064', 'locally-compact': 'P000130', 'has-isolated-point': 'P000139',
       'sequentially-discrete': 'P000167'}
props = dict(c.properties)
for p in ['limit-point-compact', 'countable-chain-condition', 'discrete']:
    props[p] = dataclasses.replace(props[p], role='main')
for p, (pb, bk, bund) in NEW.items():
    props[p] = Property(p, p, (), {'pi-base': pb, 'steen-seebach': bk}, None, '', Path(p), role='main',
                        book_bundles=bund)
for p, pb in SEC.items():
    props[p] = Property(p, p, (), {'pi-base': pb}, None, '', Path(p), role='secondary')

OPT_NOT_PROVED = {
 'hyperconnected & completely-normal => locally-path-connected',
 'perfectly-normal => countably-paracompact',
 'paracompact & ultraconnected => compact',
 'metrizable & scattered => completely-metrizable',
 'metrizable & scattered => zero-dimensional',
}
REN = {'strongly-locally-compact': 'locally-relatively-compact'}
def lit(s):
    s = s.strip(); neg = s.startswith('~'); s = s.lstrip('~'); s = REN.get(s, s)
    return (s, not neg)
ths = dict(c.theorems)
n = 0
EXTRA = [l for l in (sys.argv[1:] if __name__ == '__main__' else [])]
lines = [l.split('#')[0].strip() for l in open(ROOT / 'notes/grid-completion/properties/data/proposed.txt')]
for l in lines:
    if not l or l in OPT_NOT_PROVED:
        continue
    h, cc = l.split('=>')
    hyps = tuple(lit(x) for x in h.split('&'))
    concl = None if cc.strip() == 'false' else lit(cc)
    n += 1
    tid = f'new-{n}'
    ths[tid] = Theorem(tid, l, 'implication', (), 'lean', 'x', None, {}, (), '', Path(tid),
                       hypotheses=hyps, conclusion=concl)
# conditional: Baire & nonempty => second category
ths['new-baire-nonempty'] = Theorem('new-baire-nonempty', 'baire & nonempty => 2C', 'implication', (), 'lean', 'x',
                                    None, {}, (), '', Path('x'), hypotheses=(('baire', True),),
                                    conclusion=('second-category', True), conditions=((None, 'nonempty'),))

def add_extra(name, hyps, concl, status='lean'):
    ths['extra:' + name] = Theorem('extra:' + name, name, 'implication', (), status, 'x', None, {}, (), '',
                                   Path(name), hypotheses=tuple(lit(x) for x in hyps),
                                   conclusion=None if concl is None else lit(concl))

# --- transfers of the property phase (Wip Grid*.lean)
def T(op, pid, clauses, conds=()):
    tid = f'tr-{op}-{pid}-{len(ths)}'
    cl = tuple(tuple((r, p, v) for r, p, v in [((x.lstrip('~').split('.')[0]), x.lstrip('~').split('.')[1],
                                                    not x.startswith('~')) for x in c_]) for c_ in clauses)
    ths[tid] = Theorem(tid, tid, 'transfer', (), 'lean', 'x', None, {}, (), '', Path(tid), operator=op,
                       clauses=cl, conditions=conds)
def iff_all(op, p, arity, conds=()):
    args = [f'arg{i+1}' for i in range(arity)]
    cls = [[f'~{a}.{p}' for a in args] + [f'result.{p}']] + [[f'~result.{p}', f'{a}.{p}'] for a in args]
    T(op, p, cls, conds)
NE2 = (('arg1', 'nonempty'), ('arg2', 'nonempty'))
# sum
for p in ['limit-point-compact', 'countable-chain-condition', 'discrete', 'functionally-hausdorff', 'semiregular',
          'pseudocompact', 'locally-relatively-compact', 'paracompact', 'countably-paracompact',
          'totally-path-disconnected', 'extremally-disconnected', 'scattered', 'completely-metrizable']:
    iff_all('sum', p, 2)
T('sum', 'second-category', [['~arg1.second-category', 'result.second-category'], ['~arg2.second-category', 'result.second-category'],
                             ['~result.second-category', 'arg1.second-category', 'arg2.second-category']])
for p in ['hyperconnected', 'ultraconnected', 'strongly-connected']:
    T('sum', p, [['~result.' + p, 'arg1.' + p], ['~result.' + p, 'arg2.' + p]])
    T('sum', p, [['~result.' + p]], NE2)
# product
for p in ['functionally-hausdorff', 'locally-relatively-compact', 'hyperconnected', 'ultraconnected', 'strongly-connected',
          'totally-path-disconnected', 'scattered', 'completely-metrizable']:
    iff_all('product', p, 2, NE2)
T('product', 'semiregular', [['~arg1.semiregular', '~arg2.semiregular', 'result.semiregular']])
T('product', 'pseudocompact', [['~result.pseudocompact', 'arg1.pseudocompact']], (('arg2', 'nonempty'),))
T('product', 'pseudocompact', [['~result.pseudocompact', 'arg2.pseudocompact']], (('arg1', 'nonempty'),))
T('product', 'second-category', [['~result.second-category', 'arg1.second-category']], (('arg2', 'nonempty'),))
T('product', 'second-category', [['~result.second-category', 'arg2.second-category']], (('arg1', 'nonempty'),))
T('product', 'countable-chain-condition', [['~result.countable-chain-condition', 'arg1.countable-chain-condition']], (('arg2', 'nonempty'),))
T('product', 'countable-chain-condition', [['~result.countable-chain-condition', 'arg2.countable-chain-condition']], (('arg1', 'nonempty'),))
T('product', 'paracompact', [['~arg1.paracompact', '~arg2.compact', 'result.paracompact']])
if 'PRODDISC' in EXTRA:
    iff_all('product', 'discrete', 2, NE2)
else:
    T('product', 'discrete', [['~arg1.discrete', '~arg2.discrete', 'result.discrete']])
# countable power
T('countable-power', 'countable-chain-condition', [['~result.countable-chain-condition', 'arg1.countable-chain-condition']])
T('countable-power', 'discrete', [['~result.discrete', 'arg1.subsingleton'], ['~arg1.subsingleton', 'result.discrete']])
T('countable-power', 'scattered', [['~result.scattered', 'arg1.subsingleton'], ['~arg1.subsingleton', 'result.scattered']])
for p in ['functionally-hausdorff', 'hyperconnected', 'ultraconnected', 'strongly-connected', 'totally-path-disconnected',
          'completely-metrizable']:
    iff_all('countable-power', p, 1)
T('countable-power', 'semiregular', [['~arg1.semiregular', 'result.semiregular']])
T('countable-power', 'pseudocompact', [['~result.pseudocompact', 'arg1.pseudocompact']])
T('countable-power', 'second-category', [['~result.second-category', 'arg1.second-category']])
# one-point compactification
iff_all('one-point-compactification', 'countable-chain-condition', 1)
iff_all('one-point-compactification', 'scattered', 1)
# open extension
T('open-extension', 'hyperconnected', [['result.hyperconnected']])
iff_all('open-extension', 'ultraconnected', 1)
iff_all('open-extension', 'scattered', 1)
T('open-extension', 'has-isolated-point', [['result.has-isolated-point']])

c = dataclasses.replace(c, properties=props, theorems=ths)
c.property_order = list(c.property_order) + [p for p in props if props[p].main and p not in c.property_order]
sources = load_sources()
idx = R.SourceIndex.build(c, sources)
