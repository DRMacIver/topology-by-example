"""Tests of the generator of the Lean witnesses of the projected finite T₀ rows."""

from __future__ import annotations

import itertools
import json
from pathlib import Path
import sys

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))

import gen_finite_t0_witnesses as gen  # noqa: E402

ROOT = Path(__file__).resolve().parents[1]
FRONTIER = ROOT / "work" / "finite-poset-study" / "frontier-lean-exclusions-symmetry-claude.json"


def test_witness_data_parses_to_distinct_rows():
    witnesses = gen.parse_witnesses()
    assert len(witnesses) == 230
    words = [w.word for w in witnesses]
    assert len(set(words)) == len(words)
    assert all(0 <= w < 1 << len(gen.PROJECTED) for w in words)
    for w in witnesses:
        assert all(w.downs[j] < 1 << (j + 1) and w.downs[j] >> j & 1 for j in range(w.n))


@pytest.mark.skipif(not FRONTIER.exists(), reason="needs the study's scratch frontier report")
def test_words_are_the_allowed_projections():
    import finite_poset_gap_diagnosis as gd

    allowed = gd.allowed_projections(json.loads(FRONTIER.read_text()))
    assert {w.word for w in gen.parse_witnesses()} == allowed


def test_dismantle_and_euler_of_small_posets():
    chain = (1, 3, 7)
    steps, core = gen.dismantle(chain)
    assert core.bit_count() == 1 and len(steps) == 2
    assert gen.euler(chain) == 1
    pseudocircle = (1, 2, 7, 11)
    assert gen.dismantle(pseudocircle) == ([], 15)
    assert gen.euler(pseudocircle) == 0
    assert gen.isolated_points((1, 2, 4), 7) == [0, 1, 2]


def test_retraction_follows_the_dismantling():
    chain = (1, 3, 7)
    steps, core = gen.dismantle(chain)
    r = gen.retraction(3, steps)
    assert all(r[x] == core.bit_length() - 1 for x in range(3))


def test_isomorphism_of_relabelled_posets():
    pseudocircle = (1, 2, 7, 11)
    for perm in itertools.permutations(range(4)):
        relabelled = gen.cert.linear_extension(tuple(
            sum(1 << perm[i] for i in range(4) if pseudocircle[old] >> i & 1)
            for old in sorted(range(4), key=lambda x: perm[x])))
        iso = gen.isomorphism(pseudocircle, relabelled)
        assert iso is not None
        assert all((pseudocircle[j] >> i & 1) == (relabelled[iso[j]] >> iso[i] & 1)
                   for i in range(4) for j in range(4))
    assert gen.isomorphism(pseudocircle, (1, 3, 7, 15)) is None


def test_small_witness_text():
    witnesses = [w for w in gen.parse_witnesses() if w.n <= 3]
    emitted = gen.Generator(witnesses).emit(0, witnesses[0])
    assert f"theorem w000_realises : w000.RealisesWord {witnesses[0].word}" in emitted.text
    assert all(len(line) <= gen.WIDTH for line in emitted.text.splitlines())


@pytest.mark.integration
def test_generated_files_are_up_to_date():
    assert gen.main(["--check"]) == 0


def test_noncommuting_generators_with_central_first_symmetry():
    # The two isolated points can be swapped independently of the three leaves.
    p = gen.cert.Poset((1, 2, 4, 12, 20, 36))
    first = gen.moving_aut(p)
    assert first == (1, 0, 2, 3, 4, 5)
    assert gen.targeted_noncommuting(p, first) is None
    g, k = gen.noncommuting_generators(p)
    assert gen.cert.is_automorphism(p, g)
    assert gen.cert.is_automorphism(p, k)
    assert any(g[k[i]] != k[g[i]] for i in range(p.n))
    assert gen.noncommuting_generators(gen.cert.Poset((1, 2, 7, 11))) is None


def test_direct_maps_use_squares_for_the_circle():
    circle = next(w for w in gen.parse_witnesses() if w.downs == (1, 2, 7, 11))
    item = gen.Generator([]).emit(0, circle, direct_maps=True)
    assert "orderAutomorphismsCommute_of_involutions" in item.text


def test_compact_map_proofs_reuse_other_coordinates():
    witnesses = gen.parse_witnesses()
    triple = next(w for w in witnesses if w.downs == (1, 2, 4))
    point = next(w for w in witnesses if w.downs == (1,))
    for w in (triple, point):
        text = gen.Generator([]).emit(0, w, direct_maps=True, compact_maps=True).text
        assert "HomeoGroups.rigid_abelianHomeomorphismGroup" in text
        assert "HomeoGroups.fixedPointProperty_hfpp" in text
        assert "w000Moving" not in text
        assert "not_orderFixedPointProperty_of_lists" not in text
        assert "orderAutomorphismFixedPointProperty_of_run" not in text
        assert "orderAutomorphismsCommute_of_run" not in text
