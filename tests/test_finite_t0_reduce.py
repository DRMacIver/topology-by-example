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
from finite_poset_search import evaluate, posets_by_size, upper_sets  # noqa: E402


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


def _isomorphic(a, b) -> bool:
    """Whether two posets are isomorphic, by matching their points one after another in every way
    that keeps the order: nothing here is shared with ``canonical``."""
    n = len(a)
    if n != len(b):
        return False
    less = lambda down, x, y: down[y] >> x & 1

    def extend(image: list[int]) -> bool:
        x = len(image)
        if x == n:
            return True
        return any(
            all(less(a, x, y) == less(b, v, image[y]) and less(a, y, x) == less(b, image[y], v) for y in range(x))
            and extend([*image, v])
            for v in range(n) if v not in image)

    return extend([])


def test_canonical_forms_tell_isomorphism():
    """Two posets have one canonical form exactly when a search for an isomorphism finds one:
    random pairs of small posets with as many relations, half of them alike but for a cover."""
    rng = random.Random(1680)
    same = different = 0
    for _ in range(1500):
        n = rng.randint(4, 8)
        covers = [(x, y) for y in range(n) for x in range(y) if rng.random() < rng.choice([.2, .4])]
        a = R.from_covers(n, covers)
        if rng.random() < .3:
            b = a
        elif covers:  # (one relation moved)
            moved = list(covers)
            moved[rng.randrange(len(moved))] = tuple(sorted(rng.sample(range(n), 2)))
            b = R.from_covers(n, moved)
        else:
            b = random_poset(n, .3, rng)
        b = shuffled(b, rng)
        ca, cb = R.canonical(a), R.canonical(b)
        assert ca.exact and cb.exact
        # each form is the poset it was made from, relabelled
        assert _isomorphic(a, ca.down) and R.down_of_encoding(n, ca.encoding) == ca.down
        alike = _isomorphic(a, b)
        assert (ca.key == cb.key) == alike == (ca.down == cb.down), (a, b)
        same += alike
        different += not alike and R.relations(a) == R.relations(b)
    assert same > 400 and different > 100, (same, different)


@pytest.mark.skipif(R._NATIVE_CANONICAL is None, reason="needs the native kernels")
def test_native_poset_kernels_agree_with_python(monkeypatch):
    """``canonical`` (cut short by its budget or not), ``upper_sets``, ``refinement`` and
    ``component_invariants`` in Rust give what their Python forms give, on posets of fewer and of
    more than 64 points and on face posets of complexes with torsion and relators."""
    import finite_poset_search as search
    from topology_by_example import _query

    rng = random.Random(1681)
    posets = [(), (1,), tuple(1 << i for i in range(66)), tuple((2 << i) - 1 for i in range(66))]
    posets += [shuffled(random_poset(rng.randint(1, 14), rng.choice([.1, .25, .5]), rng), rng) for _ in range(300)]
    posets += [shuffled(random_poset(rng.randint(60, 72), rng.choice([.02, .05]), rng), rng) for _ in range(12)]
    plane = [(0, 1, 2), (0, 1, 3), (0, 2, 4), (0, 3, 5), (0, 4, 5), (1, 2, 5), (1, 3, 4), (1, 4, 5), (2, 3, 4), (2, 3, 5)]
    surfaces = [plane] + [rng.sample([(a, b, c) for a in range(7) for b in range(a) for c in range(b)], rng.randint(6, 16))
                          for _ in range(40)]
    faces = []
    for facets in surfaces:
        masks = sorted({m for f in facets for m in range(1, 128) if all(v in f for v in search.bits(m))})
        faces.append(shuffled(tuple(sum(1 << i for i, v in enumerate(masks) if v & m == v) for m in masks), rng))

    def answers():
        out = []
        for down in posets + faces:
            up = search.upper_sets(down)
            out.append((up, search.refinement(down, up)))
            for budget in (4000,) if len(down) > 40 else (4000, 5, 1):
                out.append(R.canonical(down, budget))
        for down in [*posets[4:304], *faces]:
            out.append(search.component_invariants((1 << len(down)) - 1, down))
            some = rng.randrange(1, 1 << len(down))
            out.append((some, search.component_invariants(some, down)))
        return out

    state = rng.getstate()
    native = answers()
    presentations = [_query.poset_component_algebra(len(d), d, (1 << len(d)) - 1) for d in faces]
    monkeypatch.setattr(R, "_NATIVE_CANONICAL", None)
    monkeypatch.setattr(search, "_NATIVE_UPPER_SETS", None)
    monkeypatch.setattr(search, "_NATIVE_REFINEMENT", None)
    monkeypatch.delattr(_query, "poset_component_algebra")
    rng.setstate(state)
    assert native == answers()
    related = twisted = 0
    for down, (betti, torsion, generators, relators) in zip(faces, presentations, strict=True):
        core = search.simplicial_core(search.order_complex((1 << len(down)) - 1, down))
        assert (list(betti), [bool(t) for t in torsion]) == search.homology(core)
        names, words = search.fundamental_presentation(core)
        assert (generators, [tuple(w) for w in relators]) == (len(names), words)
        related += bool(words)
        twisted += any(torsion)
    assert related and twisted, (related, twisted)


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


# ---------------------------------------------------------------- automations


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
        _in_child(time.sleep, (5,), 0.06)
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
        with R.time_limit(0.04):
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


def test_native_todd_coxeter_is_the_reference():
    """The Rust coset enumeration (``_query.todd_coxeter``) against the Python procedure
    (``todd_coxeter_reference``): the same table, entry for entry, or ``None`` alike, on random
    presentations (finite groups, infinite ones that reach the limit, empty and trivial relators)
    and on known groups."""
    import random

    if R._NATIVE_TODD_COXETER is None:
        pytest.skip("the extension lacks the coset enumeration kernel")
    rng = random.Random(4)
    finite = 0
    cases = [(1, [(0,) * 5], 3000), (2, [(0, 2, 1, 3)], 500), (0, [], 10), (1, [], 10), (1, [()], 10)]
    for _ in range(300):
        gens = rng.choice([1, 2, 2, 2, 3])
        rels = [R.free_reduce(rng.randrange(2 * gens) for _ in range(rng.randint(0, 8)))
                for _ in range(rng.choice([1, 2, 2, 3, 4]))]
        cases.append((gens, rels, rng.choice([5, 60, 400, 1500])))
    for gens, rels, limit in cases:
        expected = R.todd_coxeter_reference(gens, rels, limit)
        assert R.todd_coxeter(gens, rels, limit) == expected, (gens, rels, limit)
        finite += expected is not None and len(expected) > 1
    assert 30 < finite < len(cases) - 30
    with pytest.raises(IndexError):
        R.todd_coxeter(1, [(2,)])
