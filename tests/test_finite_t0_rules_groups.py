"""Tests of tools/finite_t0_rules_groups.py on known groups and presentation complexes."""
from __future__ import annotations

import random
import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))

import finite_t0_reduce as red  # noqa: E402
import finite_t0_rules_groups as rg  # noqa: E402

W = rg.letters_to_word
SC, AB, FIN, TF, ASPH = rg.COORDS


def facts(gens, relators, **kw):
    """settle() on the bare group (relators in ±(i+1) letters), via the 'tietze' input."""
    return {c: v for c, (v, _) in rg.settle({"tietze": (gens, [W(r) for r in relators])},
                                            **kw).items()}


def test_trivial_balanced():
    # ⟨a, b | a b a⁻¹ b⁻², b a b⁻¹ a⁻²⟩ is trivial.
    f = facts(2, [[1, 2, -1, -2, -2], [2, 1, -2, -1, -1]])
    assert f[SC] is True and f[AB] is True and f[FIN] is True and f[TF] is True


def test_free_groups():
    assert facts(1, []) == {TF: True, SC: False, AB: True, FIN: False}
    f = facts(2, [])
    assert f[AB] is False and f[FIN] is False and f[TF] is True


def test_z_and_z2_one_relator():
    # Z²: the commutator.
    f = facts(2, [[1, 2, -1, -2]])
    assert f[AB] is True and f[TF] is True and f[FIN] is False
    # ℤ: a primitive relator (image of b under automorphisms) is abelian (R13).
    rng = random.Random(1)
    autos = rg.whitehead_rank2()
    for _ in range(30):
        w = (2,)
        for _ in range(4):
            w = red.cyclic_reduce(rg.apply_aut(rng.choice(autos), w))
        if not w:
            continue
        assert rg.two_generator_one_relator_abelian(w)[0] is True
    # An automorphic image of [a, b] is abelian (ℤ²).
    w = red.cyclic_reduce(rg.apply_aut(autos[0], rg.apply_aut(autos[5], (0, 2, 1, 3))))
    assert rg.two_generator_one_relator_abelian(w)[0] is True


def test_baumslag_solitar_and_surface():
    # BS(1, 2) = ⟨a, b | b a b⁻¹ a⁻²⟩: nonabelian (R13), torsion-free, infinite.
    f = facts(2, [[2, 1, -2, -1, -1]])
    assert f[AB] is False and f[TF] is True and f[FIN] is False
    # The genus-2 surface group: four generators, one relator.
    f = facts(4, [[1, 2, -1, -2, 3, 4, -3, -4]])
    assert f[AB] is False and f[TF] is True and f[FIN] is False and f[SC] is False


def test_finite_groups():
    # S₃ = ⟨a, b | a², b³, (ab)²⟩.
    f = facts(2, [[1, 1], [2, 2, 2], [1, 2, 1, 2]])
    assert f == {**f, SC: False, AB: False, FIN: True, TF: False, ASPH: False}
    # The binary icosahedral group ⟨s, t | s³ = t⁵ = (st)²⟩ (order 120, nonabelian).
    f = facts(2, [[1, 1, 1, -2, -2, -2, -2, -2], [1, 1, 1, -2, -1, -2, -1]])
    assert f[FIN] is True and f[AB] is False and f[TF] is False and f[SC] is False
    # ℤ/29 ⋊ ℤ/7 as found among the pending candidates (R12: index 29, ⟨b⟩ ≅ ℤ/7).
    out = rg.Out()
    info = rg.cyclic_subgroup_rules(out, 2, [W([1, 2, 1, -2, -2, 1, 1]),
                                             W([-2, 1, 2, 2, -1, 2, -1])], "test")
    assert info["order"] == 203 and out.get(AB) is False and out.get(TF) is False


def test_one_relator_with_torsion():
    f = facts(2, [[1, 2, 1, 2, 1, 2]])            # (ab)³: ℤ/3 ∗ ℤ
    assert f[TF] is False and f[ASPH] is False


def test_reidemeister_schreier():
    # F₂ and its index-2 subgroups: rank 3 (Schreier: 1 + 2(2 − 1)).
    rels: list = []
    table = [[1, 1, 0, 0], [0, 0, 1, 1]]          # a swaps the cosets, b fixes them
    assert rg.reidemeister_schreier_h1(2, rels, table) == (3, [])
    # S₃ on three points: the stabiliser is ℤ/2.
    s3 = [W([1, 1]), W([2, 2, 2]), W([1, 2, 1, 2])]
    t = rg.coset_enumerate(2, s3, [(0,)])
    assert len(t) == 3
    assert rg.reidemeister_schreier_h1(2, s3, t) == (0, [2])
    # ℤ²: index-3 subgroup ⟨a, b³⟩ ≅ ℤ².
    z2 = [W([1, 2, -1, -2])]
    t = rg.coset_enumerate(2, z2, [(0,), (2, 2, 2)])
    assert len(t) == 3 and rg.reidemeister_schreier_h1(2, z2, t) == (2, [])


def test_cyclic_subgroup_virtually_z_with_torsion():
    # The infinite dihedral group as ⟨a, b | a², (ab)²⟩: ⟨a⟩ has infinite index (the bounded
    # enumeration gives up), ⟨b⟩ has index 2 and is ℤ; the abelianisation ℤ/2 ⊕ ℤ/2 is not ℤ, so
    # the group has torsion.
    out = rg.Out()
    rels = [W([1, 1]), W([1, 2, 1, 2])]
    rg.cyclic_subgroup_rules(out, 2, rels, "test", limit=5000, seconds=5)
    assert out.get(FIN) is False and out.get(TF) is False


