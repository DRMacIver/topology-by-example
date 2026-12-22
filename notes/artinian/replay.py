"""Audit the Artinian search on the full property alphabet."""

from __future__ import annotations

import argparse
import json
from collections import Counter, defaultdict
from functools import cache
from hashlib import sha256
from pathlib import Path

from pysat.solvers import Solver

from topology_by_example.content import consistency_covered, load_content, parse_literal
from topology_by_example.finite_profiles import COORDINATES
from topology_by_example.profile_clauses import irredundant_prefix
from topology_by_example.profile_dag import (
    OperatorEngine, TheoryCNF, extract_theory_cnf, precompute_space_rows,
)

import finite

HERE = Path(__file__).resolve().parent
START = "37b6da041b75f9dd77461b9b5ca03848955ac97c"
BASE_HASH = "78ba45d02edf24c629d1fd980866f4ea69bfd45d9af72bd8379e9459e4d8d4fe"


def count(n, clauses):
    """Count full assignments by splitting on a frequent variable and caching residuals."""
    @cache
    def split(formula):
        if not formula:
            return 1
        var = Counter(abs(lit) for clause in formula for lit in clause)
        pivot = var.most_common(1)[0][0]
        return branch(formula, {pivot}, len(var)) + branch(formula, {-pivot}, len(var))

    def branch(formula, units, remaining):
        while units:
            if any(-v in units for v in units):
                return 0
            reduced = set()
            for clause in formula:
                if not units.isdisjoint(clause):
                    continue
                result = tuple(x for x in clause if -x not in units)
                if not result:
                    return 0
                reduced.add(result)
            remaining -= len(units)
            formula = frozenset(reduced)
            units = {c[0] for c in formula if len(c) == 1}
        free = remaining - len({abs(x) for c in formula for x in c})
        return split(formula) << free

    f = frozenset(tuple(c) for c in clauses)
    if () in f:
        return 0
    return branch(f, {c[0] for c in f if len(c) == 1}, n)


def first_counterexample(clauses, targets):
    """Return a failed implication, or None if every target follows."""
    with Solver(name="g4", bootstrap_with=clauses) as solver:
        for clause in targets:
            if solver.solve(assumptions=[-v for v in clause]):
                return clause
    return None


def frozen(th):
    data = (HERE / "baseline.cnf").read_bytes()
    assert sha256(data).hexdigest() == BASE_HASH
    clauses = tuple(tuple(th.lit(*parse_literal(t)) for t in line.split())
                    for line in data.decode().splitlines())
    assert {abs(v) for clause in clauses for v in clause} == set(range(1, th.nvars + 1))
    out = TheoryCNF(th.all_props, th.var, clauses, {})
    assert out.nvars == 312
    assert out.count_zfc()[0] == count(312, clauses) == 146_618_411
    assert out.count_zfc(ambient=["finite"])[0] == 30_857
    return out


def verify_search(th, initial, *, at_start=False):
    """Check the inclusion exactly. Matching counts alone would not establish it."""
    now = (*th.ambient_units(["artinian"]), *th.zfc_clauses)
    failure = first_counterexample(now, initial.zfc_clauses)
    assert failure is None, failure
    if at_start:
        failure = first_counterexample(initial.zfc_clauses, now)
        assert failure is None, failure
    n = count(th.nvars, irredundant_prefix(now))
    assert n == th.count_zfc(ambient=["artinian"])[0]
    return n


