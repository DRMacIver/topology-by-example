"""Replay the metric ledger against current unconditional catalogue evidence."""

import csv
from contextlib import closing
from pathlib import Path

from topology_by_example import pair_coverage as p
from topology_by_example.content import load_content

HERE = Path(__file__).resolve().parent


def read(filename):
    with (HERE / filename).open() as f:
        return list(csv.DictReader(f))


def main():
    rows = read("rows.csv")
    ledger = read("coverage.csv")
    assert len(rows) == len(ledger) == 297
    assert len({tuple(row.items()) for row in rows}) == len(rows)
    c = load_content()
    assert not c.problems, c.problems[:5]
    assert len(c.main_properties) == 68
    variables, rules = p.canonical_rules(c)
    profiles = dict(p.named_profiles(c))
    guards = p.supplemental_rules(variables, profiles, HERE.parents[2] / "forbidden-triples")
    rules.extend(guards[""])
    p.catalogue_evidence(c, variables, profiles, rules)
    witnessed, excluded, pending = [], [], []
    with closing(p._joint_theory(c, variables, rules, guards)) as theory:
        expressions = {entry["witness"] for entry in ledger if entry["witness"]}
        facts = p.constructions(c, theory, profiles, expressions)
        for i, (row, entry) in enumerate(zip(rows, ledger, strict=True)):
            assert entry["row"] == str(i)
            assert row.keys() == set(c.main_properties) and set(row.values()) <= {"0", "1"}
            assert row["metrizable"] == "1"
            target = {(k, v == "1") for k, v in row.items()}
            possible = theory.solver.solve(assumptions=theory.encode(target))
            witness, exclusion = entry["witness"], entry["exclusion"]
            if witness:
                assert possible and not exclusion, i
                assert target <= facts[witness], (i, witness, target - facts[witness])
                witnessed.append(i)
            elif exclusion:
                assert exclusion in c.theorems and not possible, i
                excluded.append(i)
            else:
                assert possible, (i, "unrecorded exclusion")
                pending.append(i)
    polish = {i for i, row in enumerate(rows)
              if row["separable"] == row["completely-metrizable"] == "1"}
    assert len(polish) == 10 and polish <= set(witnessed)
    print(f"{len(witnessed)} witnessed (all ten Polish), {len(excluded)} excluded,"
          f" {len(pending)} remaining")
    print("Remaining", *pending)


if __name__ == "__main__":
    main()
