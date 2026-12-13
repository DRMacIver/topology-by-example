"""Tests of the multi-target witness reducer (`tools/finite_t0_reduce.py`)."""

from __future__ import annotations

import random
import signal
import sys
import time
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))

import finite_poset_constructions as fc  # noqa: E402
import finite_t0_reduce as R  # noqa: E402
from finite_poset_search import PROPERTIES, evaluate, posets_by_size, upper_sets  # noqa: E402

ALLOWED = R.load_allowed() if R.ALLOWED.exists() else None
needs_allowed = pytest.mark.skipif(ALLOWED is None, reason="work/finite-poset-study not present")


def random_poset(n: int, p: float, rng: random.Random) -> tuple[int, ...]:
    return R.from_covers(n, [(a, b) for b in range(n) for a in range(b) if rng.random() < p])


def shuffled(down, rng: random.Random):
    perm = list(range(len(down)))
    rng.shuffle(perm)
    return R.relabel(down, perm)


SMALL = [order for layer in posets_by_size(5) for order in layer]


# ---------------------------------------------------------------- the order

def test_canonical_form_is_a_complete_invariant_on_small_posets():
    rng = random.Random(1)
    keys = {}
    for down in SMALL:
        canon = R.canonical(down)
        assert canon.exact
        assert R.is_poset(canon.down)
        # A canonical labelling is a linear extension.
        assert all(not canon.down[x] >> y & 1 or y <= x for x in range(len(down)) for y in range(len(down)))
        for _ in range(3):
            assert R.canonical(shuffled(down, rng)).key == canon.key
        keys[canon.key] = down
    assert len(keys) == len(SMALL)       # non-isomorphic posets get different keys


def test_order_is_total_and_shortlex():
    rng = random.Random(2)
    posets = SMALL + [random_poset(rng.randint(6, 14), 0.3, rng) for _ in range(40)]
    keys = sorted({R.canonical(d).key for d in posets})
    for a, b in zip(keys, keys[1:]):
        assert a < b and not b < a
        assert (a[0], a[1]) <= (b[0], b[1])
    # equal keys mean isomorphic posets (the encoding is the poset itself)
    for k in keys:
        assert R.canonical(R.down_of_encoding(k[0], k[2])).key == k


def test_canonical_on_random_relabellings():
    rng = random.Random(3)
    for _ in range(30):
        down = random_poset(rng.randint(5, 25), 0.25, rng)
        key = R.canonical(down).key
        assert R.canonical(shuffled(down, rng)).key == key


# ---------------------------------------------------------------- the passes

def _passes():
    return [R.pass_delete_block, R.pass_delete_point, R.pass_beat, R.pass_weak, R.pass_contract,
            R.pass_delete_cover, R.pass_chain_to_v, R.pass_move]


def test_passes_preserve_posetness():
    rng = random.Random(4)
    posets = [random_poset(rng.randint(3, 12), 0.35, rng) for _ in range(25)]
    posets.append(fc.build({"op": "presentation", "name": "z2"}))
    posets.append(fc.build("circle-model"))
    for down in posets:
        sp = R.Space(R.canonical(down))
        for make in _passes():
            for cand, move in make(sp, {}):
                assert R.is_poset(cand), (make.__name__, move)
                assert move in R.PRESERVED
                if make in (R.pass_delete_block, R.pass_delete_point, R.pass_beat, R.pass_weak):
                    assert len(cand) < len(down)
                if make is R.pass_contract:
                    assert len(cand) == len(down) - 1
                if make in (R.pass_delete_cover, R.pass_chain_to_v):
                    assert len(cand) == len(down) and R.relations(cand) < R.relations(sp.down)


def test_cover_contraction_checks_weak_homotopy_preservation():
    circle = R.from_covers(6, [(i, 3 + j) for i in range(3) for j in (i, (i + 1) % 3)])
    assert R.contraction_has_contractible_fibres(circle, upper_sets(circle), 0, 3)
    space = R.Space(R.canonical(circle))
    assert all(move == "weak-contract-cover" for _, move in R.pass_contract(space, {}))
    assert set(R.PRESERVED["weak-contract-cover"]) == set(R.WHI)

    minimal_circle = fc.build("circle-4")
    for lo, hi in R.covers_of(minimal_circle):
        assert not R.contraction_has_contractible_fibres(minimal_circle, upper_sets(minimal_circle),
                                                        lo, hi)