def finite_facts(th, table=None, *, refine=False, proofs=False):
    """Group completions by the 32 properties of the checked finite T₀ theorem."""
    formula = (*th.ambient_units(["artinian", "finite", "t0"]), *th.zfc_clauses)
    words = defaultdict(list)
    with Solver(name="g4", bootstrap_with=formula) as solver:
        for model in solver.enum_models():
            assert len(model) == th.nvars
            values = {th.all_props[abs(v) - 1]: v > 0 for v in model}
            values["size-one"] = values["subsingleton"] and not values["empty-space-property"]
            word = sum(1 << i for i, p in enumerate(COORDINATES) if values[p])
            words[word].append(frozenset(model))
    assert len(words) == 2260
    assert sum(map(len, words.values())) == th.count_zfc(ambient=["artinian", "finite", "t0"])[0]
    if table:
        exported = {}
        for line in Path(table).read_text().splitlines():
            record = json.loads(line)
            word = int(record["word"])
            assert word not in exported and record["bits"] == f"{word:032b}"[::-1]
            assert record["declaration"] == f"TopologyByExample.FinitePoset.Catalogue.row{word}"
            exported[word] = record["declaration"]
        assert words.keys() == exported.keys()
    # For each word some witness exists. Use only the signs shared by ALL completions.
    facts = {f"finite-{word}": frozenset.intersection(*rows) for word, rows in words.items()}
    if refine:
        ext = finite.extensions(words)
        if proofs:
            finite.check(ext)
        for (v, cut, stab), (rule, w) in ext.items():
            assert w in words
            signs = {th.lit("has-cut-point", cut), th.lit("nontrivial-point-stabilizers", stab)}
            matches = [m for m in words[v] if signs <= m]
            assert matches, (rule, w, v, cut, stab)
            label = f"{rule}({w},{v},{int(cut)},{int(stab)})"
            facts[label] = frozenset.intersection(*matches)
    return facts


def backbone(solver, facts):
    """Compute all consequences in the original 312 variables."""
    assumptions = sorted(facts)
    assert solver.solve(assumptions=assumptions)
    model = solver.get_model()
    return frozenset(v for v in model if v in facts
                     or not solver.solve(assumptions=[*assumptions, -v]))


def seeds(c, th, table, *, refine, proofs):
    facts = {}
    with Solver(name="g4", bootstrap_with=th.zfc_clauses) as solver:
        for sid, zfc, values in precompute_space_rows(c):
            if not zfc or values.get("artinian") is False:
                continue
            row = {th.lit(p, v) for p, v in values.items() if p in th.var}
            closed = backbone(solver, row)
            if th.var["artinian"] in closed:
                facts[sid] = closed
    facts.update(finite_facts(th, table, refine=refine, proofs=proofs))
    return facts


def full_rows(th, facts):
    witnesses = {}
    with Solver(name="g4", bootstrap_with=th.zfc_clauses) as solver:
        for expr, row in facts.items():
            if len(row) == th.nvars and th.var["artinian"] in row:
                assert solver.solve(assumptions=sorted(row)), expr
                witnesses.setdefault(row, expr)
    return witnesses


def packed(row):
    return sum(1 << (v - 1) for v in row if v > 0)


def original_seeds(initial, facts):
    """All complete baseline named inputs and uniquely extended finite table entries."""
    before = finite_facts(initial)
    for line in (HERE / "prior.txt").read_text().splitlines():
        name, bits = line.split()
        row = facts[name]
        assert len(row) == 312 and f"{packed(row):078x}" == bits
        before[name] = row
    witnesses = full_rows(initial, before)
    assert len(witnesses) == 518
    return witnesses


def compose(c, th, facts):
    """Only total operators with formal carriers and checked transfer laws are used."""
    products = [
        "indiscrete-double", "indiscrete-countable-prod", "indiscrete-continuum-prod",
        "indiscrete-power-prod", "indiscrete-super-prod", "closed-extension", "open-extension",
    ]
    variants = [(op, None) for op in products]
    variants += [("sum", sid) for sid in [
        "one-point-space", "sierpinski-space", "indiscrete-pair",
        "right-order-reverse-naturals", "left-ray-omega-one",
    ]]
    out = {}
    inputs = {key: {th.all_props[abs(v) - 1]: v > 0 for v in row}
              for key, row in facts.items()}
    with OperatorEngine(c, th, only={op for op, _ in variants}) as engine:
        for op, right in variants:
            assert c.operators[op].lean and not c.operators[op].stub
            assert engine.operators[op].arity == (2 if right else 1)
            arg2 = inputs[right] if right else None
            for left, arg1 in inputs.items():
                values = engine.forced_result_literals(op, arg1, arg2)
                assert values is not None, (op, left, right)
                if values.get("artinian") and len(values) >= th.nvars - 3:
                    row = frozenset(th.lit(p, v) for p, v in values.items())
                    out.setdefault(row, f"{op}({left}{',' + right if right else ''})")
    return {expr: row for row, expr in out.items()}


