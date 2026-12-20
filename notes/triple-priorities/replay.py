"""Check the ranked-triple ledger, or repeat the broader search on the current checkout."""

import argparse
import csv
import json
import re
from collections import Counter
from contextlib import closing
from pathlib import Path

from topology_by_example import pair_coverage as pc
from topology_by_example.construction_queries import parse_recipe
from topology_by_example.content import (
    axiom_closure,
    established_conditions,
    expr_str,
    load_content,
    space_requirements,
    space_row,
)
from topology_by_example.neighborhood import _row_bool_map
from topology_by_example.open_problems import DEFAULT_CATALOGUE_PATH, load_open_problems_catalogue
from topology_by_example.reconstruction import generated_targets

HERE = Path(__file__).resolve().parent


def query(row):
    return tuple((s.removeprefix("~"), not s.startswith("~")) for s in map(row.get, "abc"))


def read_rows(name):
    with (HERE / name).open() as fp:
        rows = list(csv.DictReader(fp))
    if [int(r["rank"]) for r in rows] != list(range(1, 1001)) or len({query(r) for r in rows}) != 1000:
        raise ValueError(f"Expected 1,000 distinct signed triples in rank order in {name}")
    return rows


def expand(content, expr):
    """Unfold a named construction when only its operands have Lean carriers."""
    if isinstance(expr, str):
        space = content.spaces[expr]
        if space_requirements(content, expr):
            raise ValueError(f"Conditional recipe operand {expr}")
        if space.lean:
            return expr
        if not space.operator:
            raise ValueError(f"Missing Lean carrier for {expr}")
        expr = (space.operator, space.args)
    op, args = expr
    return op, tuple(expand(content, arg) for arg in args)


def check_witnesses(content, theory, rows, assumptions=()):
    named = {}
    recipes = set()

    def visit(expr):
        if not isinstance(expr, str):
            for arg in expr[1]:
                visit(arg)
            return
        if expr in named:
            return
        if not content.spaces[expr].lean or not set(space_requirements(content, expr)) <= set(assumptions):
            raise ValueError(f"Missing carrier or assumption for {expr}")
        row = space_row(content, expr, axioms=assumptions)
        if row.contradictions:
            raise ValueError(f"Contradiction on {expr}")
        facts = set(_row_bool_map(row).items())
        facts.update(("?" + cid, True) for cid, status in established_conditions(content, expr).items()
                     if status == "lean")
        named[expr] = theory.consequences(facts, expr)

    for row in rows:
        key = row["evidence"]
        expr = parse_recipe(key)
        visit(expr)
        if not isinstance(expr, str):
            recipes.add(key)
    profiles = named | pc.constructions(content, theory, named, recipes, assumptions)
    for row in rows:
        if not set(query(row)) <= set(profiles[row["evidence"]]):
            raise ValueError(f"Witness failed at rank {row['rank']}")


