"""Spike: sample random rows of the property theory and list their minimal unwitnessed parts.

    uv run python work/sat-sampling/sample.py cache          # derive every space's row (slow, once)
    uv run python work/sat-sampling/sample.py sample -n 20 --seed 1 -o work/sat-sampling/pilot

The theory: Lean-status ZFC implication theorems of content/ (as frontier.Theory), plus the open
problems' combinations as forbidden clauses, plus the ledger (work/sat-sampling/ledger.jsonl):
informal theorems and attempts-that-failed are forbidden clauses, found spaces are extra witnesses.
"""
from __future__ import annotations

import argparse
import itertools
import json
import pickle
import random
import sys
from collections import Counter
from pathlib import Path

import pycmsgen

from topology_by_example.content import axiom_closure, induced_implications, load_content, space_row
from topology_by_example.frontier import _good

HERE = Path(__file__).parent
CACHE = HERE / "rows.pickle"
LEDGER = HERE / "ledger.jsonl"
MIN_STATUS = "lean"


def build_cache():
    c = load_content()
    rows = {}
    for i, sid in enumerate(c.spaces):
        try:
            r = space_row(c, sid)
        except Exception as e:  # noqa: BLE001
            print("skip", sid, e, file=sys.stderr)
            continue
        if r.contradictions:
            continue
        rows[sid] = {p: d.value for p, d in r.derivations.items() if _good(d.status, MIN_STATUS)}
        if i % 100 == 0:
            print(i, sid, file=sys.stderr)
    pickle.dump(rows, CACHE.open("wb"))
    print(len(rows), "rows")


def groups_of(c):
    g = {}
    for sl in c.slices.values():
        for p in sl.properties:
            g.setdefault(p, sl.id)
    for pg in c.property_groups:
        for p in pg.properties:
            g[p] = pg.diagram or pg.id if hasattr(pg, "diagram") else pg.id
    return g


def ledger():
    out = []
    if LEDGER.exists():
        for line in LEDGER.read_text().splitlines():
            if line.strip():
                out.append(json.loads(line))
    return out