def cases(c, th, facts, full):
    """Complete the same unconditional constructions separately on both sides of CH."""
    found = {}
    with Solver(name="g4", bootstrap_with=th.zfc_clauses) as zfc:
        for ax in ("ch", "~ch"):
            assert consistency_covered(c, [ax]), ax
            clauses = (*th.zfc_clauses, *th.conditional_clauses[(ax,)])
            with Solver(name="g4", bootstrap_with=clauses) as solver:
                for expr, row in facts.items():
                    if len(row) < th.nvars - 3 or len(row) == th.nvars:
                        continue
                    expanded = backbone(solver, row)
                    if len(expanded) == th.nvars and expanded not in full:
                        assert zfc.solve(assumptions=sorted(expanded))
                        found.setdefault(expanded, {}).setdefault(ax, expr)
    for row, by_case in found.items():
        if len(by_case) == 2:
            full[row] = f"if-ch({by_case['ch']},{by_case['~ch']})"
    conditional = {row: v for row, v in found.items() if row not in full}
    for side in ("ch", "~ch"):
        other = "~ch" if side == "ch" else "ch"
        clauses = (*th.zfc_clauses, *th.conditional_clauses[(other,)])
        with Solver(name="g4", bootstrap_with=clauses) as solver:
            for row, v in conditional.items():
                if side in v:
                    assert not solver.solve(assumptions=sorted(row)), (side, v)
    return conditional


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--table", type=Path, help="JSONL from export_finite_t0_catalogue --profiles")
    parser.add_argument("--at-start", action="store_true", help=f"check both inclusions at {START}")
    parser.add_argument("--proofs", action="store_true", help="recheck the finite refinements in Lean")
    parser.add_argument("--export", type=Path, help="write all complete witnesses by hexadecimal key")
    args = parser.parse_args()
    c = load_content()
    assert not c.problems, c.problems[:5]
    th = extract_theory_cnf(c)
    initial = frozen(th)
    remaining = verify_search(th, initial, at_start=args.at_start)
    prior = initial.count_zfc()[0]
    print(f"{prior:,} initial candidates")
    print(f"{prior - remaining:,} excluded by unconditional rules")
    print(f"{remaining:,} survive the unconditional rules")
    robust = th.count_all_conditional_union(ambient=["artinian"])[0]
    print(f"{robust:,} survive all the recorded conditional exclusions")
    facts = seeds(c, th, args.table, refine=not args.at_start, proofs=args.proofs)
    before = original_seeds(initial, facts)
    rows = full_rows(th, facts)
    assert before.keys() <= rows.keys()
    print(f"{len(before):,} distinct complete unconditional witnesses among the original seeds")
    if args.at_start:
        assert rows.keys() == before.keys()
        return
    print(f"{len(rows):,} distinct complete unconditional witnesses before compositions")
    facts.update(compose(c, th, facts))
    rows = full_rows(th, facts)
    conditional = cases(c, th, facts, rows)
    print(f"{len(rows):,} distinct complete unconditional witnesses after compositions")
    print(f"{len(conditional):,} witnessed on one side of CH and excluded on the other")
    print(f"{remaining - len(rows) - len(conditional):,} further candidates")
    if args.export:
        lines = [(packed(k), "zfc", recipe) for k, recipe in rows.items()]
        lines += [(packed(k), guard, witness) for k, entry in conditional.items()
                  for guard, witness in entry.items()]
        assert len(set(k for k, _, _ in lines)) == len(lines)
        args.export.write_text("".join(f"{k:078x} {guard} {w}\n" for k, guard, w in sorted(lines)))


if __name__ == "__main__":
    main()