def test_deletion_classification():
    # A point with a unique lower cover and nothing above is a beat point; deleting it keeps
    # the homotopy type.
    circle = fc.build("circle-4")
    decorated = R.from_covers(5, R.covers_of(circle) + [(2, 4)])
    sp = R.Space(R.canonical(decorated))
    moves = [move for _, move in R.pass_delete_point(sp, {})]
    # The new point and the maximal point below it are both beat points.
    assert moves.count("beat-deletion") == 2 and moves.count("delete-point") == 3


def test_beat_and_weak_cores():
    rng = random.Random(5)
    for _ in range(20):
        down = random_poset(rng.randint(3, 12), 0.3, rng)
        up = upper_sets(down)
        whole = (1 << len(down)) - 1
        core = R.beat_core_mask(whole, down, up)
        weak = R.weak_core_mask(whole, down, up)
        assert weak & ~core == 0
        a = evaluate(down)
        b = evaluate(R.restrict(down, weak))
        # A weak core has the same weak-homotopy-invariant coordinates.
        for c in R.WHI:
            if a[c] is not None and b[c] is not None:
                assert a[c] == b[c], c


def test_euler_characteristic_and_chain_count():
    rng = random.Random(6)
    for _ in range(20):
        down = random_poset(rng.randint(1, 10), 0.4, rng)
        from finite_poset_search import order_complex
        simplices = order_complex((1 << len(down)) - 1, down)
        assert R.chain_count(down) == len(simplices)
        chi = sum((-1) ** (s.bit_count() - 1) for s in simplices)
        assert R.euler_characteristic(down) == chi


# ---------------------------------------------------------------- the evaluator

def evaluator(best=None, settings=None, allowed=None):
    return R.Evaluator(allowed if allowed is not None else ALLOWED, best if best is not None else {},
                       R.CoreIndex(), settings or R.Settings(sat_short=5.0, sat_long=5.0))


@needs_allowed
def test_evaluator_agrees_with_the_study_evaluator_on_small_posets():
    ev = evaluator(settings=R.Settings(theory=False))
    for down in SMALL[1:]:
        values = evaluate(down)
        sp = ev.evaluate(down)
        for c in PROPERTIES:
            if c in sp.est and values[c] is not None:
                assert sp.est[c][0] == values[c], (down, c)
        assert sp.status in ("realises", "pending")


@needs_allowed
def test_pruning_keeps_exactly_the_consistent_larger_rows():
    rng = random.Random(7)
    best = {r: (rng.randint(1, 30), 0, ()) for r in ALLOWED}
    ev = evaluator(best)
    down = fc.build("circle-4")
    sp = R.Space(R.canonical(down))
    ev.step_order(sp)
    known, vals = R.est_row(sp.est)
    expect = [r for r in ALLOWED if not (r ^ vals) & known and best[r] > sp.key]
    assert ev.alive(sp) == expect


@needs_allowed
def test_pruning_stops_evaluation():
    # Every row already has a witness with at most one point: nothing is alive.
    best = {r: (1, 0, ()) for r in ALLOWED}
    ev = evaluator(best)
    sp = ev.evaluate(fc.build("circle-4"))
    assert sp.status == "pruned"
    assert not sp.steps                    # no step ran at all
    # Only the circle's own row is alive: the first step that rules it out stops everything.
    circle_row = R.row_bits(evaluate(fc.build("circle-4")))
    other = next(r for r in ALLOWED if r != circle_row and r >> R.INDEX["connected"] & 1 == 0)
    best = {r: (1, 0, ()) for r in ALLOWED}
    best[other] = R.NO_WITNESS
    ev = evaluator(best)
    sp = ev.evaluate(fc.build("circle-4"))
    assert sp.status == "pruned"
    assert sp.steps == {"order"}


