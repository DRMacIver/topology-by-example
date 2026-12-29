"""Check the small implication basis and the size of the constructions in the exposition."""

from itertools import combinations
import re

import pytest

from topology_by_example.sparse_studies import recipe_pattern


@pytest.mark.integration
def test_local_network_classification(real_content):
    study = real_content.slices["local-networks"]
    props = study.properties
    assert len(props) == 10
    # Use just the implications cited in the argument, without the full projected theory.
    cited = re.findall(r"\]\(\.\./theorems/([\w-]+)\.md\)", study.body)
    laws = [real_content.theorems[name] for name in cited]
    assert len(laws) == 13
    restrictions = []
    for law in laws:
        assert law.kind == "implication" and law.status == "lean"
        assert not law.axioms and not law.conditions
        assert all(value for _, value in law.hypotheses) and law.conclusion[1]
        premises = sum(1 << props.index(p) for p, _ in law.hypotheses)
        conclusion = 1 << props.index(law.conclusion[0])
        restrictions.append((premises, conclusion))

    allowed = set()
    needed = set()
    for mask in range(1 << len(props)):
        broken = [i for i, (h, c) in enumerate(restrictions) if mask & h == h and not mask & c]
        if not broken:
            allowed.add(mask)
        elif len(broken) == 1:
            needed.add(broken[0])
    assert len(needed) == len(laws)
    assert len(allowed) == 72
    assert allowed == set(study.sparse.witnesses)

    # A later choice of shorter recipes should not affect this upper bound of three summands.
    examples = (
        "labelled-cones", "initial-chains", "real-direct-sum", "refined-rational-columns",
        "rationals", "fortissimo-rows", "fence-fan", "dieudonne-plank", "cross-fan",
        "particular-point-layers", "omega-one", "cofinal-flips", "column-gap-scale",
        "branch-fan", "mad-psi-space", "discrete-naturals",
    )
    direct = {recipe_pattern(real_content, props, name)[0] for name in examples}
    assert len(direct) == 16
    pairs = {a & b for a, b in combinations(direct, 2)}
    triples = {a & b & c for a, b, c in combinations(direct, 3)}
    assert direct | pairs | triples == allowed