class Setup:
    def __init__(self):
        self.c = c = load_content()
        self.rows = pickle.load(CACHE.open("rb"))
        led = ledger()
        for e in led:
            if e["kind"] == "space":
                self.rows["ledger:" + e["id"]] = dict(e["literals"])
        seen_t, seen_f = set(), set()
        for r in self.rows.values():
            for p, v in r.items():
                (seen_t if v else seen_f).add(p)
        self.props = [p for p in c.properties if p in seen_t and p in seen_f]
        self.dropped = [p for p in c.properties if p not in self.props]
        # variables: every property and condition
        self.var = {}
        self.clauses = []
        axioms = axiom_closure(c, ())
        for t in list(c.theorems.values()) + induced_implications(c, axioms):
            if t.kind != "implication" or not _good(t.status, MIN_STATUS) or not set(t.axioms) <= axioms:
                continue
            lits = [self.lit(p, v) for p, v in t.implication_clause()]
            lits += [-self.v("?" + cid) for _r, cid in t.conditions]
            self.clauses.append(lits)
        for cond in c.conditions.values():
            for p, v in cond.implied_by:
                if p in c.properties:
                    self.clauses.append([-self.lit(p, v), self.v("?" + cond.id)])
        self.n_theory = len(self.clauses)
        self.n_open = 0
        for pr in c.open_problems.values():
            if pr.status == "open":
                for comb in pr.combinations:
                    self.clauses.append([-self.lit(p, v) for p, v in comb])
                    self.n_open += 1
        self.n_ledger = 0
        for e in led:
            if e["kind"] in ("theorem", "open"):
                self.clauses.append([-self.lit(p, v) for p, v in e["literals"].items()])
                self.n_ledger += 1
        # literal -> bitmask of spaces having it
        self.sids = list(self.rows)
        self.W = {}
        for p in self.props:
            for v in (True, False):
                m = 0
                for i, sid in enumerate(self.sids):
                    if self.rows[sid].get(p) is v:
                        m |= 1 << i
                self.W[(p, v)] = m
        self.group = groups_of(c)

    def v(self, name):
        if name not in self.var:
            self.var[name] = len(self.var) + 1
        return self.var[name]

    def lit(self, p, v):
        x = self.v(p)
        return x if v else -x

    def sample(self, seed):
        s = pycmsgen.Solver(seed=seed)
        for p in self.c.properties:
            self.v(p)
        for cl in self.clauses:
            s.add_clause(cl)
        ok, model = s.solve()
        if not ok:
            raise SystemExit("theory unsatisfiable")
        return {p: bool(model[self.var[p]]) for p in self.props}

    def minimal_unwitnessed(self, row, max_size=3):
        lits = [(p, row[p]) for p in self.props]
        W = [self.W[l] for l in lits]
        n = len(lits)
        out = []
        full = -1
        for l, w in zip(lits, W):
            full &= w
        witnessed_row = full != 0
        bad2 = set()
        for i in range(n):
            wi = W[i]
            for j in range(i + 1, n):
                if not wi & W[j]:
                    bad2.add((i, j))
                    out.append((i, j))
        if max_size >= 3:
            ok = [[(i, j) not in bad2 for j in range(n)] for i in range(n)]
            for i in range(n):
                for j in range(i + 1, n):
                    if not ok[i][j]:
                        continue
                    wij = W[i] & W[j]
                    oi, oj = ok[i], ok[j]
                    for k in range(j + 1, n):
                        if oi[k] and oj[k] and not wij & W[k]:
                            out.append((i, j, k))
        return witnessed_row, [tuple(lits[i] for i in t) for t in out]

    def describe(self, comb):
        """Score and context for a combination."""
        sup = [bin(self.W[l]).count("1") for l in comb]
        grp = {self.group.get(p, "other:" + p) for p, _ in comb}
        # near misses: spaces with all literals but one, the last being unknown (a data gap)
        gaps = []
        for i, (p, v) in enumerate(comb):
            m = -1
            for j, l in enumerate(comb):
                if j != i:
                    m &= self.W[l]
            m &= ~(self.W[(p, True)] | self.W[(p, False)])
            m &= (1 << len(self.sids)) - 1
            if m:
                ids = [self.sids[b] for b in range(len(self.sids)) if m >> b & 1]
                gaps.append({"unknown": p, "count": len(ids), "spaces": ids[:8]})
        return {
            "literals": [[p, v] for p, v in comb],
            "text": ", ".join(("" if v else "not ") + p for p, v in comb),
            "size": len(comb),
            "groups": len(grp),
            "min_support": min(sup),
            "supports": sup,
            "gap_spaces": sum(g["count"] for g in gaps),
            "gaps": gaps,
        }


def query(args):
    from pysat.solvers import Solver
    S = Setup()
    comb = []
    for x in args:
        v = not x.startswith("not-")
        p = x.removeprefix("not-")
        if p not in S.c.properties:
            raise SystemExit(f"unknown property {p}")
        comb.append((p, v))
    sol = Solver(name="g4", bootstrap_with=S.clauses)
    print("consistent with recorded theorems, open problems and ledger:",
          sol.solve(assumptions=[S.lit(p, v) for p, v in comb]))
    def spaces(m):
        return [S.sids[b] for b in range(len(S.sids)) if m >> b & 1]
    mask = (1 << len(S.sids)) - 1
    def W(l):
        return S.W.get(l, 0)
    full = mask
    for l in comb:
        full &= W(l)
    print("spaces with all literals:", spaces(full)[:20])
    for i, (p, v) in enumerate(comb):
        m = mask
        for j, l in enumerate(comb):
            if j != i:
                m &= W(l)
        opp, unk = m & W((p, not v)), m & ~(W((p, True)) | W((p, False)))
        print(f"\n{'' if v else 'not '}{p}: {bin(W((p, v))).count('1')} spaces have it")
        print(f"  the other literals hold in {bin(m).count('1')} spaces; of those,",
              f"{bin(opp).count('1')} have the opposite value, {bin(unk).count('1')} unknown")
        print("  opposite:", ", ".join(spaces(opp)[:15]))
        print("  unknown:", ", ".join(spaces(unk)[:15]))


