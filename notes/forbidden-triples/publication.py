"""Check the live theorem and space records independently of the historical search."""

from argparse import ArgumentParser
from collections import Counter, defaultdict

from generate import CONDITIONAL, ch_example, faces, signed, targets, triple, words
from topology_by_example.content import load_content
from topology_by_example.neighborhood import all_space_profiles

# Other candidates settled by examples during the search (see leads.md).
COUNTEREXAMPLES = {
    "open-long-ray-upper": "homogeneous ~t1 homeomorphism-fixed-point-property",
    "special-luzin-set@ch": "metrizable menger ~omega-menger rothberger",
    "special-luzin-square@ch": "~menger",
    "everywhere-doubled-line": "separable sigma-locally-finite-network ~countable-network",
    "line-power-set-many-origins": "separable sigma-locally-finite-k-network ~countable-k-network",
    "reals-cocountable-point": "pseudoradial countable-tightness ~sequential",
    "real-direct-sum": "cw-complex hereditarily-separable ~frechet-urysohn ~baire",
}


def check(content, explain=None):
    index = defaultdict(list)
    for thm in content.theorems.values():
        if thm.kind == "implication" and thm.status == "lean" and not thm.conditions:
            index[frozenset(signed(*p) for p in thm.forbidden()), tuple(thm.axioms)].append(thm.id)
    pages = {}
    failures = []

    def theorem(label, literals, conditional):
        matches = index[frozenset(literals), ("~ch",) if conditional else ()]
        if not matches:
            failures.append(f"{label}: missing {' '.join(literals)}")
        else:
            pages[label] = matches[0]

    counts = Counter()
    for label, literals in words("rules.txt"):
        counts[label] += 1
        theorem(f"{label.lower()}_{counts[label]}", literals, label in CONDITIONAL)
    rows = targets()
    for row in rows:
        theorem(row["id"], triple(row), row["exclusion"] == "~ch")
    if explain:
        if explain not in pages:
            raise ValueError(f"no theorem page found for {explain}")
        print(f"{explain}: content/theorems/{pages[explain]}.md")
    print(len(rows), "triples and", counts.total(), "auxiliary results on",
          len(set(pages.values())), "distinct theorem pages")

    # A profile always belongs to one named space under one set of assumptions.
    # In particular, two witnesses for the individual properties are insufficient.
    profiles = {a: all_space_profiles(content, assume=a) for a in [(), ("ch",)]}

    def witness(reference, literals):
        sid, _, hypothesis = reference.partition("@")
        assumptions = (hypothesis,) if hypothesis else ()
        profile = profiles[assumptions].get(sid, {})
        for literal in literals:
            if profile.get(literal.removeprefix("~")) != (not literal.startswith("~")):
                failures.append(f"{reference}: missing {literal}")

    pairs = faces(rows)
    for pair, space in pairs.items():
        witness(space, pair)
    conditional = [row for row in rows if row["exclusion"] == "~ch"]
    for row in conditional:
        witness(ch_example(row), triple(row))
    for space, literals in words("examples.txt"):
        witness(space, literals)
    for space, description in COUNTEREXAMPLES.items():
        witness(space, description.split())
    if failures:
        raise ValueError("\n".join(dict.fromkeys(failures)))
    print(len(pairs), "signed pairs,", len(conditional), "full CH examples and all counterexamples verified")


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--explain", metavar="ID", help="locate a theorem by triple or lemma ID")
    check(load_content(), parser.parse_args().explain)
