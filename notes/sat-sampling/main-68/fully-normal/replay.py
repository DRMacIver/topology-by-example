"""Check each complete fully normal assignment using unconditional catalogue evidence."""

import csv
from contextlib import closing
from pathlib import Path

from pysat.formula import CNF
from pysat.solvers import Solver

from topology_by_example import pair_coverage as p
from topology_by_example.construction_queries import parse_recipe
from topology_by_example.content import load_content

HERE = Path(__file__).resolve().parent


def read(filename):
    with (HERE / filename).open() as f:
        return list(csv.DictReader(f))


def leaves(expr):
    if isinstance(expr, str):
        yield expr
    else:
        for arg in expr[1]:
            yield from leaves(arg)


def frozen_models():
    """Recover the fully normal part of the search after the metric batch."""
    cnf = CNF(from_file=str(HERE.parent / "quadruples/resolutions/search.cnf"))
    names = [line.split()[2] for line in cnf.comments]
    assert len(names) == len(set(names)) == cnf.nv == 68
    cnf.append([1 + names.index("fully-normal")])
    with Solver(bootstrap_with=cnf.clauses) as solver:
        for model in solver.enum_models():
            yield frozenset((names[abs(i) - 1], i > 0) for i in model)


def main():
    rows = read("rows.csv")
    ledger = read("coverage.csv")
    assert len(rows) == len(ledger) == 9943
    assert len({tuple(row.items()) for row in rows}) == len(rows)
    c = load_content()
    assert not c.problems, c.problems[:5]
    assert len(c.main_properties) == 68
    expressions = {entry["witness"] for entry in ledger if entry["witness"]}
    prior = (HERE / "prior.txt").read_text().splitlines()
    expressions.update(prior)
    operands = {key for recipe in expressions for key in leaves(parse_recipe(recipe))}
    profiles = {}
    for key in sorted(operands):
        assert c.spaces[key].lean and not p.space_requirements(c, key), key
        row = p.space_row(c, key)
        assert not row.contradictions, key
        profiles[key] = set(p._row_bool_map(row).items())
        profiles[key].update(("?" + cid, True) for cid, status in
                             p.established_conditions(c, key).items() if status == "lean")

    variables, rules = p.canonical_rules(c)
    witnessed = excluded = 0
    pending = []
    with closing(p.Theory(variables, rules)) as theory:
        facts = p.constructions(c, theory, profiles, expressions)
        previous = set()
        for recipe in prior:
            profile = frozenset((k, b) for k, b in facts[recipe] if k in c.main_properties)
            assert len(profile) == 68 and ("fully-normal", True) in profile, recipe
            previous.add(profile)
        assert len(previous) == len(prior) == 773
        targets = set()
        for i, (row, entry) in enumerate(zip(rows, ledger, strict=True)):
            assert entry["row"] == str(i)
            assert row.keys() == set(c.main_properties) and set(row.values()) <= {"0", "1"}
            assert row["fully-normal"] == "1" and row["metrizable"] == "0"
            target = frozenset((k, v == "1") for k, v in row.items())
            targets.add(target)
            witness, exclusion = entry["witness"], entry["exclusion"]
            if witness:
                assert not exclusion and target <= facts[witness], (i, witness, target - facts[witness])
                witnessed += 1
            elif exclusion:
                assert exclusion in c.theorems
                assert not theory.solver.solve(assumptions=theory.encode(target)), i
                excluded += 1
            else:
                pending.append(i)
        assert len(targets) == 9943 and not targets.intersection(previous)
        initial = set(frozen_models())
        assert targets | previous <= initial
        removed = initial - targets - previous
        assert len(removed) == 1256, len(removed)
        for target in removed:
            assert not theory.solver.solve(assumptions=theory.encode(target)), target
    print(f"{witnessed} witnessed, {excluded} excluded, {len(pending)} remaining")
    print("Countable rows left", [i for i in pending if rows[i]["countable"] == "1"])


if __name__ == "__main__":
    main()
