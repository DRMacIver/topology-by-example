"""Check each complete metric assignment using unconditional catalogue evidence."""

import csv
from collections import Counter
from contextlib import closing
from pathlib import Path

from pysat.formula import CNF
from pysat.solvers import Solver

from topology_by_example import pair_coverage as p
from topology_by_example.construction_queries import parse_recipe
from topology_by_example.content import load_content

HERE = Path(__file__).resolve().parent
RENAMED = {
    "arc-connected": "injectively-path-connected",
    "locally-arc-connected": "locally-injectively-path-connected",
}


def read(filename):
    with (HERE / filename).open() as f:
        return list(csv.DictReader(f))


def normalize_row(row):
    return {RENAMED.get(k, k): v for k, v in row.items()}


def leaves(expr):
    if isinstance(expr, str):
        yield expr
    else:
        for arg in expr[1]:
            yield from leaves(arg)


# Additional forbidden conjunctions in the metrizable part of the frozen search.
FORBIDDEN = (
    "locally-connected has-countable-dispersion-set ~separable ~second-category",
    "locally-connected has-countable-dispersion-set ~separable connected",
    "locally-connected totally-path-disconnected sigma-compact second-category connected ~discrete",
)


def models(cnf, names):
    with Solver(bootstrap_with=cnf.clauses) as solver:
        return {frozenset((names[abs(i) - 1], i > 0) for i in model)
                for model in solver.enum_models()}


def metric_models(theory):
    """Independently check the restricted projection and the final DIMACS file."""
    cnf = CNF(from_file=str(HERE.parent / "quadruples/resolutions/search.cnf"))
    names = [RENAMED.get(line.split()[2], line.split()[2]) for line in cnf.comments]
    assert len(names) == len(set(names)) == cnf.nv == 68
    cnf.append([1 + names.index("metrizable")])
    initial = models(cnf, names)
    for conjunction in FORBIDDEN:
        signs = [(s.lstrip("~"), not s.startswith("~")) for s in conjunction.split()]
        assumptions = theory.encode([("metrizable", True), *signs])
        assert not theory.solver.solve(assumptions=assumptions), conjunction
        cnf.append([(1 + names.index(k)) * (-1 if b else 1) for k, b in signs])
    saved = CNF(from_file=str(HERE / "metric.cnf"))
    assert (cnf.comments, cnf.clauses) == (saved.comments, saved.clauses)
    return initial, models(saved, names)


def main():
    rows = [normalize_row(row) for row in read("rows.csv")]
    ledger = read("coverage.csv")
    assert len(rows) == len(ledger) == 297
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
    witnessed, excluded = set(), {}
    with closing(p.Theory(variables, rules)) as theory:
        remaining, exact = metric_models(theory)
        assert len(remaining) == 406 and len(exact) == 383
        facts = p.constructions(c, theory, profiles, expressions)
        for recipe in prior:
            profile = frozenset((k, b) for k, b in facts[recipe] if k in c.main_properties)
            assert profile in remaining and profile in exact, recipe
            remaining.remove(profile)
            exact.remove(profile)
        assert len(remaining) == len(rows)
        for i, (row, entry) in enumerate(zip(rows, ledger, strict=True)):
            assert entry["row"] == str(i)
            assert row.keys() == set(c.main_properties) and set(row.values()) <= {"0", "1"}
            assert row["metrizable"] == "1"
            target = frozenset((k, v == "1") for k, v in row.items())
            assert target in remaining, i
            remaining.remove(target)
            possible = theory.solver.solve(assumptions=theory.encode(target))
            witness, exclusion = entry["witness"], entry["exclusion"]
            if witness:
                assert possible and not exclusion, i
                assert target <= facts[witness], (i, witness, target - facts[witness])
                exact.remove(target)
                witnessed.add(i)
            else:
                assert exclusion in c.theorems and not possible, i
                excluded[i] = (exclusion, target)

    assert not remaining and not exact
    # Each cited law should suffice even with the other new exclusion laws removed.
    counts = Counter(label for label, _ in excluded.values())
    for label, count in counts.items():
        subset = [(k, cl) for k, cl in rules if k == label or k not in counts]
        assert any(k == label for k, _ in subset)
        with closing(p.Theory(variables, subset)) as theory:
            for i, (reason, target) in excluded.items():
                if reason == label:
                    assert not theory.solver.solve(assumptions=theory.encode(target)), i
        print(count, label)
    polish = {i for i, row in enumerate(rows)
              if row["separable"] == row["completely-metrizable"] == "1"}
    assert len(polish) == 10 and polish <= witnessed
    print(f"{len(prior)} prior witnesses, {len(prior) + len(witnessed)} total")
    print(f"{len(witnessed)} witnessed (all ten Polish), {len(excluded)} excluded,"
          f" {len(rows) - len(witnessed) - len(excluded)} remaining")


if __name__ == "__main__":
    main()
