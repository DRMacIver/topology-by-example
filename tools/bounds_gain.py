"""What would a result be worth on the combinatorial bounds? Exact and sampled gain estimates.

Usage (needs Python 3.13 with ``pyganak``; ``rank`` and ``free`` also need ``pycmsgen`` and ``numpy``)::

    R="uv run --no-project --python 3.13 --with pyganak --with python-sat --with pyyaml \\
       --with jinja2 --with markdown --with latex2mathml --with pycmsgen --with numpy"
    PYTHONPATH=src $R python tools/bounds_gain.py implication "compact & t2 -> normal" "...more"
    PYTHONPATH=src $R python tools/bounds_gain.py values closed-long-ray:finitely-generated-homology=true
    PYTHONPATH=src $R python tools/bounds_gain.py sum-rule rothberger:AND polish:AND
    PYTHONPATH=src $R python tools/bounds_gain.py rank --samples 1500 --top 100 [--json OUT]
    PYTHONPATH=src $R python tools/bounds_gain.py free --samples 400 [--top 40]

All scores are on the ``all`` scope that row awards use (every property), in effective bits
(``remaining_bits`` of :class:`topology_by_example.scoring.ScopeBounds`); multiply by
``scoring.POINTS_PER_BIT`` for points.

* ``implication``: for each proposed Lean-style implication (hypothesis literals, ``~`` for
  negation, joined by ``&``; ``->``; one conclusion literal), whether the theory already implies
  it, the recorded ZFC spaces that refute it (if any: then it is false), and the exact drop of the
  upper bound if it were added (half from ``U_ZFC``, half from ``U_cons``). About 15 s each.
* ``values``: the exact rise of the sum-semilattice lower bound if the given space values were
  recorded (``space:property=true|false``, several allowed). About 15 s.
* ``sum-rule``: the exact rise of that bound if a property were proved to transfer through binary
  disjoint sums as ``AND`` (``p(X ⊕ Y) ↔ p(X) ∧ p(Y)``) or ``OR``. About 15 s each.
* ``rank``: samples models of the ZFC theory (CMSGen, near-uniform) and lists pairs of literals
  that no recorded ZFC space realises together, by sampled frequency, with the approximate upper
  bound gain ``-log2(1 - freq)`` of a theorem forbidding the pair, and ``tested``: how many
  recorded ZFC spaces settle one literal and have the other (evidence the forbidding implication
  is true). Most high-frequency pairs are only gaps in the recorded values; the list is a triage
  queue, not a list of theorems.
* ``free``: per property, the fraction of sampled models in which it can be flipped without
  violating a theorem. High values mark properties the theory barely constrains.

Gains do not add exactly: run several results together in one ``implication`` or ``values`` call
to get their joint gain (``--joint``).
"""

from __future__ import annotations

import argparse
import json
import math
import sys
from collections import defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))

from topology_by_example.content import load_content  # noqa: E402
from topology_by_example.profile_dag import (  # noqa: E402
    OperatorEngine,
    exact_sum_semilattice_count,
    extract_theory_cnf,
    precompute_space_rows,
)
from topology_by_example.scoring import POINTS_PER_BIT, load_bounds_history  # noqa: E402

SNAPSHOTS = Path("data/bounds-history/snapshots.yaml")


def _lit(th, text: str) -> int:
    text = text.strip()
    neg = text.startswith("~")
    p = text.lstrip("~").strip()
    if p not in th.var:
        raise SystemExit(f"unknown property {p!r}")
    return -th.var[p] if neg else th.var[p]


def _parse_implication(th, text: str) -> tuple[int, ...]:
    if "->" not in text:
        raise SystemExit(f"expected 'A & B -> C', got {text!r}")
    lhs, rhs = text.split("->", 1)
    hyps = [_lit(th, h) for h in lhs.split("&") if h.strip()]
    return tuple([-h for h in hyps] + [_lit(th, rhs)])


def _upper_bits(th, extra) -> float:
    uz, _ = th.count_zfc(None, extra_clauses=extra)
    uc, _ = th.count_all_conditional_union(None, extra_clauses=extra)
    return 0.5 * math.log2(max(1, uz)) + 0.5 * math.log2(max(1, min(uc, uz)))


