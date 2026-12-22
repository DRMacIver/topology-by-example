"""Rebuild the unpaid profile index from the repository root. See README.md."""

import csv
from functools import cache
import json
from pathlib import Path
import sys

from topology_by_example.content import expr_str, load_content
from topology_by_example.expand_open_problems import _parse_frontier_lean_defs
from topology_by_example.frontier import Theory
from topology_by_example.frontier_queries import FrontierParser
from topology_by_example.open_problems import load_open_problems_catalogue
from topology_by_example.sparse_studies import conditional_refutations, conditional_witnesses

ROOT = Path(__file__).resolve().parents[2]
# Entries are in order of preference. For the domain pairs, use the original
# profile question and then follow its Lean equivalence to the surviving one.
TARGETS = {
    "connectedness-separation-covering": [5010, 5013],
    "non-hausdorff-domain-theory": [6118, 6119, *range(6120, 6128), *range(6166, 6170)],
    "weak-separation": [7304, 11658],
    "other-properties": [
        8, 5207, 732, 369, 557, 399, 5010, 5013, 4913, 1341, 1339, 4911, 7006,
        *range(11659, 11737), 5219, 5151, 5210, 7441, 4825, 6847, 5012, 5181,
        5182, 5200, 5230, 5240, 5248, 5252, 5310, 5336, 4818, 8721, 10737, 10833,
    ],
    "homeomorphism-groups": [],  # The book itself indexes the minimal questions.
    "compact-connected-cw-complexes": [11645, 11643, 4975, *range(11637, 11645), 11737, 11738],
    "polish-spaces": [
        331, 6548, 6553, 6557, 6559, 4918, 169, 5395, 4903, 5372, 5454, 11636, 5486, 5510,
        5442, 5492, 5499, 5422, 5465, 5493, 5506, 5509, *range(11590, 11637),
        9275, 11114, 11479,
    ],
}


@cache
def definitions(path):
    return dict(_parse_frontier_lean_defs(ROOT / path))


def questions(study, catalogue, parser):
    """Read the signed conditions from the Lean statements."""
    numbers = TARGETS[study.id]
    if study.id == "homeomorphism-groups":
        directory = ROOT / "notes/homeomorphism-groups-study"
        numbers = [int(r["id"][7:]) for f in ("obstructions", "refinements")
                   for r in json.loads((directory / (f + ".json")).read_text())]
    if study.id == "polish-spaces":
        numbers = numbers + [int(p.id[7:]) for p in catalogue.problems
                             if ".PolishProfiles." in p.lean_name and p.remaining_points]

    for n in dict.fromkeys(numbers):
        original = p = catalogue.by_id[f"TBE-OP-{n:04d}"]
        if n == 331:
            # The original question expands the partitions and uses refinements.
            # See TbeOp1242.coveringDimLe_shrink_of_coveringDimLe for the conversion.
            literals = (("compact", True), ("metrizable", True), ("homogeneous", True),
                        ("finite-dimensional", False), ("weakly-infinite-dimensional", True))
            universal = True
        elif n == 5793:
            # The component reduction in Homeomorphism Groups, section 6.
            # A compact metric CDH counterexample has a connected counterexample.
            literals = (("compact", True), ("metrizable", True),
                        ("countable-dense-homogeneous", True), ("strongly-locally-homogeneous", False))
            universal = True
        else:
            name = p.lean_name.rsplit(".", 1)[1]
            query = parser.parse(definitions(p.lean_file)[name])
            if query is None or query.form == "named":
                raise ValueError(f"Check the statement of {p.id}")
            literals, universal = query.literals, query.form == "universal"
        while p.state == "merged":
            universal ^= p.solution.negated
            p = catalogue.by_id[p.solution.equivalent_to]
        if p.remaining_points <= 0:
            continue
        yield original, p, literals, universal


def matching(theory, study, literals):
    """Verify each necessary condition, using the signed theory for auxiliary properties."""
    mask = bits = 0
    extra = []
    for prop, value in literals:
        if prop in study.properties:
            bit = 1 << study.properties.index(prop)
            mask |= bit
            if value:
                bits |= bit
        elif not (value and prop in study.ambient):
            extra.append((prop, value))
    for word in study.sparse.candidates:
        if word & mask != bits:
            continue
        if extra:
            facts = [(p, True) for p in study.ambient]
            facts.extend((p, bool(word & (1 << i))) for i, p in enumerate(study.properties))
            if not theory.entails(facts, extra):
                continue
        yield word


def audit(c, catalogue, theory, study):
    examples = conditional_witnesses(c, study)
    exclusions = conditional_refutations(c, study)
    yes, no = set(examples), set(exclusions)
    zfc = set(study.sparse.witnesses)
    missing = study.sparse.candidates.keys() - zfc - (yes & no)
    parser = FrontierParser.from_content(c)
    targets = {}
    for original, p, literals, universal in questions(study, catalogue, parser):
        hits = set(matching(theory, study, literals))
        if hits & zfc:
            raise ValueError(f"{original.id} has a ZFC witness in {study.id}")
        positive, negative = "consistent", "consistent_not"
        if universal:
            positive, negative = negative, positive
        witnessed = bool(hits & yes)
        for word in sorted((hits & missing) - targets.keys()):
            # An exclusion transfers to all stronger profiles. An example for
            # the projection need only settle the shared obstruction.
            directions = []
            if not witnessed:
                directions.append(positive)
            if word not in no:
                directions.append(negative)
            payable = [d for d in directions if d not in p.known_sides
                       and (not p.model_question or p.model_question == d)]
            if not payable:
                continue
            kind = "witness only" if word in yes else "exclusion only" if word in no else "neither"
            targets[word] = [
                study.id, study.sparse.candidates[word], word, kind,
                original.id, p.id, " or ".join(payable), p.remaining_points,
                "https://topologybyexample.com/" + p.page_path, p.title,
                " | ".join(f"{expr_str(e.expression)} [{', '.join(e.requires)}]"
                           for e in examples.get(word, [])),
                " | ".join(f"{e.theorem} [{', '.join(e.axioms)}]" for e in exclusions.get(word, [])),
            ]
    gap = missing - targets.keys()
    if gap:
        raise ValueError(f"{study.id} has {len(gap)} unpaid gaps including {sorted(gap)[:10]}")
    print(study.id, len(zfc), len(yes - zfc), len(no), len(yes & no), len(missing), file=sys.stderr)
    return [targets[w] for w in sorted(targets)]


def main():
    c = load_content()
    catalogue = load_open_problems_catalogue()
    theory = Theory(c)
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow(["study", "pattern", "word", "evidence", "reduction", "target",
                     "useful consistency side", "unpaid points", "link", "question",
                     "example", "exclusion"])
    try:
        for sid in TARGETS:
            writer.writerows(audit(c, catalogue, theory, c.slices[sid]))
    finally:
        theory.close()


if __name__ == "__main__":
    main()
