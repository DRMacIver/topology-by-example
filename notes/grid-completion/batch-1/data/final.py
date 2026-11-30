import sys, dataclasses, json
SP = 'notes/grid-completion/batch-1/data/'
argv = sys.argv[1:]
sys.argv = [sys.argv[0]]
exec(open(SP + 'cand.py').read().split("base_b1 = count")[0])
from topology_by_example.content import space_row
NOCAND = 'NOCAND' in argv
cc = build([] if NOCAND else list(CANDS))
ths = dict(cc.theorems)
def T2(op, clauses, conds=()):
    tid = f'trx-{op}-{len(ths)}'
    cl = tuple(tuple(((x.lstrip('~').split('.')[0]), x.lstrip('~').split('.')[1], not x.startswith('~')) for x in c_) for c_ in clauses)
    ths[tid] = Theorem(tid, tid, 'transfer', (), 'lean', 'x', None, {}, (), '', Path(tid), operator=op, clauses=cl, conditions=conds)
if not NOCAND:
    # C8: product with a nontrivial indiscrete second factor
    T2('product', [['~arg2.indiscrete', 'arg2.subsingleton', 'result.limit-point-compact']], (('arg1', 'nonempty'),))
    T2('product', [['~arg2.indiscrete', '~arg1.extremally-disconnected', 'result.extremally-disconnected'],
                   ['~arg2.indiscrete', '~result.extremally-disconnected', 'arg1.extremally-disconnected']], (('arg2', 'nonempty'),))
    # C9: factors of a separable / first / second countable product
    for p in ['separable', 'first-countable', 'second-countable']:
        T2('product', [[f'~result.{p}', f'arg1.{p}']], (('arg2', 'nonempty'),))
        T2('product', [[f'~result.{p}', f'arg2.{p}']], (('arg1', 'nonempty'),))
cc = dataclasses.replace(cc, theorems=ths)
cc.property_order = c.property_order
idx2 = R.SourceIndex.build(cc, sources)
transfer_ids = {t for t, th in ths.items() if th.kind == 'transfer'}

exec(open(SP + 'run.py').read().split("only = [")[0].split("BASE = [")[1].join(["BASE = [", ""]) if False else '')
src = open(SP + 'run.py').read()
start = src.index('BASE = ['); end = src.index('only = [')
exec(src[start:end])

def mk(sid, pbs, books, cons=None, assumed=None):
    return R.Target(sid, sid, 'new', tuple(pbs), tuple(books), R.parse_expr(cons) if cons else None, dict(assumed or {}))

main = [p for p in cc.property_order if cc.properties[p].main]
AB = {'t0':'T0','t1':'T1','t2':'T2','urysohn':'T2½','functionally-hausdorff':'FH','regular':'Reg','semiregular':'SR','completely-regular':'CR','normal':'Nor','completely-normal':'CN','perfectly-normal':'PN','first-countable':'1C','second-countable':'2Ct','separable':'Sep','countable-chain-condition':'ccc','lindelof':'Lin','paracompact':'Pa','countably-paracompact':'CPa','metrizable':'Met','completely-metrizable':'CM','second-category':'2Cat','compact':'K','sigma-compact':'σK','countably-compact':'CC','sequentially-compact':'SeqK','limit-point-compact':'LPC','pseudocompact':'PsK','weakly-locally-compact':'WLC','locally-relatively-compact':'LRC','sigma-locally-compact':'σLC','connected':'Con','path-connected':'PC','locally-connected':'LC','locally-path-connected':'LPCon','hyperconnected':'HC','ultraconnected':'UC','strongly-connected':'SC','totally-disconnected':'TD','totally-separated':'TS','zero-dimensional':'ZD','totally-path-disconnected':'TPD','scattered':'Sc','extremally-disconnected':'ED','discrete':'Dis'}
out = {}
def run(aug, t):
    rep = R.analyse(aug, idx2, t)
    sugg = dict(rep.suggestion)
    # re-run with the suggestion asserted
    t2 = dataclasses.replace(t, assumed=sugg)
    return rep, sugg