def cmd_implication(args) -> int:
    from pysat.solvers import Solver

    c = load_content()
    th = extract_theory_cnf(c)
    rows = precompute_space_rows(c)
    clauses = [(_parse_implication(th, t), t) for t in args.implications]
    base = _upper_bits(th, [])
    print(f"upper bound now {base:.4f} bits; {POINTS_PER_BIT:,} points per bit")
    with Solver(name="g4", bootstrap_with=[list(cl) for cl in th.zfc_clauses]) as s:
        for cl, text in clauses:
            implied = not s.solve(assumptions=[-l for l in cl])
            refuters = [
                sid for sid, is_zfc, vals in rows
                if is_zfc and all(
                    th.all_props[abs(l) - 1] in vals and vals[th.all_props[abs(l) - 1]] != (l > 0)
                    for l in cl
                )
            ]
            if implied:
                print(f"  {text}: already implied (0 bits)")
                continue
            if refuters:
                print(f"  {text}: FALSE, refuted by {', '.join(refuters[:5])}")
                continue
            if args.joint:
                continue
            g = base - _upper_bits(th, [cl])
            print(f"  {text}: +{g:.4f} bits (~{int(g * POINTS_PER_BIT):,} points)", flush=True)
    if args.joint:
        g = base - _upper_bits(th, [cl for cl, _ in clauses])
        print(f"  joint: +{g:.4f} bits (~{int(g * POINTS_PER_BIT):,} points)")
    return 0


def _previous_keep() -> list[list[str]]:
    hist = load_bounds_history(SNAPSHOTS)
    for snap in reversed(hist):
        if snap.all_props is not None and snap.all_props.semilattice_keep is not None:
            return [list(snap.all_props.semilattice_keep)]
    return []


def _semilattice(eng, props, rows, keeps, extra_ao=()):
    if not extra_ao:
        return exact_sum_semilattice_count(eng, props, rows, extra_keep_sets=keeps)
    import inspect

    import topology_by_example.profile_dag as PD

    src = inspect.getsource(PD.exact_sum_semilattice_count)
    marker = "    if not ao_props:\n        return 0, {}"
    src = src.replace(
        marker,
        "    for _p, _r in EXTRA_AO:\n        if _p not in ao_props:\n"
        "            ao_props.append(_p)\n            ao_rules.append(_r)\n" + marker,
        1,
    )
    ns = dict(vars(PD))
    ns["EXTRA_AO"] = list(extra_ao)
    exec(src, ns)  # a copy of the counter that treats the extra properties as AND/OR columns
    return ns["exact_sum_semilattice_count"](eng, props, rows, extra_keep_sets=keeps)


def cmd_values(args) -> int:
    c = load_content()
    th = extract_theory_cnf(c)
    rows = precompute_space_rows(c)
    props = tuple(sorted(c.properties))
    index = {sid: i for i, (sid, _z, _v) in enumerate(rows)}
    new_rows = list(rows)
    for item in args.values:
        try:
            sid, rest = item.split(":", 1)
            p, v = rest.split("=", 1)
        except ValueError:
            raise SystemExit(f"expected space:property=true|false, got {item!r}")
        if sid not in index or p not in c.properties or v not in ("true", "false"):
            raise SystemExit(f"bad value {item!r}")
        i = index[sid]
        s_id, z, vals = new_rows[i]
        new_rows[i] = (s_id, z, {**vals, p: v == "true"})
    keeps = _previous_keep()
    with OperatorEngine(c, th) as eng:
        n0, info = exact_sum_semilattice_count(eng, props, rows, extra_keep_sets=keeps)
        keeps = keeps + [info.get("best_keep", [])]
        n1, _ = exact_sum_semilattice_count(eng, props, new_rows, extra_keep_sets=keeps)
    g = math.log2(n1) - math.log2(n0)
    print(f"sum-semilattice lower bound {math.log2(n0):.4f} -> {math.log2(n1):.4f} bits: "
          f"+{g:.4f} (~{int(g * POINTS_PER_BIT):,} points)")
    return 0


def cmd_sum_rule(args) -> int:
    c = load_content()
    th = extract_theory_cnf(c)
    rows = precompute_space_rows(c)
    props = tuple(sorted(c.properties))
    keeps = _previous_keep()
    with OperatorEngine(c, th) as eng:
        n0, info = exact_sum_semilattice_count(eng, props, rows, extra_keep_sets=keeps)
        keeps = keeps + [info.get("best_keep", [])]
        print(f"sum-semilattice lower bound now {math.log2(n0):.4f} bits")
        for item in args.rules:
            p, _, rule = item.partition(":")
            if p not in c.properties or rule not in ("AND", "OR"):
                raise SystemExit(f"expected property:AND|OR, got {item!r}")
            n1, _ = _semilattice(eng, props, rows, keeps, extra_ao=[(p, rule)])
            g = math.log2(n1) - math.log2(n0)
            print(f"  {p} {rule}: +{g:.4f} bits (~{int(g * POINTS_PER_BIT):,} points)", flush=True)
    return 0


