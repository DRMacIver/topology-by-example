"""The twelve 34-cubes with countable tightness, which no formerly counted property extends."""

import json
from pathlib import Path
import sys

import pytest

from topology_by_example.cube_recipes import replay_many
from topology_by_example.profile_dag import OperatorEngine, extract_theory_cnf

sys.path.insert(0, str(Path(__file__).parents[1] / "tools"))
import maximal_cubes  # noqa: E402


@pytest.fixture(scope="module")
def certificate():
    return json.loads(maximal_cubes.TIGHT_CERTIFICATE.read_text())


@pytest.fixture(scope="module")
def combined(certificate):
    return (certificate + json.loads(maximal_cubes.CERTIFICATE.read_text())
            + json.loads(maximal_cubes.WEIGHT_SUPPLEMENT.read_text()))


@pytest.mark.integration
def test_the_cubes_are_full(real_content):
    certificates = maximal_cubes.tight_certificates(weight=True)
    family = maximal_cubes.tight_cubes(weight=True)
    density = set(maximal_cubes.tight_cubes())
    assert len(density) == 6 and {len(q) for q in family} == {34}
    assert len(set(family)) == 12
    assert set(family) == density | {q - {"density-at-most-c"} | {"weight-at-most-c"} for q in density}
    assert not set(family) & set(maximal_cubes.cubes() + maximal_cubes.weight_cubes())
    with OperatorEngine(real_content, extract_theory_cnf(real_content)) as engine:
        for q, signs in zip(family, replay_many(engine, certificates), strict=True):
            assert signs.keys() == q


@pytest.mark.integration
def test_no_historical_coordinate_extends_the_cubes(real_content, certificate, combined):
    assert maximal_cubes.check(real_content, certificate, maximal_cubes.tight_cubes()) == []
    assert maximal_cubes.check(real_content, combined, maximal_cubes.tight_cubes(weight=True)) == []


@pytest.mark.integration
def test_pfa_is_needed_only_for_pseudoradial(real_content, combined):
    known = maximal_cubes.theorems(real_content, maximal_cubes.CH)
    others = [e for e in combined if known.keys() >= set(e["theorems"])]
    assert len(others) == len(combined) - 1
    left = maximal_cubes.check(real_content, others, maximal_cubes.tight_cubes(weight=True))
    assert len(left) == 12 and {p for _, p in left} == {"pseudoradial"}


def test_axiom_contexts_are_not_combined(real_content, certificate):
    ch = next(t for t, h in real_content.theorems.items() if tuple(h.axioms) == ("ch",)
              and t in maximal_cubes.theorems(real_content, maximal_cubes.CH))
    mixed = dict(certificate[-1], theorems=[*certificate[-1]["theorems"], ch])
    with pytest.raises(ValueError, match="not a Lean implication"):
        maximal_cubes.check(real_content, [mixed], maximal_cubes.tight_cubes())
