"""Regenerate the data tables of the merged-study plan (run from the repository root with
`uv run python notes/merged-study/tables.py`). Reads content/ (read-only); the planned spaces'
rows are hard-coded below and were checked by notes/merged-study/simulate.py."""
import csv, itertools
from dataclasses import replace
from pathlib import Path
from topology_by_example.content import load_content, space_row
from topology_by_example import slices as S
from topology_by_example.enumerate import project
from topology_by_example.pibase import And, Atom, Or, PiTheorem

OUT = Path("notes/merged-study")
P = ["first-countable", "second-countable", "separable", "lindelof", "metrizable", "t2",
     "compact", "sigma-compact", "countably-compact", "sequentially-compact", "weakly-locally-compact"]
SHORT = ["FC", "SC", "sep", "Lin", "met", "T2", "cpt", "σc", "cc", "sc", "WLC"]
n = len(P)
c = load_content()
fake = replace(c.slices["s1"], id="merged", properties=tuple(P), base_spaces=tuple(c.spaces),
               top_space="one-point-space")
def code(r): return S.row_str(r, n)
def parse(s): return sum(1 << i for i, ch in enumerate(s) if ch == "1")
def lits(r_or_lits): return r_or_lits

# --- the theory: content implications projected (SAT) onto the 11 properties
impls = [t for t in c.theorems.values() if t.kind == "implication" and t.zfc and t.unconditional]
atom = lambda l: Atom(l[0], l[1])
theory = [PiTheorem(t.id, atom(t.hypotheses[0]) if len(t.hypotheses) == 1 else And(tuple(map(atom, t.hypotheses))),
                    Or(()) if t.conclusion is None else atom(t.conclusion), (), "") for t in impls]
proj = project(theory, [Atom(p, True) for p in P])
consistent = sorted(proj.consistent)
single = {frozenset((p, v) for p, v in t.forbidden()): t.id for t in S.slice_theorems(c, fake)}
CHAINS = {  # clause over the 11 properties -> the natural chain of existing theorems
    frozenset({("first-countable", True), ("countably-compact", True), ("sequentially-compact", False)}):
        ("first-countable-implies-frechet-urysohn", "frechet-urysohn-implies-sequential",
         "sequential-countably-compact-implies-sequentially-compact"),
    frozenset({("second-countable", True), ("t2", True), ("weakly-locally-compact", True), ("metrizable", False)}):
        ("t2-weakly-locally-compact-implies-regular", "regular-t2-second-countable-implies-metrizable"),
}
basis = []
for cl in proj.clauses:
    f = frozenset((P[i], v) for i, v in cl.literals)
    ths = (single[f],) if f in single else CHAINS[f]
    basis.append((f, ths))
basis.sort(key=lambda e: (len(e[0]), "--".join(e[1])))
with open(OUT / "theory.csv", "w", newline="") as fh:
    w = csv.writer(fh)
    w.writerow(["priority", "forbidden combination", "theorems (chain in reading order)", "statuses", "lean"])
    for k, (f, ths) in enumerate(basis, 1):
        w.writerow([k, ", ".join(("" if v else "~") + p for p, v in sorted(f, key=lambda x: P.index(x[0]))),
                    " ; ".join(ths), " ; ".join(c.theorems[t].status for t in ths),
                    " ; ".join(c.theorems[t].lean or "" for t in ths)])

# --- rows of the planned spaces (existing from content; new as checked by simulate.py)
existing = {sid: space_row(c, sid) for sid in c.spaces}
rows = {sid: "".join("1" if r.get(p) else "0" for p in P) for sid, r in existing.items()}
NEW = {
    "baire-space": "11111100000",
    "double-arrow": "10110111111",
    "rational-sequence-topology": "10100100001",
    "rational-sequence-compactification": "00110111111",
    "omega-one-open-extension": "10100000111",
    "omega-one-power-open-extension": "10100000110",
    "franklin-rajagopalan-plus-compactification": "00100100111",
    "franklin-rajagopalan-power-plus-compactification": "00100100110",
}
COND = {  # under the axiom "t = aleph_1" (so under CH)
    "franklin-rajagopalan-space": "10100100111",
    "franklin-rajagopalan-power": "10100100110",
}
BASE = ["one-point-space", "sierpinski-space", "discrete-reals", "k-topology", "lexicographic-square",
        "rationals", "omega-one-power", "discrete-naturals", "stone-cech-naturals", "omega-one"] + list(NEW)
allrows = {**rows, **NEW}
A, B = parse("10100100110"), parse("10100100111")
rest = [r for r in consistent if r not in (A, B)]
mi = set(S.meet_irreducibles(rest, n)) | {(1 << n) - 1}
base_rows = {b: parse(allrows[b]) for b in BASE}
assert set(base_rows.values()) == mi and len(BASE) == len(mi) == 18, "base library != meet-irreducibles"
top = (1 << n) - 1
with open(OUT / "base_spaces.csv", "w", newline="") as fh:
    w = csv.writer(fh)
    w.writerow(["index", "row (" + " ".join(SHORT) + ")", "space", "status"])
    for k, b in enumerate(BASE):
        w.writerow([k, allrows[b], b, "existing" if b in c.spaces else "new"])
with open(OUT / "rows.csv", "w", newline="") as fh:
    w = csv.writer(fh)
    w.writerow(["row (" + " ".join(SHORT) + ")", "result", "detail"])
    for r in range(1 << n):
        viol = [e for e in basis if all(bool(r >> P.index(p) & 1) == v for p, v in e[0])]
        if viol:
            continue
        if r in (A, B):
            w.writerow([code(r), "open (Nyikos's Problem 1)",
                        "under t = aleph_1 (so under CH): " + ("franklin-rajagopalan-space" if r == B else "franklin-rajagopalan-power")])
            continue
        if r == top:
            w.writerow([code(r), "witness", "one-point-space"]); continue
        above = [b for b in BASE if b != "one-point-space" and base_rows[b] & r == r]
        meet = top
        for b in above: meet &= base_rows[b]
        assert meet == r, code(r)
        w.writerow([code(r), "witness", " + ".join(above)])
print("basis", len(basis), "consistent", len(consistent), "base", len(BASE))