def _samples(th, n: int, seed: int):
    import pycmsgen

    out = []
    for k in range(n):
        s = pycmsgen.Solver(seed=seed + k)
        for cl in th.zfc_clauses:
            s.add_clause(list(cl))
        ok, model = s.solve()
        if ok:
            out.append(model)
    return out


def cmd_rank(args) -> int:
    import numpy as np

    c = load_content()
    th = extract_theory_cnf(c)
    rows = precompute_space_rows(c)
    P, n = th.all_props, len(th.all_props)
    models = _samples(th, args.samples, args.seed)
    M = np.zeros((len(models), 2 * n), dtype=np.float32)
    for k, m in enumerate(models):
        v = np.array([m[i] > 0 for i in range(1, n + 1)])
        M[k, :n], M[k, n:] = v, ~v
    co = (M.T @ M) / len(models)
    have = np.zeros((2 * n, 2 * n), dtype=bool)   # some ZFC space realises both literals
    known = np.zeros((2 * n, 2 * n), dtype=np.int32)  # spaces with literal i and variable of j settled
    for _sid, is_zfc, vals in rows:
        if not is_zfc:
            continue
        lit_on = np.zeros(2 * n, dtype=bool)
        var_known = np.zeros(2 * n, dtype=bool)
        for i, p in enumerate(P):
            if p in vals:
                lit_on[i if vals[p] else i + n] = True
                var_known[i] = var_known[i + n] = True
        on = np.nonzero(lit_on)[0]
        have[np.ix_(on, on)] = True
        known[np.ix_(on, np.nonzero(var_known)[0])] += 1

    def name(i: int) -> str:
        return P[i % n] if i < n else "~" + P[i % n]

    def neg(i: int) -> str:
        return "~" + P[i % n] if i < n else P[i % n]

    out = []
    for i in range(2 * n):
        for j in range(i + 1, 2 * n):
            if j == i + n or have[i, j] or co[i, j] < args.min_freq:
                continue
            f = float(co[i, j])
            out.append({
                "forbid": [name(i), name(j)],
                "theorem": f"{name(i)} -> {neg(j)}",
                "freq": round(f, 4),
                "approx_gain_bits": round(-math.log2(1 - f), 4),
                "tested": int(known[i, j] + known[j, i]),
            })
    out.sort(key=lambda d: -d["freq"])
    out = out[: args.top]
    if args.json:
        Path(args.json).write_text(json.dumps(out, indent=1), encoding="utf-8")
    for d in out:
        print(f"{d['approx_gain_bits']:.3f} bits  tested={d['tested']:4d}  {d['theorem']}")
    return 0


def cmd_free(args) -> int:
    c = load_content()
    th = extract_theory_cnf(c)
    P, n = th.all_props, len(th.all_props)
    occ = defaultdict(list)
    for cl in th.zfc_clauses:
        for lit in cl:
            occ[abs(lit)].append(cl)
    models = _samples(th, args.samples, args.seed)
    free = [0] * (n + 1)
    for m in models:
        def val(lit: int) -> bool:
            return (m[abs(lit)] > 0) == (lit > 0)

        for v in range(1, n + 1):
            if all(any(val(lit) != (abs(lit) == v) for lit in cl) for cl in occ[v]):
                free[v] += 1
    res = sorted(((free[v] / len(models), P[v - 1], len(occ[v])) for v in range(1, n + 1)), reverse=True)
    for f, p, k in res[: args.top]:
        print(f"{f:.2f}  theorems={k:4d}  {p}")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    sub = ap.add_subparsers(dest="cmd", required=True)
    a = sub.add_parser("implication")
    a.add_argument("implications", nargs="+")
    a.add_argument("--joint", action="store_true", help="report only the joint gain of all of them")
    a.set_defaults(func=cmd_implication)
    a = sub.add_parser("values")
    a.add_argument("values", nargs="+")
    a.set_defaults(func=cmd_values)
    a = sub.add_parser("sum-rule")
    a.add_argument("rules", nargs="+")
    a.set_defaults(func=cmd_sum_rule)
    a = sub.add_parser("rank")
    a.add_argument("--samples", type=int, default=1500)
    a.add_argument("--seed", type=int, default=1)
    a.add_argument("--top", type=int, default=100)
    a.add_argument("--min-freq", type=float, default=0.02)
    a.add_argument("--json")
    a.set_defaults(func=cmd_rank)
    a = sub.add_parser("free")
    a.add_argument("--samples", type=int, default=400)
    a.add_argument("--seed", type=int, default=1000)
    a.add_argument("--top", type=int, default=40)
    a.set_defaults(func=cmd_free)
    args = ap.parse_args()
    return args.func(args)


if __name__ == "__main__":
    raise SystemExit(main())
