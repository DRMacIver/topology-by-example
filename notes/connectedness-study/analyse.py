"""Analysis for the connectedness study (research note, not tooling).

Run from the repository root:  uv run python notes/connectedness-study/analyse.py

It needs no package code: the theory (13 clauses), the planned base rows and the grid values are
written out below, and the script checks the claims the note makes about them:

* the consistent rows of the 13 clauses (41 of 1024);
* that they are closed under AND, and their meet-irreducible rows (12, plus the top row);
* that every consistent row is the AND of the base rows above it, so it is witnessed by the
  binary product of those base spaces (every property is product-conjunctive for nonempty factors);
* that the 13 clauses are irredundant, and the 5 rows that the pi-Base projection allows and we refute;
* that every planned space row (existing and new) is consistent.

It writes rows.csv, base_spaces.csv and theory.csv beside itself.
"""
from __future__ import annotations

import csv
import itertools
from pathlib import Path

HERE = Path(__file__).parent
P = ["C", "PC", "LC", "LPC", "TD", "TS", "ZD", "T0", "T1", "T2"]
NAMES = ["connected", "path-connected", "locally-connected", "locally-path-connected",
         "totally-disconnected", "totally-separated", "zero-dimensional", "t0", "t1", "t2"]
IX = {p: i for i, p in enumerate(P)}

# (key, hypotheses, conclusion, how it is proved)
CLAUSES = [
    ("path-connected-implies-connected", ["PC"], "C",
     "Mathlib PathConnectedSpace.connectedSpace (empty case trivial)"),
    ("locally-path-connected-implies-locally-connected", ["LPC"], "LC",
     "Mathlib instance (LocallyPathConnected.lean:200)"),
    ("totally-separated-implies-totally-disconnected", ["TS"], "TD",
     "Mathlib TotallySeparatedSpace.totallyDisconnectedSpace"),
    ("totally-disconnected-implies-t1", ["TD"], "T1",
     "new, easy: components are closed (isClosed_connectedComponent)"),
    ("totally-separated-implies-t2", ["TS"], "T2", "Mathlib TotallySeparatedSpace.t2Space"),
    ("t2-implies-t1", ["T2"], "T1", "existing content theorem"),
    ("t1-implies-t0", ["T1"], "T0", "existing content theorem"),
    ("connected-locally-path-connected-implies-path-connected", ["C", "LPC"], "PC",
     "Mathlib pathConnectedSpace_iff_connectedSpace (empty case trivial)"),
    ("connected-totally-disconnected-implies-discrete--discrete-implies-locally-connected",
     ["C", "TD"], "LC",
     "chain via secondary discrete: Mathlib subsingleton_of_preconnected_totallyDisconnected; "
     "DiscreteTopology.toLocallyConnectedSpace"),
    ("locally-connected-totally-disconnected-implies-discrete--discrete-implies-zero-dimensional",
     ["LC", "TD"], "ZD",
     "chain via secondary discrete: new easy (components open singletons); Mathlib instance ZD of discrete"),
    ("zero-dimensional-t0-implies-totally-separated", ["ZD", "T0"], "TS",
     "Mathlib instance (TotallyDisconnected.lean:379)"),
    ("connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected",
     ["C", "ZD"], "LPC",
     "chain via new secondary indiscrete: new easy (only clopens are empty and whole); "
     "Mathlib IndiscreteTopology.toAlexandrovDiscrete + AlexandrovDiscrete.locallyPathConnectedSpace"),
    ("locally-connected-zero-dimensional-implies-locally-path-connected", ["LC", "ZD"], "LPC",
     "new, easy-medium: components are open, clopen and zero-dimensional, hence indiscrete"),
]
NEW_VS_PIBASE = {"connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected",
                 "locally-connected-zero-dimensional-implies-locally-path-connected"}


def holds(c, r):
    _, hyps, concl, _ = c
    return not all(r[IX[h]] for h in hyps) or bool(r[IX[concl]])


def consistent(r, clauses=CLAUSES):
    return all(holds(c, r) for c in clauses)


def s(r):
    return "".join(map(str, r))


def parse(t):
    return tuple(int(ch) for ch in t)


def meet(rows, n=10):
    m = (1,) * n
    for r in rows:
        m = tuple(a & b for a, b in zip(m, r))
    return m


ROWS = [r for r in itertools.product((0, 1), repeat=10) if consistent(r)]
TOP = (1,) * 10

# base library: index, row, space, status
BASE = [
    (0, "1111111111", "one-point-space", "existing"),
    (1, "0011111111", "discrete-naturals", "existing"),
    (2, "0000111111", "rationals", "existing"),
    (3, "0000110111", "mysior-space", "existing"),
    (4, "0000100111", "non-urysohn-space", "existing"),
    (5, "0000100110", "two-limit-sequence", "new"),
    (6, "1010000111", "lexicographic-square", "existing"),
    (7, "1100000111", "comb-space", "new"),
    (8, "1110000111", "lexicographic-square-cone", "new"),
    (9, "1111000100", "sierpinski-space", "existing"),
    (10, "1111000110", "cofinite-reals", "new"),
    (11, "1111000111", "unit-interval", "new"),
    (12, "1111001000", "indiscrete-pair", "existing"),
]