def test_whitehead_examples():
    assert rg.two_generator_one_relator_abelian(W([-2, -1, 2, -1, -1, -2, 1, 2, 1]))[0] is False
    assert rg.whitehead_minimise(W([1, 2, 2])) in {(0,), (1,), (2,), (3,)}


def test_weight_test():
    assert rg.weight_test(4, [W([1, 2, -1, -2, 3, 4, -3, -4])]) is not None
    assert rg.weight_test(2, [W([1, 2, -1, -2])]) is not None
    # ⟨a, b | a, b, ab⟩: the complex is ≃ S² (not aspherical); the test must fail.
    assert rg.weight_test(2, [W([1]), W([2]), W([1, 2])]) is None
    # Proper powers are excluded.
    assert rg.weight_test(2, [W([1, 1]), W([2, 2, 2]), W([1, 2, 1, 2])]) is None


def test_weight_test_never_on_finite_nontrivial():
    """Soundness scan: no presentation passing the weight test has a finite nontrivial group
    (an aspherical 2-complex has torsion-free π₁)."""
    rng = random.Random(7)
    hits = 0
    for _ in range(150):
        rels = []
        for _ in range(rng.choice((2, 3))):
            L = rng.randint(3, 8)
            w = tuple(rng.choice((1, 2, -1, -2)) for _ in range(L))
            rels.append(W(w))
        rels, _ = rg.normalise(2, rels)
        if not rels:
            continue
        if rg.weight_test(2, rels) is None:
            continue
        hits += 1
        table = red.todd_coxeter(2, rels, limit=2000)
        assert table is None or len(table) == 1
    assert hits >= 1


def test_weight_test_can_certify_an_obstruction_from_another_model():
    relators = [[4, 2, 5, 3, 4], [5, 0, 0, 4, 1],
                [2, 6, 6, 3, 7, 7, 2], [6, 6, 0, 7, 7, 1, 6, 6]]
    obstruction = "integral homology above degree 2"
    known = {rg.SC: False, rg.AB: False, rg.FIN: False, rg.TF: True}
    facts = rg.settle({"tietze": (4, relators), "tietze_is_space": False,
                       "tietze_obstruction": obstruction, "known": known})
    assert facts[rg.ASPH][0] is False
    assert "weight test" in facts[rg.ASPH][1]
    assert obstruction in facts[rg.ASPH][1]


def test_recipe_route_torus_and_mismatch():
    import finite_poset_constructions as fc
    rels = [[1, 2, -1, -2]]
    raw = fc.presentation_complex(2, rels)
    up = red.upper_sets(raw)
    beat = red.beat_core_mask((1 << len(raw)) - 1, raw, up, linear=True)
    digest = red.canonical(red.restrict(raw, beat)).digest
    origin = {"generator": "presentation", "candidate": "beat-core",
              "params": {"gens": 2, "relators": rels}}
    f = rg.settle({"digest": digest, "origin": origin})
    assert f[ASPH][0] is True and f[TF][0] is True and f[AB][0] is True
    # A digest that does not match: R1 does not apply, so asphericity is not concluded.
    f = rg.settle({"digest": "0" * 40, "origin": origin})
    assert ASPH not in f


def test_recipe_s2_summand():
    import finite_poset_constructions as fc
    rels = [[1, 2], [1, 2]]               # a repeated relator: an S² summand
    raw = fc.presentation_complex(2, rels)
    digest = red.canonical(raw).digest
    origin = {"generator": "presentation", "candidate": "raw",
              "params": {"gens": 2, "relators": rels}}
    f = rg.settle({"digest": digest, "origin": origin})
    assert f[ASPH][0] is False


def test_higman_not_misjudged():
    # Higman's group ⟨a, b, c, d | b⁻¹ab = a², c⁻¹bc = b², d⁻¹cd = c², a⁻¹da = d²⟩: infinite,
    # perfect, no nontrivial finite quotient. The rules must not call it trivial or finite.
    rels = [[-2, 1, 2, -1, -1], [-3, 2, 3, -2, -2], [-4, 3, 4, -3, -3], [-1, 4, 1, -4, -4]]
    f = rg.settle({"tietze": (4, [W(r) for r in rels])}, deep=False, tc_limit=5000, seconds=3)
    assert f.get(SC, (None,))[0] is not True
    assert f.get(FIN, (None,))[0] is not True


def test_native_coset_enumeration_is_the_reference():
    """The Rust coset enumeration (``_query.todd_coxeter`` with subgroup generators) against the
    Python procedure (``coset_enumerate_reference``): the same table, or ``None`` alike, on random
    presentations and subgroups."""
    import random

    if rg._NATIVE_COSETS is None:
        pytest.skip("the extension lacks the coset enumeration kernel")
    rng = random.Random(6)
    finite = 0
    for _ in range(300):
        gens = rng.choice([1, 2, 2, 2, 3])
        word = lambda top: red.free_reduce(rng.randrange(2 * gens) for _ in range(rng.randint(0, top)))  # noqa: E731
        rels = [word(8) for _ in range(rng.choice([1, 2, 2, 3, 4]))]
        subgens = [word(4) for _ in range(rng.choice([0, 1, 1, 2]))]
        limit = rng.choice([5, 60, 400, 1500])
        expected = rg.coset_enumerate_reference(gens, rels, subgens, limit)
        assert rg.coset_enumerate(gens, rels, subgens, limit) == expected, (gens, rels, subgens, limit)
        finite += expected is not None and len(expected) > 1
    assert 30 < finite < 270
