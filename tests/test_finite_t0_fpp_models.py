"""Tests of the fixed-point tests and models of `tools/finite_t0_fpp_models.py`."""

from __future__ import annotations

import importlib
from itertools import product as pairs
import json
from pathlib import Path

import pytest

ROOT = Path(__file__).parents[1]
FRONTIER = ROOT / "work" / "finite-poset-study" / "deco-frontier-final.json"


@pytest.fixture(scope="module")
def tools():
    with pytest.MonkeyPatch.context() as patch:
        patch.syspath_prepend(str(ROOT / "tools"))
        yield (importlib.import_module("finite_t0_fpp_models"),
               importlib.import_module("finite_poset_constructions"),
               importlib.import_module("finite_poset_search"))


def _small_posets(search, max_points):
    for layer in search.posets_by_size(max_points):
        yield from layer


def _is_monotone(down, image):
    return all(down[image[y]] >> image[x] & 1 for y in range(len(down)) for x in
               range(len(down)) if down[y] >> x & 1)


def test_fast_sat_agrees_with_evaluator_sat(tools):
    M, C, S = tools
    count = 0
    for down in _small_posets(S, 5):
        up = S.upper_sets(down)
        assert M.fast_fixed_point_free_map(down, up) == C.sat_fixed_point_free_map(down, up)
        image = M.fixed_point_free_map_model(down)
        if image is not None:
            assert _is_monotone(down, image) and all(image[x] != x for x in range(len(down)))
        count += 1
    assert count > 60


def test_fast_sat_on_constructions(tools):
    M, C, S = tools
    for name in ("circle-model", "circle-model-plus-three-twins", "double-suspension-of-circle-model",
                 "sweep-242-plus-beat-point", "doubled-rooted-tree"):
        down = C.build(name)
        up = S.upper_sets(down)
        assert M.fast_fixed_point_free_map(down, up) == C.sat_fixed_point_free_map(down, up), name


def test_product_sat_agrees_with_generic(tools):
    M, C, S = tools
    small = [p for p in _small_posets(S, 3)] + [C.CIRCLE_4]
    for a, b in pairs(small, repeat=2):
        down = C.product_posets(a, b)
        expected = M.fast_fixed_point_free_map(down, S.upper_sets(down))
        assert M.product_fixed_point_free_map(a, b) == expected
        image = M.product_fixed_point_free_map(a, b, model=True)
        assert (image is not None) == expected
        if image is not None:
            assert _is_monotone(down, image) and all(image[x] != x for x in range(len(down)))


def test_product_of_circle_model_and_projective_plane(tools):
    M, C, _ = tools
    a, b = C.build("circle-model"), C.build(M.PROJECTIVE_PLANE)
    assert C.build(M.CIRCLE_TIMES_RP2) == C.product_posets(a, b)
    assert M.product_fixed_point_free_map(a, b, seconds=300) is False
    # the four-point circle times a point has the swap
    assert M.product_fixed_point_free_map(C.CIRCLE_4, (1,)) is True


def test_structured_test_follows_recipes(tools):
    M, C, S = tools
    wedge = {"op": "wedge", "of": [{"op": "product", "of": ["circle-4", "rooted-tree"]}, "circle-model"]}
    down = C.build(wedge)
    assert M.structured_fixed_point_free_map(wedge) == M.fast_fixed_point_free_map(down, S.upper_sets(down))
    beat = {"op": "add-beat-points", "of": {"op": "product", "of": ["circle-4", "circle-4"]}, "beats": 0}
    down = C.build(beat)
    assert M.structured_fixed_point_free_map(beat) == M.fast_fixed_point_free_map(down, S.upper_sets(down))


@pytest.mark.skipif(not FRONTIER.exists(), reason="scratch frontier report not present")
def test_target_rows(tools):
    M = tools[0]
    rows = M.target_rows(json.loads(FRONTIER.read_text()))
    assert len(rows) == 30
    assert all(r["connected"] and r["fixed-point-property"] and not r["rationally-acyclic"] for r in rows)


def test_ten_point_sphere_with_the_fixed_point_property(tools):
    M, C, S = tools
    covers = [[0, 3], [1, 3], [0, 4], [1, 4], [0, 5], [2, 5], [1, 6], [2, 6], [3, 7], [4, 7], [3, 8],
              [5, 8], [6, 8], [4, 9], [5, 9], [6, 9]]
    down = C.order_from_cover_list(10, covers)
    up = S.upper_sets(down)
    whole = (1 << 10) - 1
    assert S.beat_core(whole, down, up) == whole
    assert not M.fast_fixed_point_free_map(down, up)
    invariants = S.component_invariants(whole, down)
    assert invariants.betti == [1, 0, 1] and invariants.simply_connected


def test_eleven_point_circle_with_the_fixed_point_property(tools):
    M, C, S = tools
    down = C.order_from_cover_list(11, M.CIRCLE_ELEVEN_COVERS)
    up = S.upper_sets(down)
    whole = (1 << 11) - 1
    assert S.beat_core(whole, down, up) == whole
    assert not M.fast_fixed_point_free_map(down, up)
    assert S.find_fixed_point_free_map(down, up) is None
    invariants = S.component_invariants(whole, down)
    assert invariants.betti == [1, 1] and invariants.simply_connected is False
    assert invariants.abelian_fundamental_group and invariants.finite_fundamental_group is False


def test_random_search_runs(tools):
    M, _, _ = tools
    for hit in M.random_search(1.0, 0, 11, 12):
        assert hit["betti"][1] > 0