@needs_allowed
def test_carried_coordinates_are_not_recomputed():
    ev = evaluator()
    circle = fc.build("circle-model")
    parent = ev.evaluate(circle)
    assert parent.status == "realises"
    # Decorate by a beat point, then delete it again: a beat-point deletion carries the
    # homotopy coordinates and the fixed-point property.
    decorated = R.from_covers(len(circle) + 1, R.covers_of(circle) + [(0, len(circle))])
    up = upper_sets(decorated)
    assert R.is_beat_point(len(circle), (1 << len(decorated)) - 1, decorated, up)
    dec = R.Space(R.canonical(decorated), {c: (v, "stored:test") for c, v in evaluate(decorated).items()})
    reducer = R.RowReducer(R.Context(ALLOWED, {}, R.CoreIndex(), {}, R.Settings()), 0,
                           time.time() + 60, lambda e: None)
    ev2 = reducer.ev
    for move in ("beat-deletion", "weak-deletion", "delete-point"):
        ev2.cache.clear()
        ev2.profiles.clear()
        sp = reducer.candidate(circle, move, dec)
        carried = {c for c, (_, e) in sp.est.items() if e.startswith("carried:")}
        assert carried == set(R.PRESERVED[move]), move   # exactly the declared ones are carried
        for c in carried:
            assert sp.est[c][1] == f"carried:{move}:{dec.digest[:12]}"
        if move == "beat-deletion":
            assert not sp.steps & {"homology", "pi1", "core-iso", "fpp-sat-short", "fpp-sat-long", "euler",
                                   "h-space"}
        if move == "weak-deletion":
            assert "homology" not in sp.steps and "pi1" not in sp.steps
            assert not sp.est[R.FPP][1].startswith("carried")
            assert not sp.est[R.HSPACE][1].startswith("carried")


@needs_allowed
def test_pending_candidates_are_never_accepted():
    ev_settings = R.Settings(theory=False)
    down = fc.build("circle-4")
    values = evaluate(down)
    row = R.row_bits(values)
    big = R.from_covers(6, R.covers_of(down) + [(0, 4), (1, 5)])
    ctx = R.Context(ALLOWED, {}, R.CoreIndex(), {}, ev_settings)
    reducer = R.RowReducer(ctx, row, time.time() + 60, lambda e: None)
    # Remove every step that could settle the automorphism coordinates.
    reducer.ev.steps = [s for s in reducer.ev.steps if not s[0].startswith("automorphisms")]
    parent = R.Space(R.canonical(big), {c: (v, "stored:test") for c, v in evaluate(big).items()})
    sp = reducer.candidate(down, "delete-point", parent)
    assert sp.status == "pending"
    assert set(sp.unknown(PROPERTIES)) >= set(R.AUT_COORDS)
    assert not reducer.improved
    assert row in reducer.pending and reducer.pending[row][0]["digest"] == sp.digest
    assert set(reducer.pending[row][0]["unknown"]) >= set(R.AUT_COORDS)


@needs_allowed
def test_spray_is_recorded():
    # The best witness of row A is a decorated circle; deleting the decoration gives a circle,
    # which realises another row B that has no witness yet: a spray hit for B.
    circle = fc.build("circle-4")
    decorated = R.from_covers(5, R.covers_of(circle) + [(2, 4)])
    vd, vc = evaluate(decorated), evaluate(circle)
    row_a, row_b = R.row_bits(vd), R.row_bits(vc)
    assert row_a != row_b
    sp = R.Space(R.canonical(decorated), {c: (v, "stored:test") for c, v in vd.items()})
    best = {row_a: R.record_of(sp, {"pass": "stored"})}
    events = []
    reducer = R.RowReducer(R.Context(ALLOWED, best, R.CoreIndex(), {}, R.Settings()), row_a,
                           time.time() + 60, events.append)
    result = reducer.run()
    assert R.row_string(row_b) in result["improved"]
    assert any(e["event"] == "spray" and e["row"] == R.row_string(row_b) for e in result["spray"])
    assert any(e["event"] == "spray" for e in events)
    rec = result["improved"][R.row_string(row_b)]
    assert rec["n"] == 4 and rec["provenance"]["while_reducing"] == R.row_string(row_a)


# ---------------------------------------------------------------- automations

