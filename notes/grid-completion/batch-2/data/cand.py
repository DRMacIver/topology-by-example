"""Marginal value of each candidate theorem on the batch's base rows (one-off, untested): for each
row, the greedy suggestion and the necessarily direct cells with all candidates, and without each one.
Run from the repository root: `uv run python notes/grid-completion/batch-2/data/cand.py`."""
import dataclasses, sys, runpy
sys.argv = [sys.argv[0], "--no-cand"]
g = runpy.run_path("notes/grid-completion/batch-2/data/rows.py", run_name="rows")
R, c0, idx, BASE, CANDS, implication_src = g["R"], g["c"], g["idx"], g["BASE"], g["CANDS"], g["ths"]
from topology_by_example.content import Theorem
from pathlib import Path

def with_cands(names):
    ths = dict(c0.theorems)
    for tid in names:
        h, k = CANDS[tid]
        L = lambda s: tuple((x.lstrip("~"), not x.startswith("~")) for x in s.split())
        ths[tid] = Theorem(tid, tid, "implication", (), "lean", "x", None, {}, (), "", Path(tid),
                           hypotheses=L(h), conclusion=L(k)[0])
    c = dataclasses.replace(c0, theorems=ths)
    c.property_order = c0.property_order
    return c

def measure(c):
    nec = sugg = 0
    per = {}
    for sid, (pbs, books, cons, _) in BASE.items():
        t = R.Target(sid, sid, "new", tuple(pbs), tuple(books), None, {})
        a = R.augment(c, [t], ["nonempty"])
        rep = R.analyse(a, R.SourceIndex.build(a, idx.sources), t)
        s = sum(1 for p, v in rep.suggestion if c.properties[p].main)
        per[sid] = (s, [("" if n.value else "~") + n.property for n in rep.necessary])
        nec += len(rep.necessary); sugg += s
    return nec, sugg, per

allc = list(CANDS)
base = measure(with_cands(allc))
none = measure(with_cands([]))
print("all candidates: necessary", base[0], "suggested main", base[1])
print("no candidates:  necessary", none[0], "suggested main", none[1])
for tid in allc:
    m = measure(with_cands([x for x in allc if x != tid]))
    diff = [sid for sid in BASE if m[2][sid][1] != base[2][sid][1]]
    print(f"without {tid}: necessary {m[0]} (+{m[0]-base[0]}), suggested {m[1]} (+{m[1]-base[1]}); rows {diff}")