# rows on the ten properties of every space (existing grid rows on T0 T1 T2 from `content grid`)
SPACES = {
    "arens-fort-space": "0000111111", "baire-space": "0000111111", "cofinite-naturals": "1010000110",
    "discrete-naturals": "0011111111", "discrete-reals": "0011111111", "double-arrow": "0000111111",
    "franklin-rajagopalan-plus-compactification": "0000111111", "franklin-rajagopalan-power": "0000111111",
    "franklin-rajagopalan-power-plus-compactification": "0000111111",
    "franklin-rajagopalan-space": "0000111111", "indiscrete-pair": "1111001000",
    "k-topology": "1000000111", "lexicographic-square": "1010000111", "mysior-space": "0000110111",
    "non-urysohn-space": "0000100111", "omega-one": "0000111111",
    "omega-one-open-extension": "1111000100", "omega-one-power": "0000111111",
    "omega-one-power-open-extension": "1111000100", "one-point-space": "1111111111",
    "rational-sequence-compactification": "0000111111", "rational-sequence-topology": "0000111111",
    "rationals": "0000111111", "sierpinski-space": "1111000100", "sorgenfrey-line": "0000111111",
    "sorgenfrey-plane": "0000111111", "stone-cech-naturals": "0000111111",
    # new
    "unit-interval": "1111000111", "comb-space": "1100000111", "cofinite-reals": "1111000110",
    "two-limit-sequence": "0000100110", "lexicographic-square-cone": "1110000111",
    # optional famous spaces
    "topologists-sine-curve": "1000000111", "cantor-set": "0000111111", "reals": "1111000111",
    "long-line": "1111000111", "extended-long-ray": "1010000111", "long-circle": "1110000111",
    "warsaw-circle": "1100000111", "knaster-kuratowski-fan": "1000000111",
    "punctured-knaster-kuratowski-fan": "0000100111", "erdos-space": "0000110111",
    "golomb-space": "1000000111",
}

PIBASE_EXTRA = {"0010001000", "1000001000", "1010001000", "1100001000", "1110001000"}


def main() -> None:
    assert len(ROWS) == 41, len(ROWS)
    R = set(ROWS)
    assert all(tuple(a & b for a, b in zip(x, y)) in R for x in R for y in R), "not AND-closed"
    base_rows = {parse(b[1]) for b in BASE}
    # meet-irreducibles
    mi = set()
    for r in ROWS:
        above = [t for t in ROWS if t != r and all(a <= b for a, b in zip(r, t))]
        if not above or meet(above) != r:
            mi.add(r)
    assert mi - {TOP} == base_rows - {TOP}, sorted(map(s, mi ^ base_rows))
    for name, row in SPACES.items():
        assert consistent(parse(row)), name
    for b in BASE:
        assert SPACES[b[2]] == b[1], b
    # irredundancy
    for c in CLAUSES:
        others = [d for d in CLAUSES if d is not c]
        extra = [r for r in itertools.product((0, 1), repeat=10) if consistent(r, others) and not holds(c, r)]
        assert extra, f"{c[0]} is redundant"
    # rows pi-Base allows and the two new theorems refute
    # pi-Base's projection (enumerate --properties P36,P37,P41,P42,P47,P48,P50,P1,P2,P3): our
    # clauses without the two new ones, plus its clause LC & TD => LPC (T000108 etc.), which our
    # basis gets from LC & ZD => LPC
    old = [c for c in CLAUSES if c[0] not in NEW_VS_PIBASE] + [("pibase", ["LC", "TD"], "LPC", "")]
    old_rows = {s(r) for r in itertools.product((0, 1), repeat=10) if consistent(r, old)}
    assert old_rows - {s(r) for r in ROWS} == PIBASE_EXTRA, sorted(old_rows - {s(r) for r in ROWS})
    # witnesses
    with open(HERE / "rows.csv", "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["row"] + NAMES + ["class", "witness (product of base spaces)", "base row"])
        for r in sorted(ROWS):
            if r == TOP:
                expr = "one-point-space"
            else:
                above = [b for b in BASE if b[0] != 0 and all(a <= c for a, c in zip(r, parse(b[1])))]
                assert meet(parse(b[1]) for b in above) == r
                expr = " × ".join(b[2] for b in above)
            cls = {(0, 0): "disconnected", (1, 0): "connected, not path connected",
                   (1, 1): "path connected"}[(r[0], r[1])]
            w.writerow([s(r)] + list(r) + [cls, expr, "yes" if r in base_rows else ""])
    with open(HERE / "base_spaces.csv", "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["index", "row"] + NAMES + ["space", "status"])
        for i, row, name, st in BASE:
            w.writerow([i, row] + list(parse(row)) + [name, st])
    with open(HERE / "theory.csv", "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["key", "hypotheses", "conclusion", "in pi-Base projection", "Lean"])
        for key, hyps, concl, how in CLAUSES:
            w.writerow([key, " & ".join(hyps), concl, "no (new)" if key in NEW_VS_PIBASE else "yes", how])
    counts = {}
    for r in ROWS:
        counts[(r[0], r[1])] = counts.get((r[0], r[1]), 0) + 1
    print(f"{len(ROWS)} consistent rows; classes (C,PC): {counts}; base rows {len(base_rows) - 1} + top")
    print("pi-Base projection additionally allows:", sorted(PIBASE_EXTRA))
    print("all checks passed")


if __name__ == "__main__":
    main()