KNOWN = {
    # name: (term, simply connected, abelian, finite, torsion-free, aspherical or None if unknown)
    "circle": ("circle-4", False, True, False, True, True),
    "torus": ({"op": "product", "of": ["circle-4", "circle-4"]}, False, True, False, True, True),
    "projective-plane": ({"op": "presentation", "name": "z2"}, False, True, True, False, False),
    "klein-bottle": ({"op": "presentation", "name": "klein-bottle"}, False, False, False, True, True),
    "sphere": ({"op": "suspension", "of": "circle-4"}, True, True, True, True, False),
    "three-sphere": ({"op": "suspension", "of": {"op": "suspension", "of": "circle-4"}},
                     True, True, True, True, False),
    "binary-icosahedral": ({"op": "presentation", "name": "binary-icosahedral"}, False, False, True, False, False),
    "higman": ({"op": "presentation", "name": "higman"}, False, False, False, True, None),
    "s3": ({"op": "presentation", "name": "s3"}, False, False, True, False, False),
    "p2i-wedge": ({"op": "wedge", "of": [{"op": "presentation", "name": "binary-icosahedral"},
                                         {"op": "presentation", "name": "binary-icosahedral"}]},
                  False, False, False, False, False),
}


@needs_allowed
@pytest.mark.parametrize("name", sorted(KNOWN))
def test_automations_on_known_spaces(name):
    term, sc, ab, fin, tf, asph = KNOWN[name]
    ev = evaluator()
    pr = ev.profile(fc.build(term))
    ev.profile_homology(pr)
    ev.profile_pi1(pr)
    got = {c: pr.facts.get(c, (None,))[0] for c in R.PI1_COORDS + (R.ASPH,)}
    assert got == {"simply-connected": sc, "abelian-fundamental-group": ab,
                   "finite-fundamental-group": fin, "torsion-free-fundamental-group": tf, R.ASPH: asph}


def test_group_automations():
    def w(text, names="abcd"):
        out = []
        for ch in text:
            out.append(2 * names.index(ch.lower()) + (ch.isupper()))
        return tuple(out)

    # Todd–Coxeter orders.
    assert len(R.todd_coxeter(1, [w("aaaaa")])) == 5
    assert len(R.todd_coxeter(2, [w("aa"), w("bbb"), w("abab")])) == 6             # S3
    assert len(R.todd_coxeter(2, [w("aa"), w("bbb"), w("ababab")])) == 12           # A4
    assert len(R.todd_coxeter(2, [w("aaaa"), w("aaBB"), w("abaB")])) == 8          # quaternion
    i = fc.PRESENTATIONS["binary-icosahedral"]
    rels = [tuple(2 * (abs(x) - 1) + (x < 0) for x in r) for r in i[1]]
    assert len(R.todd_coxeter(2, rels)) == 120
    assert R.todd_coxeter(2, [w("abAB")], limit=500) is None                         # Z², infinite
    # Abelianisation.
    assert R.smith_invariants([[2, 0], [0, 3]], 2) == (0, [6])
    assert R.smith_invariants([[1, -1]], 2) == (1, [])
    assert R.smith_invariants([[2, 4], [6, 8]], 2) == (0, [2, 4])
    assert R.in_lattice([2, 4], [[1, 2]]) and not R.in_lattice([1, 1], [[1, 2], [0, 2]])
    # Proper powers, one-relator torsion, free products.
    assert R.proper_power(w("abab")) == (w("ab"), 2) and R.proper_power(w("abAB")) is None
    assert R.analyse_group(2, [w("abab")]).torsion_free is False
    assert R.analyse_group(2, [w("abAB")]).torsion_free is True
    f = R.analyse_group(2, [w("aa"), w("bbb")])                                     # Z/2 * Z/3
    assert (f.trivial, f.abelian, f.finite, f.torsion_free) == (False, False, False, False)
    f = R.analyse_group(3, [w("abAB")])                                              # Z² * Z
    assert (f.trivial, f.abelian, f.finite) == (False, False, False)
    f = R.analyse_group(2, [w("aa"), w("bb"), w("abAB")])                            # Z/2 × Z/2
    assert (f.trivial, f.abelian, f.finite, f.torsion_free) == (False, True, True, False)
    f = R.analyse_group(2, [w("abAB")])                                              # Z²
    assert f.abelian is True and f.finite is False
    # BS(1, 2) = ⟨a, b | a b a⁻¹ = b²⟩: infinite (onto Z), nonabelian by a map onto S3,
    # torsion-free (one relator, not a proper power).
    stats = {}
    f = R.analyse_group(2, [w("abABB")], stats, seconds=5)
    assert (f.trivial, f.abelian, f.finite, f.torsion_free) == (False, False, False, True)
    assert f.evidence["abelian"] == "permutation-rep" and stats["permutation-rep"] == [1, 1]
    # Torsion from a proper-power relator whose root survives in the abelianisation.
    f = R.analyse_group(2, [w("aa"), w("abAB")], seconds=5)                          # Z/2 × Z
    assert f.torsion_free is False and f.finite is False