def check(content, ranked):
    rows = read_rows("status.csv")
    # Preserve the historical ledger. Check the later resolutions separately
    # against both the catalogue and the now available space facts.
    later = {
        "30": "scott-tower",
        "51": "cylinder-heights",
        "88": "scott-tower",
        "96": "bounded-prefixes",
        "138": "two-ended-spines",
        "147": "duplicate-fan",
        "168": "bounded-prefixes",
        "222": "scott-tower",
        "329": "iterated-bing",
        "376": "cofinite-descending-circles",
        "401": "cofinite-descending-circles",
        "416": "scott-tower",
        "473": "attached-lines-split-line-fan",
        "501": "iterated-bing",
        "511": "uniform-cone-bing-example-h",
        "565": "closed-extension-sorgenfrey-line",
        "590": "duplicate-fan",
        "617": "unit-pseudocircle",
        "640": "closed-extension-sorgenfrey-line",
        "687": "cross-fan",
        "871": "duplicate-fan",
        "915": "uniform-cone-bing-example-h",
    }
    exclusions = {
        "308": ("omega-rothberger-implies-rothberger",
                "locally-hausdorff-rothberger-totally-path-disconnected"),
        "348": ("unique-limits-countable-dimensional-well-filtered",),
    }
    # These existential proofs need no named space in the site catalogue.
    # check_awards.py checks their declarations against the Lean questions.
    proved = {
        9, 46, 61, 70, 79, 108, 120, 136, 144, 181, 182, 192, 193, 235, 244, 252, 261, 262,
        335, 417, 478, 484, 491, 496, 498, 524, 527, 540, 555, 599, 600, 610, 616, 620, 629,
        681, 684, 727, 735, 749, 760, 783, 793, 799, 801, 834, 883, 884, 936, 941, 963, 974,
    }
    literature = {362, 422}
    if list(map(query, rows)) != list(map(query, ranked)):
        raise ValueError("Signed assignments changed")
    catalogue = load_open_problems_catalogue().by_id
    wanted = {row["problem"] for row in rows if row["problem"]}
    problems = [p for p in json.loads(DEFAULT_CATALOGUE_PATH.read_text())["problems"] if p["id"] in wanted]
    targets, _, skipped = generated_targets(content, problems)
    if skipped or targets.keys() != wanted:
        raise ValueError(f"Missing problem statements {wanted - targets.keys()}")
    for row in rows:
        rank, status, pid = row["rank"], row["outcome"], row["problem"]
        if status in ("informal witness", "informal exclusion", "conditional candidate"):
            if not re.search(r"\b" + rank + r"\b", (HERE / row["evidence"]).read_text()):
                raise ValueError(f"Missing research note for rank {rank}")
        elif status not in ("witness", "impossible", "conditional witness", "open"):
            raise ValueError(f"Unknown outcome at rank {rank}")
        if bool(row["assumption"]) != status.startswith("conditional"):
            raise ValueError(f"Check assumptions at rank {rank}")
        if status.startswith("conditional") or status == "open":
            by_proof = int(rank) in proved or int(rank) in literature
            if (not pid or catalogue[pid].bounty != int(row["bounty"])
                    or catalogue[pid].is_resolved != (rank in later or rank in exclusions or by_proof)):
                raise ValueError(f"Check open problem at rank {rank}")
            if by_proof:
                solution = catalogue[pid].solution
                expected = "literature_resolution" if int(rank) in literature else "proved"
                if not solution or solution.resolution != expected or not solution.lean_declaration:
                    raise ValueError(f"Check catalogue witness at rank {rank}")
        elif row["bounty"]:
            raise ValueError(f"Unexpected bounty at rank {rank}")
        if pid and set(targets[pid]) != set(query(row)):
            raise ValueError(f"Problem {pid} differs from rank {rank}")

    variables, rules = pc.canonical_rules(content)
    with closing(pc.Theory(variables, rules)) as theory:
        check_witnesses(content, theory, [r for r in rows if r["outcome"] == "witness"])
        check_witnesses(content, theory, [
            dict(r, evidence=later[r["rank"]]) for r in rows if r["rank"] in later
        ])
        for row in rows:
            q = query(row)
            if row["outcome"] == "impossible" or row["rank"] in exclusions:
                labels = exclusions.get(row["rank"], row["evidence"].split())
                with closing(pc.Theory(variables, [(k, c) for k, c in rules if k in labels])) as sub:
                    if sub.solver.solve(assumptions=sub.encode(q)):
                        raise ValueError(f"Insufficient exclusion at rank {row['rank']}")
            elif not theory.solver.solve(assumptions=theory.encode(q)):
                raise ValueError(f"Revisit newly excluded rank {row['rank']}")
    for row in rows:
        if row["outcome"] == "conditional witness":
            axioms = axiom_closure(content, [row["assumption"]])
            with closing(pc.Theory(*pc.canonical_rules(content, axioms))) as theory:
                check_witnesses(content, theory, [row], axioms)
    print(Counter(r["outcome"] for r in rows))


def search(content, ranked, destination):
    recipes = (HERE.parent / "pair-completion/recipes.txt").read_text().splitlines()
    extra = (HERE / "recipes.txt").read_text().splitlines()
    recipes.extend(expr_str(expand(content, parse_recipe(k))) for k in extra)
    answers = pc.coverage(content, queries=map(query, ranked), extra=recipes, progress=print)
    with destination.open("x", newline="") as fp:
        writer = csv.writer(fp, lineterminator="\n")
        writer.writerow(["rank", "status", "assumption", "witness", "refutation"])
        for row in ranked:
            a = answers[query(row)]
            if "" in a.examples and "" in a.refutations:
                raise ValueError(f"Conflicting evidence for {row['rank']}")
            for key in sorted(set(a.examples) | set(a.refutations)) or [""]:
                writer.writerow([
                    row["rank"], a.status, key, a.examples.get(key, ""),
                    " ".join(a.refutations.get(key, ())),
                ])
    print(Counter(a.status for a in answers.values()))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--search", type=Path, help="write a fresh evidence search to a new CSV")
    args = parser.parse_args()
    content = load_content(study_manifests=False)
    if content.problems:
        raise ValueError(content.problems[:10])
    ranked = read_rows("triples.csv")
    if args.search:
        search(content, ranked, args.search)
    else:
        check(content, ranked)