def score(d, freq):
    # Theorem candidates first: the data agrees with "impossible" (few spaces where one more
    # value would witness it, relative to how well populated the literals are), then support.
    ratio = d["gap_spaces"] / (d["gap_spaces"] + d["min_support"])
    return (round(ratio, 2), -d["min_support"], d["size"], -freq, d["text"])


def main():
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)
    sub.add_parser("cache")
    sp = sub.add_parser("sample")
    sp.add_argument("-n", type=int, default=20)
    sp.add_argument("--seed", type=int, default=1)
    sp.add_argument("--max-size", type=int, default=3)
    sp.add_argument("-o", default=str(HERE / "pilot"))
    q = sub.add_parser("query", help="literals like compact not-t2: supports and nearest spaces")
    q.add_argument("lits", nargs="+")
    a = ap.parse_args()
    if a.cmd == "cache":
        return build_cache()
    if a.cmd == "query":
        return query(a.lits)
    S = Setup()
    rng = random.Random(a.seed)
    rows = []
    freq = Counter()
    for i in range(a.n):
        row = S.sample(rng.randrange(1 << 30))
        wit, mins = S.minimal_unwitnessed(row, a.max_size)
        for m in mins:
            freq[m] += 1
        rows.append({"row": row, "witnessed": wit, "minimal": mins})
        print(f"row {i}: true={sum(row.values())}/{len(row)} witnessed={wit} "
              f"pairs={sum(len(m) == 2 for m in mins)} triples={sum(len(m) == 3 for m in mins)}", file=sys.stderr)
    desc = {m: S.describe(m) for m in freq}
    ranked = sorted(freq, key=lambda m: score(desc[m], freq[m]))
    out = Path(a.o)
    out.mkdir(parents=True, exist_ok=True)
    json.dump({
        "properties": S.props, "dropped": S.dropped,
        "clauses": {"theory": S.n_theory, "open": S.n_open, "ledger": S.n_ledger},
        "rows": [{"true": [p for p, v in r["row"].items() if v], "witnessed": r["witnessed"],
                  "pairs": sum(len(m) == 2 for m in r["minimal"]),
                  "triples": sum(len(m) == 3 for m in r["minimal"])} for r in rows],
        "ranked": [dict(desc[m], rows=freq[m]) for m in ranked],
    }, (out / "report.json").open("w"), indent=1)
    with (out / "report.md").open("w") as f:
        f.write(f"# Sampled rows: {a.n} (seed {a.seed})\n\n")
        f.write(f"{len(S.props)} properties ({len(S.dropped)} dropped: not seen both ways); "
                f"{len(S.sids)} spaces; clauses: {S.n_theory} theory, {S.n_open} open, {S.n_ledger} ledger.\n\n")
        f.write("| row | true | witnessed | unwitnessed pairs | minimal triples |\n|---|---|---|---|---|\n")
        for i, r in enumerate(rows):
            f.write(f"| {i} | {sum(r['row'].values())} | {r['witnessed']} | "
                    f"{sum(len(m) == 2 for m in r['minimal'])} | {sum(len(m) == 3 for m in r['minimal'])} |\n")
        f.write(f"\nDistinct minimal unwitnessed combinations: {len(freq)} "
                f"({sum(len(m) == 2 for m in freq)} pairs, {sum(len(m) == 3 for m in freq)} triples).\n\n")
        f.write("## Top ranked\n\n| # | combination | rows | supports | gap spaces |\n|---|---|---|---|---|\n")
        for k, m in enumerate(ranked[:150]):
            d = desc[m]
            f.write(f"| {k} | {d['text']} | {freq[m]} | {d['supports']} | {d['gap_spaces']} |\n")
    print("wrote", out)


if __name__ == "__main__":
    main()
