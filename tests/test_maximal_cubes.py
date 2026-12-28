"""The certificates that no formerly counted property extends the sixty orbit 34-cubes."""

import json
from pathlib import Path
import sys

import pytest

sys.path.insert(0, str(Path(__file__).parents[1] / "tools"))
import maximal_cubes  # noqa: E402

TORSION = "torsion-homeomorphism-group"


@pytest.fixture(scope="module")
def certificate():
    return json.loads(maximal_cubes.CERTIFICATE.read_text())


@pytest.mark.integration
def test_no_property_extends_the_cubes(real_content, certificate):
    scope = maximal_cubes.scope(real_content)
    assert len(scope) == 312 and scope <= real_content.properties.keys()
    assert len(scope - real_content.counted_properties.keys()) == 39
    assert {"k-analytic", "nodec"}.isdisjoint(scope)
    assert maximal_cubes.check(real_content, certificate) == []


@pytest.mark.integration
def test_additional_coordinates(real_content):
    # This supplement concerns properties that were never in the certificate's scope.
    family = maximal_cubes.cubes() + maximal_cubes.weight_cubes() + maximal_cubes.tight_cubes(weight=True)
    supplement = json.loads(maximal_cubes.EXPANSION.read_text())
    rules = maximal_cubes.theorems(real_content)
    assert all(set(entry["theorems"]) <= rules.keys() for entry in supplement)
    extra = set(maximal_cubes.EXPANSION.with_name("properties.txt").read_text().split()) | {"k-analytic"}
    assert extra.isdisjoint(maximal_cubes.scope(real_content))
    left = maximal_cubes.check(real_content, supplement, family, coordinates=extra)
    gaps = {"almost-p-space", "compact-sets-countable", "contains-cantor-set", "countable-type",
            "pointwise-countable-type", "quasi-regular", "small-diagonal"}
    assert set(left) == {(q, p) for q in family for p in gaps}


@pytest.mark.integration
def test_weight_exclusions(real_content, certificate):
    family = maximal_cubes.weight_cubes()
    assert not set(family) & set(maximal_cubes.cubes() + maximal_cubes.tight_cubes())
    more = json.loads(maximal_cubes.WEIGHT_SUPPLEMENT.read_text())
    known = maximal_cubes.theorems(real_content)
    assert all(known.keys() >= set(e["theorems"]) for e in more)
    assert maximal_cubes.check(real_content, certificate + more, family) == []
    fresh = maximal_cubes.weight_supplement(real_content, certificate)
    assert maximal_cubes.check(real_content, certificate + fresh, family) == []


@pytest.mark.integration
def test_the_orbit_bound_is_needed(real_content, certificate):
    rest = [e for e in certificate if TORSION not in e["forbidden"]]
    left = maximal_cubes.check(real_content, rest)
    assert len(left) == 30 and {p for _, p in left} == {TORSION}


@pytest.mark.integration
@pytest.mark.parametrize("weight", [False, True])
def test_ch_is_used_for_two_properties_of_ten_cubes(real_content, certificate, weight):
    family = maximal_cubes.cubes()
    if weight:
        family = maximal_cubes.weight_cubes()
        certificate = certificate + json.loads(maximal_cubes.WEIGHT_SUPPLEMENT.read_text())
    known = maximal_cubes.theorems(real_content)
    free = [e for e in certificate if known.keys() >= set(e["theorems"])]
    left = maximal_cubes.check(real_content, free, family)
    assert len(left) == 20
    assert {p for _, p in left} == {"pseudonormal", "van-douwen-d-space"}
    assert all("closed-discrete-continuum" in q for q, _ in left)


@pytest.mark.integration
def test_a_pattern_needs_its_theorems(real_content, certificate):
    entry = next(e for e in certificate if TORSION in e["forbidden"])
    with pytest.raises(ValueError, match="not excluded"):
        maximal_cubes.check(real_content, [{**entry, "theorems": []}])
    with pytest.raises(ValueError, match="not a Lean implication"):
        maximal_cubes.check(real_content, [{**entry, "theorems": ["no-such-theorem"]}])


@pytest.mark.integration
def test_scope_keeps_the_properties_dropped_from_the_bounds(real_content):
    assert {"cardinality-at-most-2-to-c", "closed-discrete-continuum"} <= maximal_cubes.scope(real_content)
    assert "k-analytic" not in maximal_cubes.scope(real_content)
