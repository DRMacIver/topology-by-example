"""Check the exact theory, minimum clause sizes and necessary examples for sixteen properties."""

from collections import Counter
from itertools import combinations
import re

import pytest

from topology_by_example.sparse_studies import recipe_pattern


# Each line ends with the conclusion. The order groups the implications as in the exposition.
_IMPLICATIONS = """
basically-disconnected countably-many-clopen-sets projectively-rothberger
countably-many-clopen-sets projectively-rothberger pseudocompact
basically-disconnected projectively-rothberger pseudocompact countably-many-clopen-sets
basically-disconnected frechet-urysohn pseudocompact countably-many-clopen-sets
basically-disconnected weakly-first-countable pseudocompact countably-many-clopen-sets
basically-disconnected frechet-urysohn star-lindelof projectively-rothberger
basically-disconnected weakly-first-countable star-lindelof projectively-rothberger
dense-isolated-points sigma-locally-finite-network sigma-locally-finite-pi-base
locally-sigma-compact sigma-locally-finite-network locally-ccc
locally-sigma-compact sigma-locally-finite-pi-base locally-ccc
limit-point-compact t-half countably-metacompact
limit-point-compact t-half pseudocompact
limit-point-compact t-half star-lindelof
limit-point-compact t-half sigma-locally-finite-pi-base density-at-most-c
limit-point-compact t-half sigma-locally-finite-pi-base locally-ccc
limit-point-compact t-half sigma-locally-finite-network countably-many-clopen-sets
limit-point-compact t-half sigma-locally-finite-network density-at-most-c
limit-point-compact t-half sigma-locally-finite-network locally-sigma-compact
"""


def _close(mask, rules):
    while True:
        before = mask
        for premises, conclusion in rules:
            if mask & premises == premises:
                mask |= conclusion
        if mask == before:
            return mask


def _basis(content, study):
    # Allow intermediate properties, but use only the unconditional implications cited.
    indices = {p: 1 << i for i, p in enumerate(study.properties)}

    def bit(name):
        return indices.setdefault(name, 1 << len(indices))

    cited = []
    argument = study.body.split("## Eighteen implications")[1].split("## Examples")[0]
    for ident in re.findall(r"\]\(\.\./theorems/([\w-]+)\.md\)", argument):
        law = content.theorems[ident]
        assert law.kind == "implication" and law.status == "lean"
        assert not law.axioms and not law.conditions
        assert all(v for _, v in law.hypotheses) and law.conclusion[1]
        cited.append((sum(bit(p) for p, _ in law.hypotheses), bit(law.conclusion[0])))
    rules = []
    for line in _IMPLICATIONS.strip().splitlines():
        *premises, conclusion = line.split()
        assert set(premises + [conclusion]) <= set(study.properties)
        a, b = sum(indices[p] for p in premises), indices[conclusion]
        assert _close(a, cited) & b, line
        rules.append((a, b))
    return rules


def _check_minima(rules, closure, bits):
    # Apply clause_bounds_of_separated. No clause valid on the realised assignments
    # can exclude two of the following assignments. Each hypothesis can be flipped alone.
    bad = []
    assert closure[-1] == len(closure) - 1
    for j, (a, b) in enumerate(rules):
        x = _close(a, rules[:j] + rules[j + 1:])
        assert x & a == a and not x & b
        assert closure[x] != x
        assert all(closure[x ^ p] == x ^ p for p in bits if a & p)
        bad.append(x)
    assert len(set(bad)) == len(rules) == 18
    assert all(not closure[x & y] & ~(x | y) for x, y in combinations(bad, 2))
    assert sum(a.bit_count() + 1 for a, _ in rules) == 64


def _minimal_premises(closure, bits):
    # A conclusion is forced minimally iff deleting any one premise loses it.
    sizes = Counter()
    for mask, implied in enumerate(closure):
        extra = implied & ~mask
        for bit in bits:
            if not extra:
                break
            if mask & bit:
                extra &= ~closure[mask ^ bit]
        if extra:
            sizes[mask.bit_count()] += extra.bit_count()
    return sizes


def _check_generators(allowed, closure, bits):
    # A closed set is maximal omitting some property iff all strict extensions
    # have a common additional property. It suffices to close one new bit at a time.
    top = len(closure) - 1
    generators = {top}
    for mask in allowed:
        common = top
        for bit in bits:
            if not mask & bit:
                common &= closure[mask | bit]
        if common != mask:
            generators.add(mask)
    assert len(generators) == 36
    reached = frontier = generators
    for _size in range(2, 10):
        frontier = {x & y for x in frontier for y in generators} - reached
        reached = reached | frontier
    assert reached == allowed and len(frontier) == 39


@pytest.mark.integration
def test_isolated_points_study(real_content):
    study = real_content.slices["isolated-points-and-real-images"]
    assert len(study.properties) == 16
    rules = _basis(real_content, study)
    bits = [1 << i for i in range(16)]
    closure = [_close(x, rules) for x in range(1 << 16)]
    allowed = {x for x, y in enumerate(closure) if x == y}
    assert len(allowed) == 22260
    assert allowed == set(study.sparse.witnesses)
    assert all(closure[bit] == bit for bit in bits)
    assert sum(1 << (16 - y.bit_count()) for y in closure) == 30930048
    assert _minimal_premises(closure, bits) == {2: 9, 3: 13, 4: 6}
    _check_minima(rules, closure, bits)
    _check_generators(allowed, closure, bits)

    def mask(*props):
        return sum(bits[study.properties.index(p)] for p in props)

    # These smaller projections had no constraints at the start of the study.
    omit = mask("pseudocompact", "t-half")
    assert len({x & ~omit for x in allowed}) == 9752
    omit = mask("frechet-urysohn", "t-half", "weakly-first-countable", "star-lindelof")
    assert len({x & ~omit for x in allowed}) == 2024

    a = mask("sigma-locally-finite-pi-base", "sigma-locally-finite-network", "density-at-most-c")
    b = mask("basically-disconnected", "countably-many-clopen-sets", "limit-point-compact")
    for name, missing in [
        ("capped-trees", a),
        ("split-tree-traces", b),
        ("sum(capped-trees, split-tree-traces)", a | b),
    ]:
        assert recipe_pattern(real_content, study.properties, name)[0] == (1 << 16) - 1 - missing
