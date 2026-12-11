"""Checks of the beat-point decoration machinery and the fast decoration evaluator."""

import importlib
from pathlib import Path
import random

import pytest


@pytest.fixture(scope="module")
def tools():
    path = str(Path(__file__).parents[1] / "tools")
    with pytest.MonkeyPatch.context() as patch:
        patch.syspath_prepend(path)
        yield (importlib.import_module("finite_poset_search"),
               importlib.import_module("finite_poset_constructions"),
               importlib.import_module("finite_poset_decorate"))


def test_decoration_values_match_evaluate(tools):
    search, _, _ = tools
    for layer in search.posets_by_size(6):
        for order in layer:
            full = search.evaluate(order)
            local = search.decoration_values(order)
            assert all(local[p] == full[p] for p in local)
            assert set(search.DECORATION_PROPERTIES) | set(search.CORE_INVARIANT) == set(search.PROPERTIES)


def test_automorphism_generators_match_enumeration(tools):
    search, _, _ = tools
    for n, layer in enumerate(search.posets_by_size(6)):
        for order in layer:
            up = search.upper_sets(order)
            assert (search.automorphism_properties(order, up)
                    == search.automorphism_properties_by_enumeration(order, up))
            _, lengths = search.automorphism_generators(order, up)
            size = 1
            for length in lengths:
                size *= length
            assert size == sum(1 for _ in search.automorphisms(order, up))


def test_automorphism_properties_on_symmetric_examples(tools):
    search, constructions, _ = tools
    # Six twins below one point: the symmetric group S₆, nonabelian; the top is always fixed.
    order = tuple([1 << i for i in range(6)] + [(1 << 7) - 1])
    assert search.automorphism_properties(order, search.upper_sets(order)) == (False, False, True)
    # Without the top, a 6-cycle is a derangement.
    assert search.automorphism_properties(order[:6], search.upper_sets(order[:6])) == (False, False, False)
    # The disjoint union of eight four-point circles: a large group, closed off by backtracking.
    union = constructions.disjoint(*[constructions.CIRCLE_4] * 8)
    gens, lengths = search.automorphism_generators(union, search.upper_sets(union))
    size = 1
    for length in lengths:
        size *= length
    assert size == 40320 * 4 ** 8  # S₈ permuting eight copies of the Klein four-group
    assert search.automorphism_properties(union, search.upper_sets(union)) == (False, False, False)


def test_beat_steps_keep_the_core(tools):
    search, constructions, _ = tools
    circle = constructions.CIRCLE_4
    steps = [{"above": 2, "under": []}, {"below": 0, "over": []}, {"above": 0, "under": [2]},
             {"below": 3, "over": [0]}, {"remove": 4}]
    lower, alive = constructions.beat_steps(circle, steps)
    assert alive.bit_count() == 7
    order = constructions.beat_extension(circle, steps)
    up = search.upper_sets(order)
    core = search.beat_core((1 << len(order)) - 1, order, up)
    assert core.bit_count() == 4
    with pytest.raises(ValueError):  # point 2 is not a beat point of the circle
        constructions.beat_steps(circle, [{"remove": 2}])
    with pytest.raises(ValueError):  # 3 is not strictly above 2
        constructions.beat_steps(circle, [{"above": 2, "under": [3]}])


def test_states_replay_from_their_recipes(tools):
    search, constructions, decorate = tools
    rng = random.Random(3)
    state = decorate.State.of("circle-4", "circle-4")
    for _ in range(12):
        sigma = decorate.state_automorphism(state, fixed_point_free=True, rng=rng)
        step = decorate.random_step(state, rng)
        child = state.apply(decorate.orbit_steps(step, sigma) if sigma and rng.random() < 0.5 else [step])
        if child is not None:
            state = child
        if rng.random() < 0.3 and state.beat_points():
            state = state.apply([{"remove": rng.choice(state.beat_points())}]) or state
        order, _ = state.order()
        built = constructions.build(state.recipe())
        assert search.canonical_key(built) == search.canonical_key(order)
        up = search.upper_sets(built)
        assert search.beat_core((1 << len(built)) - 1, built, up).bit_count() == 4


def test_orbit_insertions_keep_the_automorphism(tools):
    search, _, decorate = tools
    rng = random.Random(0)
    state = decorate.State.of("circle-4", "circle-4")
    sigma = decorate.state_automorphism(state, fixed_point_free=True, rng=rng)
    assert sigma is not None
    child = state.apply(decorate.orbit_steps({"above": 0, "under": []}, sigma))
    order, _ = child.order()
    assert search.decoration_values(order)["homeomorphism-fixed-point-property"] is False


def test_rigidify_reaches_a_rigid_space(tools):
    search, _, decorate = tools
    state = decorate.State.of("circle-4", "circle-4")
    for gadget in decorate.GADGETS:
        stages = list(decorate.rigidify(state, gadget))
        assert stages
        order, _ = stages[-1].order()
        assert search.decoration_values(order)["rigid"]


def test_search_key_finds_and_verifies_a_decoration(tools):
    search, constructions, decorate = tools
    base = decorate.Base("circle-4", "circle-4", search.evaluate(constructions.CIRCLE_4), 4)
    # A rigid semiregular circle, as a target row.
    target_order = constructions.beat_extension(constructions.CIRCLE_4, [
        {"above": 2, "under": []}, {"above": 0, "under": []}, {"above": 5, "under": []}])
    target = search.evaluate(target_order)
    result = decorate.search_key(decorate.key_of(target), [target], [base], seconds=5, seed=0)
    assert result["found"] == 1 and not result["failures"]
    witness = result["witnesses"][0]
    assert witness["values"] == target
    rebuilt = constructions.build(witness["recipe"])
    assert search.evaluate(rebuilt) == target


def test_wedge_at_minimal_points_keeps_dimension_one(tools):
    search, constructions, decorate = tools
    s2 = {"op": "suspension", "of": "circle-4"}
    plain = {"op": "wedge", "of": [s2, s2]}
    low = decorate.min_wedge(s2, s2)
    assert not search.decoration_values(constructions.build(plain))["dim-at-most-one"]
    row = constructions.full_row(low)  # raises if a derived coordinate disagrees with the evaluator
    assert row["values"]["dim-at-most-one"] and row["values"]["simply-connected"]
    assert row["components"] == constructions.full_row(plain)["components"]


def test_doubling_keeps_the_key_of_a_disconnected_space(tools):
    search, constructions, decorate = tools
    union = {"op": "disjoint-union", "of": ["circle-4", {"op": "suspension", "of": "circle-4"}]}
    doubled = {"op": "disjoint-union", "of": [union, union]}
    one, two = constructions.full_row(union)["values"], constructions.full_row(doubled)["values"]
    assert decorate.key_of(one) == decorate.key_of(two)
    assert not two["homeomorphism-fixed-point-property"]
