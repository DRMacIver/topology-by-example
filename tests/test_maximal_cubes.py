"""The certificate that no recorded property extends the thirty 34-cubes."""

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
    assert maximal_cubes.check(real_content, certificate) == []


@pytest.mark.integration
def test_the_orbit_bound_is_needed(real_content, certificate):
    rest = [e for e in certificate if TORSION not in e["forbidden"]]
    left = maximal_cubes.check(real_content, rest)
    assert len(left) == 30 and {p for _, p in left} == {TORSION}


@pytest.mark.integration
def test_ch_is_used_for_two_properties_of_ten_cubes(real_content, certificate):
    known = maximal_cubes.theorems(real_content)
    free = [e for e in certificate if known.keys() >= set(e["theorems"])]
    left = maximal_cubes.check(real_content, free)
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