def rowinfo(aug_with, sid, rep, sugg):
    row = space_row(aug_with, sid)
    cells = {}
    for p in main:
        d = row.derivations.get(p)
        pred = rep.cells[p].prediction if p in rep.cells else None
        if d is None:
            cells[p] = ('?', '-', pred)
        else:
            how = 'A' if d.asserted else ('X' if d.theorem in transfer_ids or (d.theorem in cc.theorems and cc.theorems[d.theorem].kind == 'transfer') else 'D')
            cells[p] = ('1' if d.value else '0', how + ('' if d.asserted else ':' + d.theorem), pred)
    sec = {p: v for p, v in sugg.items() if not cc.properties[p].main}
    return cells, sec

def process(base_aug, targets):
    aug = R.augment(base_aug, targets)
    reps = {t.sid: run(aug, t) for t in targets}
    with_s = [dataclasses.replace(t, assumed=reps[t.sid][1]) for t in targets]
    aug_s = R.augment(base_aug, with_s)
    for t in targets:
        rep, sugg = reps[t.sid]
        cells, sec = rowinfo(aug_s, t.sid, rep, sugg)
        out[t.sid] = {'cons': cons_of.get(t.sid), 'pibase': t.pibase, 'book': t.book, 'cells': cells,
                      'asserted_main': [('' if v else '~') + p for p, v in sugg.items() if cc.properties[p].main],
                      'asserted_secondary': [('' if v else '~') + p for p, v in sec.items()],
                      'necessary': [(('' if n.value else '~') + n.property, 'gap' if n.gap else 'direct') for n in rep.necessary],
                      'disagree': {p: x.note for p, x in rep.cells.items() if x.note},
                      'pb': {p: [y.get('value') for y in (x.pibase or [])] for p, x in rep.cells.items() if x.main},
                      'book': {p: [y.get('value') for y in (x.book or [])] for p, x in rep.cells.items() if x.main}}
    return aug_s

cons_of = {s: k for s, _, _, k in CONS + CONS2}
base_targets = [mk(s, p, b) for s, p, b in BASE]
aug_b = R.augment(cc, base_targets)
pred = {t.sid: {p: x.prediction for p, x in R.analyse(aug_b, idx2, t).cells.items() if x.prediction is not None} for t in base_targets}
process(cc, base_targets)
aug1 = R.augment(cc, [dataclasses.replace(t, assumed=pred[t.sid]) for t in base_targets])
cons_targets = [mk(s, p, b, k) for s, p, b, k in CONS]
process(aug1, cons_targets)
aug2 = R.augment(aug1, cons_targets)
pred2 = {t.sid: {p: x.prediction for p, x in R.analyse(aug2, idx2, t).cells.items() if x.prediction is not None} for t in cons_targets}
aug3 = R.augment(aug1, [dataclasses.replace(t, assumed=pred2[t.sid]) for t in cons_targets if t.sid in ('omega-one-plus-one', 'fort-countable-opc')])
process(aug3, [mk(s, p, b, k) for s, p, b, k in CONS2])
json.dump(out, open(SP + ('final-nocand.json' if NOCAND else 'final.json'), 'w'), indent=1, default=str)
print(' ' * 28 + ' '.join(AB[p][:4].rjust(4) for p in main))
from collections import Counter
tot = Counter()
for sid, r in out.items():
    line = sid[:27].ljust(28)
    for p in main:
        v, how, pr = r['cells'][p]
        flag = '' if pr is None or v == '?' or (v == '1') == pr else '!'
        line += (v + how[0] + flag).rjust(5)
        tot[how[0]] += 1
    print(line)
    print('    asserted main:', ' '.join(r['asserted_main']), '| facts:', ' '.join(r['asserted_secondary']), '| necessary:', r['necessary'], '| disagree:', r['disagree'])
print(tot)
