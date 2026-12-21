"""Print the one-sided profile index and check that each target still pays for the missing side.

Run from the repository root with uv run python monographs/02-compact-hausdorff/obstructions.py.
This is a point-in-time audit, separate from the book build so that a solution never breaks CI.
"""
from collections import Counter
from functools import cache

from generate import EXTRA_ZFC, ROOT, exclusion_index, inventory
from topology_by_example.expand_open_problems import _parse_frontier_lean_defs
from topology_by_example.frontier_queries import parse_frontier_literals
from topology_by_example.open_problems import load_open_problems_catalogue

# The conclusions of SmallTightProfiles.nine, .three and SmallEfimov.branch respectively.
DOW = {
    9228, 1057804, 134226956, 9324, 1057900, 134227052, 9292, 1057868, 134227020,
    1320044, 271468, 134489196,
    1049708, 1049612,
}
PUBLISHED = {"prop:dow-radial", "prop:dow-tall", "thm:t5-radial"}

# Necessary conditions for the witnesses, with the more specific obstructions first.
EXCLUSIONS = {
    4841: "Separable radial compacta are Fréchet–Urysohn.",
    4913: "Countably tight completely normal compacta are hereditarily paracompact.",
    1341: "Completely normal compacta are radial.",
    4523: "Efimov compacta have countable tightness.",
    5003: "Every ccc compactum larger than the continuum contains a copy of βℕ.",
    1339: "Every compactum omitting βℕ is sequentially compact.",
}


@cache
def definitions(path):
    return dict(_parse_frontier_lean_defs(ROOT / path))


def matches(problem, manifest):
    """Read the conjunction itself, independently of the profile in its name."""
    body = definitions(problem.lean_file)[problem.lean_name.rsplit(".", 1)[1]]
    literals = dict(parse_frontier_literals(body))
    if not all(literals.pop(prop, False) for prop in manifest["ambient"]):
        raise ValueError(f"{problem.id} does not require compact Hausdorff spaces")
    tests = [(manifest["properties"].index(prop), "1" if sign else "0")
             for prop, sign in literals.items()]
    return {pat for pat in manifest["candidate_patterns"] if all(pat[i] == bit for i, bit in tests)}


def audit():
    _, manifest, _, conditional = inventory()
    zfc = {w["pattern"] for w in manifest["witnesses"]} | EXTRA_ZFC
    labels = {recipe: label for label, group in exclusion_index(manifest, conditional).items()
              for recipe in group}
    ordered = sorted(conditional.values(), key=lambda pair: (pair[1], pair[0]))
    numbers = {rec: i for i, rec in enumerate(ordered, 1)}
    catalogue = load_open_problems_catalogue()
    prefix = "TopologyByExample.OpenProblems.CompactProfiles.CompactProfile"
    direct = {p.lean_name.removeprefix(prefix): p for p in catalogue.problems
              if p.lean_name.startswith(prefix)}

    for pat, p in direct.items():
        if matches(p, manifest) != {pat}:
            raise ValueError(f"{p.id} no longer isolates {pat}")
    exclusions = {n: matches(catalogue.by_id[f"TBE-OP-{n}"], manifest) for n in EXCLUSIONS}

    def target(p, side):
        while p.state == "merged":
            p = catalogue.by_id[p.solution.equivalent_to]
        if (p.remaining_points <= 0 or side in p.known_sides
                or (p.model_question and p.model_question != side)):
            raise ValueError(f"Review {p.id} for {side} before refreshing the index")
        return p

    witnesses, missing = [], []
    for pat in set(manifest["candidate_patterns"]) - zfc:
        word = int(pat[::-1], 2)
        if pat in conditional:
            recipe = conditional[pat]
            label = labels[recipe]
            if label is not None and label not in PUBLISHED:
                continue
            number = next((n for n, patterns in exclusions.items() if pat in patterns), None)
            if number is None:
                raise ValueError(f"No exclusion target for construction {numbers[recipe]}")
            p = target(catalogue.by_id[f"TBE-OP-{number}"], "consistent_not")
            witnesses.append((numbers[recipe], word, p, label is not None))
        else:
            p = catalogue.by_id["TBE-OP-11589"] if word in DOW else direct[pat]
            missing.append((word, target(p, "consistent"), direct.get(pat)))
    if {w for w, p, _ in missing if p.id == "TBE-OP-11589"} != DOW:
        raise ValueError("Revisit the fourteen published witnesses")
    if (len(witnesses), sum(pub for _, _, _, pub in witnesses), len(missing)) != (53, 32, 136):
        raise ValueError("Update the introductory counts after reviewing the frontier")
    return sorted(witnesses), sorted(missing)


def link(p):
    return f"[{p.id}](https://topologybyexample.com/{p.page_path})"


def main():
    witnesses, missing = audit()
    print("""# Compact Hausdorff profile index for Volume 2, v0.23.0

Each word encodes the 28 properties in [study order](study.yaml), starting with the least
significant bit. Construction numbers refer to the conditional appendix. Points are the
unpaid balance on 21 December 2026. A shared question pays once across all its rows.
See the linked questions for current awards.

## 53 profiles needing an exclusion

The links ask for existence. A certified model **excluding** the indicated space rules
out each more specific profile assigned to it. A ZFC example for the broader question
need not realise any of the full profiles. A published exclusion still needs a model
certificate. The first three groups below account for all 32 such cases.

| Question | Profiles assigned | Sufficient conclusion in a model |
|---|---:|---|""")
    counts = Counter(p.id for _, _, p, _ in witnesses)
    for number, description in EXCLUSIONS.items():
        p = next(p for _, _, p, _ in witnesses if p.id == f"TBE-OP-{number}")
        print(f"| {link(p)} | {counts[p.id]} | {description} |")
    print("""
TBE-OP-5003 would also cover 153, 154 and 231. TBE-OP-1339 would also cover the
nine Efimov profiles and 29–31. The table assigns just one target per profile.

| Construction | Word | Exclusion in the literature used by Volume 2 | Target | Points |
|---:|---:|---|---|---:|""")
    for i, word, p, external in witnesses:
        print(f"| {i} | {word} | {'Published' if external else 'Missing'} | {link(p)} | {p.remaining_points} |")
    print("""
## 136 profiles needing a witness

Every row already has a certified conditional exclusion. Seek a **consistent witness**
or prove impossibility in ZFC. For the fourteen published examples, TBE-OP-11589
specifically pays for the joint model. The existing reductions give nine profiles by
sums and cones, three hereditarily separable profiles and two without convergent sequences.
For the other 122 rows, follow the individual profile question. Where the original
question was merged, the target is the surviving problem.

| Word | Witness in the literature used by Volume 2 | Target | Points | Other profile ID |
|---:|---|---|---:|---|""")
    for word, p, original in missing:
        other = link(original) if original and original.id != p.id else ""
        print(f"| {word} | {'Published' if word in DOW else 'Missing'} | {link(p)} | {p.remaining_points} | {other} |")
    print("""
Recheck with `uv run python monographs/02-compact-hausdorff/obstructions.py`.
The audit checks the Lean conjunctions against the 598 candidates, follows equivalences
and checks the unpaid direction against the catalogue.

This note was written by Codex (OpenAI’s AI model) working under the direction of David R. MacIver.""")


if __name__ == "__main__":
    main()
