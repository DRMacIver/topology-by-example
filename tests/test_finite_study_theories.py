"""Check the exact theory, minimum clause sizes and necessary examples for finite studies."""

from collections import Counter
from itertools import combinations
import re

import pytest

from topology_by_example.sparse_studies import recipe_pattern


# Each line ends with the conclusion. The order groups the implications as in the exposition.
_ISOLATED_POINTS = """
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

_COMPACT_NEIGHBOURHOODS = """
core-compact sigma-locally-finite-k-network first-countable
sigma-discrete first-countable countable-type
sigma-locally-finite-k-network first-countable countable-type
sigma-locally-finite-k-network first-countable sigma-locally-finite-pi-base
sigma-locally-finite-k-network dense-isolated-points sigma-locally-finite-pi-base
core-compact sigma-locally-finite-pi-base locally-ccc
sigma-locally-finite-pi-base weakly-locally-compact locally-ccc
sigma-locally-finite-k-network weakly-locally-compact locally-ccc
basically-disconnected countably-many-clopen-sets projectively-rothberger
sigma-discrete strongly-star-compact projectively-rothberger
sigma-locally-finite-k-network strongly-star-compact countably-many-clopen-sets
basically-disconnected projectively-rothberger strongly-star-compact countably-many-clopen-sets
basically-disconnected strongly-star-compact first-countable countably-many-clopen-sets
pseudonormal strongly-star-compact collectionwise-hausdorff
countable-type pseudonormal sigma-locally-finite-k-network collectionwise-hausdorff
pseudonormal sigma-locally-finite-k-network weakly-locally-compact collectionwise-hausdorff
basically-disconnected core-compact pseudonormal sigma-discrete collectionwise-hausdorff
basically-disconnected pseudonormal sigma-discrete weakly-locally-compact collectionwise-hausdorff
core-compact pseudonormal sigma-discrete countably-many-clopen-sets collectionwise-hausdorff
pseudonormal sigma-discrete weakly-locally-compact countably-many-clopen-sets collectionwise-hausdorff
basically-disconnected core-compact projectively-rothberger pseudonormal t0 collectionwise-hausdorff
basically-disconnected projectively-rothberger pseudonormal weakly-locally-compact t0 collectionwise-hausdorff
basically-disconnected core-compact pseudonormal first-countable t0 collectionwise-hausdorff
basically-disconnected pseudonormal weakly-locally-compact first-countable t0 collectionwise-hausdorff
core-compact projectively-rothberger pseudonormal countably-many-clopen-sets t0 collectionwise-hausdorff
projectively-rothberger pseudonormal weakly-locally-compact countably-many-clopen-sets t0 collectionwise-hausdorff
"""


_LOCAL_COMPACTNESS = """
basically-disconnected countably-many-clopen-sets projectively-rothberger
dense-isolated-points sigma-locally-finite-network sigma-locally-finite-pi-base
locally-sigma-compact sigma-locally-finite-network locally-ccc
locally-sigma-compact sigma-locally-finite-pi-base locally-ccc
sigma-locally-finite-network core-compact locally-ccc
sigma-locally-finite-pi-base core-compact locally-ccc
basically-disconnected frechet-urysohn star-lindelof projectively-rothberger
basically-disconnected weakly-first-countable star-lindelof projectively-rothberger
sigma-locally-finite-network core-compact sigma-discrete locally-sigma-compact
basically-disconnected sigma-locally-finite-network star-lindelof core-compact projectively-rothberger
sigma-locally-finite-network weakly-first-countable core-compact sigma-discrete frechet-urysohn
basically-disconnected locally-sigma-compact star-lindelof core-compact sigma-discrete projectively-rothberger
"""


def _close(mask, rules):
    while True:
        before = mask
        for premises, conclusion in rules:
            if mask & premises == premises:
                mask |= conclusion
        if mask == before:
            return mask


def _basis(content, study, heading, implications):
    # Allow intermediate properties, but use only the unconditional implications cited.
    indices = {p: 1 << i for i, p in enumerate(study.properties)}

    def bit(name):
        return indices.setdefault(name, 1 << len(indices))

    cited = []
    argument = study.body.split(f"## {heading} implications")[1].split("## Examples")[0]
    for ident in re.findall(r"\]\(\.\./theorems/([\w-]+)\.md\)", argument):
        law = content.theorems[ident]
        assert law.kind == "implication" and law.status == "lean"
        assert not law.axioms and not law.conditions
        assert all(v for _, v in law.hypotheses) and law.conclusion[1]
        cited.append((sum(bit(p) for p, _ in law.hypotheses), bit(law.conclusion[0])))
    rules = []
    for line in implications.strip().splitlines():
        *premises, conclusion = line.split()
        assert set(premises + [conclusion]) <= set(study.properties)
        a, b = sum(indices[p] for p in premises), indices[conclusion]
        assert _close(a, cited) & b, line
        rules.append((a, b))
    return rules


def _check_minima(rules, closure, bits, clauses, occurrences):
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
    assert len(set(bad)) == len(rules) == clauses
    assert all(not closure[x & y] & ~(x | y) for x, y in combinations(bad, 2))
    assert sum(a.bit_count() + 1 for a, _ in rules) == occurrences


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


def _check_generators(allowed, closure, bits, count, max_length, longest_count):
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
    assert len(generators) == count
    reached = frontier = generators
    for _size in range(2, max_length + 1):
        frontier = {x & y for x in frontier for y in generators} - reached
        reached = reached | frontier
    assert reached == allowed and len(frontier) == longest_count


def _theory(content, study, heading, implications):
    rules = _basis(content, study, heading, implications)
    n = len(study.properties)
    bits = [1 << i for i in range(n)]
    closure = [_close(x, rules) for x in range(1 << n)]
    allowed = {x for x, y in enumerate(closure) if x == y}
    assert allowed == set(study.sparse.witnesses)
    assert all(closure[bit] == bit for bit in bits)
    return rules, bits, closure, allowed


@pytest.mark.integration
def test_isolated_points_study(real_content):
    study = real_content.slices["isolated-points-and-real-images"]
    assert len(study.properties) == 16
    rules, bits, closure, allowed = _theory(real_content, study, "Eighteen", _ISOLATED_POINTS)
    assert len(allowed) == 22260
    assert sum(1 << (16 - y.bit_count()) for y in closure) == 30930048
    assert _minimal_premises(closure, bits) == {2: 9, 3: 13, 4: 6}
    _check_minima(rules, closure, bits, clauses=18, occurrences=64)
    _check_generators(allowed, closure, bits, count=36, max_length=9, longest_count=39)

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


@pytest.mark.integration
def test_compact_neighbourhoods_study(real_content):
    study = real_content.slices["compact-neighbourhoods-and-separation"]
    assert len(study.properties) == 16
    rules, bits, closure, allowed = _theory(
        real_content, study, "Twenty-six", _COMPACT_NEIGHBOURHOODS
    )
    assert len(allowed) == 17596
    assert sum(1 << (16 - y.bit_count()) for y in closure) == 28028736
    assert _minimal_premises(closure, bits) == {2: 15, 3: 9, 4: 4, 5: 8}
    assert Counter(a.bit_count() for a, _ in rules) == {2: 12, 3: 4, 4: 4, 5: 6}
    _check_minima(rules, closure, bits, clauses=26, occurrences=108)
    _check_generators(allowed, closure, bits, count=32, max_length=9, longest_count=17)

    # The first twelve properties were jointly free at the start.
    for size, count in [(12, 1842), (14, 5504), (15, 8924)]:
        assert len({x & ((1 << size) - 1) for x in allowed}) == count

    for name, pattern in [
        ("luzin-ultrafilters", "1011101001010101"),
        ("height-leaves", "0011101001011111"),
    ]:
        assert recipe_pattern(real_content, study.properties, name)[0] == int(pattern[::-1], 2)


@pytest.mark.integration
def test_isolated_points_and_local_compactness(real_content):
    study = real_content.slices["isolated-points-and-local-compactness"]
    assert len(study.properties) == 15
    rules, bits, closure, allowed = _theory(real_content, study, "Twelve", _LOCAL_COMPACTNESS)
    assert len(allowed) == 16532
    assert sum(1 << (15 - y.bit_count()) for y in closure) == 11674080
    assert _minimal_premises(closure, bits) == {2: 6, 3: 3, 4: 2, 5: 1}
    _check_minima(rules, closure, bits, clauses=12, occurrences=46)
    _check_generators(allowed, closure, bits, count=27, max_length=10, longest_count=14)

    for prop in ("density-at-most-c", "limit-point-compact"):
        bit = 1 << study.properties.index(prop)
        assert all((x ^ bit) in allowed for x in allowed)
    for name, pattern in [
        ("rational-ultrafilter-levels", "100110011001111"),
        ("generic-intervals", "111110111011111"),
        ("finite-support-extension(all-sequence-tips)", "111111101011111"),
    ]:
        assert recipe_pattern(real_content, study.properties, name)[0] == int(pattern[::-1], 2)
