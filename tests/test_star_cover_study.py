"""Check the implications and the size of the sums in the star-cover classification."""

from itertools import combinations
import re

import pytest

from topology_by_example.sparse_studies import recipe_pattern


def _follows(premises, conclusion, cited):
    known = set(premises)
    while conclusion not in known:
        more = {c for h, c in cited if h <= known}
        if more <= known:
            return False
        known.update(more)
    return True


@pytest.mark.integration
def test_star_cover_classification(real_content):
    study = real_content.slices["star-covers"]
    props = study.properties
    assert len(props) == 10
    # A line ends with the conclusion. Intermediate properties are allowed in the cited proofs.
    implications = """
    star-compact star-lindelof
    limit-point-compact countable-extent
    collectionwise-normal pseudonormal
    quasi-regular star-compact feebly-compact
    r0 star-compact feebly-compact
    pseudonormal star-compact limit-point-compact
    pseudonormal feebly-compact limit-point-compact
    collectionwise-normal feebly-compact star-compact
    t-half limit-point-compact feebly-compact
    t-half limit-point-compact star-compact
    t-half countable-extent star-lindelof
    collectionwise-normal star-lindelof countable-extent
    quasi-regular t-half r0
    collectionwise-normal r0 quasi-regular
    pseudonormal t-half r0 quasi-regular
    """
    argument = study.body.split("## Fifteen implications")[1].split("## Examples")[0]
    cited = []
    for name in re.findall(r"\]\(\.\./theorems/([\w-]+)\.md\)", argument):
        law = real_content.theorems[name]
        assert law.kind == "implication" and law.status == "lean"
        assert not law.axioms and not law.conditions
        assert all(value for _, value in law.hypotheses) and law.conclusion[1]
        cited.append(({p for p, _ in law.hypotheses}, law.conclusion[0]))
    basis = []
    for line in implications.strip().splitlines():
        *premises, conclusion = line.split()
        assert _follows(premises, conclusion, cited), line
        bits = sum(1 << props.index(p) for p in premises)
        basis.append((bits, 1 << props.index(conclusion)))
    assert len(basis) == 15

    allowed = set()
    necessary = set()
    for mask in range(1 << len(props)):
        broken = [i for i, (h, c) in enumerate(basis) if mask & h == h and not mask & c]
        if not broken:
            allowed.add(mask)
        elif len(broken) == 1:
            necessary.add(broken[0])
    assert len(necessary) == len(basis)
    assert len(allowed) == 162
    assert allowed == set(study.sparse.witnesses)

    # These examples suffice even if later edits choose different recipes.
    examples = (
        "doubled-discrete-reals", "indiscrete-power-prod(successor-edge-plank)",
        "discrete-reals", "wide-psi", "odd-even", "indiscrete-continuum-prod(mad-psi-space)",
        "iterated-bing", "rationals", "punctured-columns", "scott-leaves",
        "indiscrete-continuum-prod(opc-rationals)", "discrete-tail-extension(sierpinski-space)",
        "indiscrete-reals", "private-extension(cofinal-rows)", "sierpinski-space",
        "cofinite-reals", "apex-rows", "non-urysohn-space", "multi-fan", "cube-chain", "cantor-set",
    )
    direct = {recipe_pattern(real_content, props, name)[0] for name in examples}
    assert len(direct) == 21
    pairs = {a & b for a, b in combinations(direct, 2)}
    triples = {a & b & c for a, b, c in combinations(direct, 3)}
    assert direct | pairs | triples == allowed