def test_simplicial_collapse_resolves_a_three_dimensional_weak_core():
    from finite_poset_search import order_complex

    down = R.from_covers(18, [
        (3, 6), (0, 7), (4, 7), (1, 8), (5, 8), (0, 9), (1, 9), (2, 9), (3, 9),
        (4, 10), (5, 10), (2, 11), (6, 11), (3, 12), (10, 12), (6, 13), (9, 13),
        (7, 14), (8, 14), (2, 15), (10, 15), (3, 16), (15, 16), (7, 17), (8, 17),
        (9, 17), (15, 17),
    ])
    ev = R.Evaluator([], {}, R.CoreIndex())
    profile = ev.profile(down)
    _, weak, _, _ = ev.core_data(profile.canon)
    core = R.restrict(profile.canon.down, weak)
    assert R.height(core) == 3
    simplices = order_complex((1 << len(core)) - 1, core)
    graph = R.simplicial_collapse(simplices)
    assert max(map(int.bit_count, graph)) == 2
    assert len(simplices) - len(graph) == 32
    ev.profile_pi1(profile)
    assert profile.facts[R.ASPH][0] is True
    assert "elementary collapses" in profile.facts[R.ASPH][1]
    assert profile.facts["abelian-fundamental-group"][0] is False
    assert profile.facts["torsion-free-fundamental-group"][0] is True

    sphere = R.from_covers(6, [(x, y) for x in range(4) for y in range(2, 6) if x // 2 < y // 2])
    boundary = order_complex((1 << len(sphere)) - 1, sphere)
    assert R.simplicial_collapse(boundary) == boundary


def test_two_dimensional_collapse_enables_asphericity_check():
    down = R.from_covers(27, [
        (0, 5), (3, 5), (0, 6), (3, 6), (0, 7), (4, 7), (0, 8), (4, 8), (1, 9),
        (4, 9), (2, 10), (4, 10), (3, 11), (4, 11), (3, 12), (4, 12), (1, 13),
        (2, 13), (2, 14), (3, 14), (1, 15), (4, 15), (2, 16), (3, 16), (5, 17),
        (8, 17), (10, 17), (14, 17), (5, 18), (7, 18), (10, 18), (16, 18), (9, 19),
        (11, 19), (13, 19), (16, 19), (6, 20), (7, 20), (13, 20), (15, 20), (16, 20),
        (6, 21), (8, 21), (11, 21), (13, 21), (14, 21), (15, 21), (1, 22), (16, 22),
        (2, 23), (15, 23), (22, 24), (23, 24), (9, 25), (12, 25), (22, 25),
        (12, 26), (14, 26), (23, 26),
    ])
    ev = R.Evaluator([], {}, R.CoreIndex())
    profile = ev.profile(down)
    _, weak, _, _ = ev.core_data(profile.canon)
    assert R.height(R.restrict(profile.canon.down, weak)) == 3
    ev.profile_pi1(profile)
    assert profile.pres[1] == 2
    assert profile.pres[0].dropped == 0
    ev.profile_small_cancellation(profile)
    assert profile.facts[R.ASPH][0] is True
    assert "collapsed to dimension 2" in profile.facts[R.ASPH][1]


def test_relator_product_exposes_a_sphere_summand():
    # In the presence of abAB, the second loop is freely homotopic to cBC.
    a, A, b, B, c, C = range(6)
    original = R.tietze_simplify(3, [(a, b, A, B), (A, b, a, B, c, B, C)])
    assert original.dropped == 0
    shortened = R.shorten_by_relator_products(original)
    assert shortened.gens == 2 and not shortened.rels and shortened.dropped == 1


def test_aspherical_model_obstructions_use_euler_and_high_homology():
    wrong_euler = R.Profile(chi=1)
    wrong_euler.reject_aspherical_model(0, "torus")
    assert wrong_euler.facts[R.ASPH][0] is False

    wrong_homology = R.Profile(chi=0, hom=((1, ()), (2, ()), (0, ()), (1, ()), (1, ())))
    wrong_homology.reject_aspherical_model(0, "torus")
    assert wrong_homology.facts[R.ASPH][0] is False

    torsion_in_degree_two = R.Profile(chi=0, hom=((1, ()), (2, ()), (1, (2,))))
    torsion_in_degree_two.reject_aspherical_model(0, "torus")
    assert torsion_in_degree_two.facts[R.ASPH][0] is False

    matching = R.Profile(chi=0, hom=((1, ()), (2, ()), (1, ())))
    matching.reject_aspherical_model(0, "torus")
    assert R.ASPH not in matching.facts


def test_tietze_keeps_euler_characteristic():
    import finite_t0_pi1_certificates as pc
    for term in ("circle-4", {"op": "suspension", "of": "circle-4"},
                 {"op": "presentation", "name": "klein-bottle"},
                 {"op": "presentation", "name": "z2"}):
        down = R.canonical(fc.build(term)).down
        pres = pc.edge_pres(down, pc.bfs_tree(down))
        tz = R.tietze_simplify(pres.gens, pres.rels)
        chi_before = 1 - pres.gens + len(pres.rels)
        assert chi_before == R.euler_characteristic(down)      # 2-dimensional order complexes
        assert 1 - tz.gens + len(tz.rels) + tz.dropped == chi_before


def test_sat_timeout_is_enforced():
    from finite_poset_constructions import _in_child

    start = time.time()
    with pytest.raises(TimeoutError):
        _in_child(time.sleep, (5,), 0.5)
    assert time.time() - start < 3
    assert _in_child(lambda: True, (), 5) is True
    assert _in_child(lambda: False, (), 5) is False


def test_nested_rule_cpu_budget_preserves_outer_deadline():
    with R.cpu_budget(60):
        timer = signal.ITIMER_VIRTUAL
        with R.cpu_budget(5):
            assert 0 < signal.getitimer(timer)[0] <= 5.1
        assert 30 < signal.getitimer(timer)[0] <= 60.1
        with R.cpu_budget(90):
            assert 30 < signal.getitimer(timer)[0] <= 60.1


def test_time_limit():
    start = time.time()
    with pytest.raises(R.Timeout):
        with R.time_limit(0.2):
            while True:
                pass
    assert time.time() - start < 2


# ---------------------------------------------------------------- cheap filters and recipe moves

def _f2_from_integral(groups):
    """Universal coefficients: bᵢ(𝔽₂) = bᵢ + (number of 2-primary summands in Hᵢ and Hᵢ₋₁)."""
    groups = list(groups) + [(0, ())]
    two = [sum(1 for q in t if q % 2 == 0) for _, t in groups]
    return [b + two[i] + (two[i - 1] if i else 0) for i, (b, _) in enumerate(groups)]


@pytest.mark.parametrize("name", [
    "circle-4",
    {"op": "suspension", "of": "circle-4"},
    {"op": "product", "of": ["circle-4", "circle-4"]},
    {"op": "product", "of": ["circle-4", {"op": "presentation", "name": "z2"}]},
    {"op": "presentation", "name": "z2"},
])
def test_f2_betti_agrees_with_integral_homology(name):
    from finite_poset_search import order_complex
    down = R.canonical(fc.build(name)).down
    whole = (1 << len(down)) - 1
    groups = R.integral_homology(down, whole)
    b = R.f2_betti(order_complex(whole, down))
    while len(b) > 1 and b[-1] == 0:
        b.pop()
    expect = _f2_from_integral(groups)
    while len(expect) > 1 and expect[-1] == 0:
        expect.pop()
    assert b == expect


def test_f2_and_euler_filters_only_set_sound_values():
    # On every small poset, what the cheap steps establish agrees with the full evaluation.
    rng = random.Random(7)
    ev = R.Evaluator([], {}, R.CoreIndex())
    for _ in range(60):
        down = random_poset(rng.randint(3, 9), 0.4, rng)
        sp = R.Space(R.canonical(down))
        ev.step_order(sp)
        ev.step_euler(sp)
        ev.step_homology_f2(sp)
        truth = evaluate(sp.down)
        for c, (v, _) in sp.est.items():
            assert truth[c] == v, (c, down)


def test_recipe_moves_build_posets_and_carry_only_in_safe_context():
    term = {"op": "suspension", "of": {"op": "add-beat-points", "of": "circle-4", "beats": 0, "copies": 2}}
    moves = list(R.recipe_moves(term))
    kinds = {m for m, _ in moves}
    assert "recipe-drop-decoration" in kinds and "recipe-fewer-beats" in kinds
    for move, t in moves:
        down = R.build_recipe(t)
        if down is not None:
            assert R.is_poset(down)
    # Under a wedge the decoration is not dropped with a carry.
    wedged = {"op": "wedge", "of": [{"op": "add-beat-points", "of": "circle-4", "beats": 0}, "circle-4"]}
    assert all(m != "recipe-drop-decoration" for m, _ in R.recipe_moves(wedged))
    assert R.PRESERVED["recipe-drop-summand"] == () and R.PRESERVED["recipe-swap-piece"] == ()


def test_recipe_decoration_drop_preserves_carried_coordinates():
    term = {"op": "suspension", "of": {"op": "add-beat-points", "of": "circle-4", "beats": 0, "copies": 2}}
    before = evaluate(R.canonical(R.build_recipe(term)).down)
    for move, t in R.recipe_moves(term):
        if R.PRESERVED[move]:
            after = evaluate(R.canonical(R.build_recipe(t)).down)
            assert all(before[c] == after[c] for c in R.PRESERVED[move]), move


# ---------------------------------------------------------------- the rule modules (tier 2)

def _rule_evaluator(**kw):
    return R.Evaluator(ALLOWED, {}, R.CoreIndex(),
                       R.Settings(sat_short=1.0, sat_long=1.0, aut_long=5.0, **kw), {})


@needs_allowed
def test_rule_steps_are_registered_cheapest_first():
    names = [s[0] for s in _rule_evaluator().steps]
    i = names.index("fpp-sat-short")
    assert names[i + 1:i + 1 + len(R.RULE_STEPS)] == list(R.RULE_STEPS)
    assert names.index("automorphisms-long") > i + len(R.RULE_STEPS)
    assert not set(R.RULE_STEPS) & {s[0] for s in _rule_evaluator(rules=False).steps}


# ⟨a, b | b⁻¹a⁻¹ba⁻²b⁻¹aba⟩ (sampler letters ±(i + 1)): the reducer alone leaves "abelian π₁"
# undecided on the beat core of its presentation complex; R13 (two generators, one relator)
# decides it from the digest-checked recipe.
ONE_RELATOR = [[-2, -1, 2, -1, -1, -2, 1, 2, 1]]


@needs_allowed
def test_rule_steps_run_and_settle_with_the_recipe():
    import finite_t0_random as T
    down = T.beat_core(fc.presentation_complex(2, ONE_RELATOR))
    origin = {"generator": "presentation", "index": 0, "seed": 1, "candidate": "beat-core",
              "params": {"gens": 2, "relators": ONE_RELATOR}}
    sp = _rule_evaluator(rules=False).evaluate(down)
    assert sp.status == "pending" and sp.unknown(PROPERTIES) == ["abelian-fundamental-group"]
    ev = _rule_evaluator()
    sp = ev.evaluate(down, sample_origin=origin)
    assert sp.status == "realises"
    value, why = sp.est["abelian-fundamental-group"]
    assert value is False and why.startswith("tier2:rules-groups") and "R13" in why
    assert ev.stats["checks"]["rules-groups"][1] >= 1
    assert not ev.contradictions
    # A recipe that does not rebuild this poset is not used.
    wrong = {**origin, "params": {"gens": 2, "relators": [[1, 2, -1, -2]]}}
    sp = _rule_evaluator().evaluate(down, sample_origin=wrong)
    assert "abelian-fundamental-group" not in sp.est or \
        "R13" not in sp.est["abelian-fundamental-group"][1] or "recipe" not in \
        sp.est["abelian-fundamental-group"][1]


@needs_allowed
def test_rule_steps_never_override_established_values(monkeypatch):
    torus = fc.product_posets(fc.CIRCLE_4, fc.CIRCLE_4)

    def prepared(**kw):
        ev = _rule_evaluator(**kw)
        sp = ev.space(torus)
        pr = ev.profile(sp.down, sp.canon)
        ev.profile_homology(pr)
        pr.done.add("pi1")
        for c in R.PI1_COORDS + (R.ASPH,):
            pr.facts.pop(c, None)
            sp.est.pop(c, None)
        sp.est["abelian-fundamental-group"] = (True, "established:test")
        return ev, sp, pr

    wrong = ({"abelian-fundamental-group": (False, "wrong"), R.ASPH: (True, "fine")}, [])
    monkeypatch.setattr(R.Evaluator, "call_rule_module", lambda self, *a: wrong)
    ev, sp, pr = prepared()
    ev.step_rules(sp, "rules-groups")
    assert sp.est["abelian-fundamental-group"] == (True, "established:test")
    assert R.ASPH not in pr.facts and R.ASPH not in sp.est     # the whole result is discarded
    assert ev.contradictions[-1]["kind"] == "rule" and ev.stats["rule-contradictions"] == 1
    ev, sp, pr = prepared(strict_rules=True)
    with pytest.raises(R.RuleContradiction):
        ev.step_rules(sp, "rules-groups")
    # A consistent result is used, with its provenance.
    good = ({"abelian-fundamental-group": (True, "agrees"), R.ASPH: (True, "fine")}, [])
    monkeypatch.setattr(R.Evaluator, "call_rule_module", lambda self, *a: good)
    ev, sp, pr = prepared()
    ev.step_rules(sp, "rules-groups")
    assert sp.est[R.ASPH] == (True, "tier2:rules-groups: fine")
    assert sp.est["abelian-fundamental-group"] == (True, "established:test")
    assert not ev.contradictions


@needs_allowed
def test_adopt_accepts_only_smaller_fully_established_witnesses():
    circle = fc.CIRCLE_4
    ev = _rule_evaluator()
    sp = ev.evaluate(circle)
    assert sp.status == "realises"
    r = sp.row()
    best: dict = {}
    index = R.CoreIndex()
    items = [("a#0", {"n": 4, "covers": R.covers_of(circle), "row": R.row_string(r)}),
             ("a#1", {"n": 4, "covers": R.covers_of(circle)}),                  # a duplicate
             ("a#2", {"n": 4, "covers": R.covers_of(circle), "row": "1" * 32})]  # a wrong claim
    ev = R.Evaluator(ALLOWED, {}, index, R.Settings(sat_short=1.0, sat_long=1.0), {})
    rep = R.adopt_items(items, ev, best, index)
    assert [a["source"] for a in rep["accepted"]] == ["a#0"]
    assert best[r]["digest"] == sp.digest and best[r]["provenance"]["pass"] == "adopt"
    reasons = {x["source"]: x["reason"] for x in rep["rejected"]}
    assert reasons["a#1"].startswith("not smaller")
    assert reasons["a#2"] in ("row mismatch", "not smaller than the best of any consistent row")
    # The origin is kept on the record and restored with it.
    origin = {"generator": "presentation", "index": 0, "seed": 1, "candidate": "raw",
              "params": {"gens": 1, "relators": []}}
    sp2 = ev.space(fc.CIRCLE_4)
    sp2.sample_origin = origin
    assert R.space_of_record(R.record_of(sp2, {})).sample_origin == origin


def test_deferred_candidate_is_skipped_before_evaluation(monkeypatch):
    order = fc.relabel(R.from_covers(3, [(0, 2), (1, 2)]))
    digest = R.canonical(order).digest
    monkeypatch.setattr(R, "DEFERRED_DIGESTS", {digest})
    ev = R.Evaluator([], {}, R.CoreIndex())
    sp = ev.evaluate(shuffled(order, random.Random(7)))
    assert sp.status == "deferred"
    assert ev.stats == {}
    assert ev.cache == {}

    archived = {"digest": digest}
    active = {"digest": R.canonical(R.from_covers(2, [(0, 1)])).digest}
    pending = {"rows": {"001": [archived], "010": [archived, active]}}
    assert R.active_pending(pending) == {"rows": {"010": [active]}}
