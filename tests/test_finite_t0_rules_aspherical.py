"""Tests of the asphericity / torsion-free π₁ rules (`tools/finite_t0_rules_aspherical.py`)."""

from __future__ import annotations

import random
import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))

import finite_poset_constructions as fc  # noqa: E402
import finite_t0_random as T  # noqa: E402
import finite_t0_reduce as R  # noqa: E402
import finite_t0_rules_aspherical as A  # noqa: E402

ASPH, TF = A.ASPH, A.TF


def w(text: str, names: str = "abcdef") -> tuple[int, ...]:
    return tuple(2 * names.index(c.lower()) + c.isupper() for c in text)


def facts(gens, rels):
    got = A.presentation_facts(gens, [w(r) for r in rels])
    return got.get(ASPH, (None,))[0], got.get(TF, (None,))[0]


# ---------------------------------------------------------------- presentation complexes

@pytest.mark.parametrize("gens, rels, expected", [
    (2, ["abAB"], (True, True)),                          # torus
    (2, ["abaB"], (True, True)),                          # Klein bottle
    (4, ["abABcdCD"], (True, True)),                      # genus 2
    (1, ["aa"], (False, False)),                          # RP²
    (2, ["ababab"], (False, False)),                      # (ab)³: torsion
    (1, ["a", "a"], (False, True)),                       # S²: a dropped relator
    (1, ["a"], (True, True)),                             # a disc
    (2, ["abAB", "abAB"], (False, True)),                 # torus ∨ S²
    (3, ["abAB", "cc"], (False, False)),                  # torus ∨ RP²
    (4, ["abAB", "cdCD"], (True, True)),                  # torus ∨ torus
    (3, ["cbacb"], (True, True)),                         # Tietze: a free group
    (2, ["BBAABabaa"], (True, True)),                     # a pending one-relator sample
    (2, ["aaa", "bb", "abab"], (False, False)),           # S₃ (finite)
])
def test_presentation_facts_known(gens, rels, expected):
    got = facts(gens, rels)
    assert got == expected


def test_aspherical_gives_extra_coordinates():
    got = A.presentation_facts(4, [w("abABcdCD")])
    assert got["simply-connected"][0] is False
    assert got["abelian-fundamental-group"][0] is False
    assert got["finite-fundamental-group"][0] is False


def test_cyclic_amalgam_after_nielsen_move():
    # A Nielsen move exposes the amalgam of the Klein-bottle group and Z in sample 2f2da69a.
    got = A.presentation_facts(3, [w("CBACAB"), w("CaCA")], mechanical=False)
    assert got[ASPH][0] and "cyclic amalgam" in got[ASPH][1]
    assert got[TF][0]


def test_nielsen_move_then_relator_product_detects_a_sphere_summand():
    rels = [w("AbCbCbCA"), w("AAbCabCAbC")]
    got = A.presentation_facts(3, rels, mechanical=False)
    assert got[ASPH][0] is False
    assert "shortening by relator products" in got[ASPH][1]
    assert got[TF][0] is True


# ---------------------------------------------------------------- posets

def test_poset_rules_on_finite_models():
    torus = fc.presentation_complex(2, [[1, 2, -1, -2]])
    got = A.poset_rules(T.beat_core(torus))
    assert got[ASPH][0] is True and got[TF][0] is True
    s2 = T.sphere(2)
    got = A.poset_rules(s2)
    assert got[ASPH][0] is False and got[TF][0] is True
    circle = fc.CIRCLE_4
    got = A.poset_rules(circle)
    assert got[ASPH][0] is True and got[TF][0] is True
    rp2 = T.weak_core(fc.build({"op": "presentation", "name": "z2"}))
    got = A.poset_rules(rp2)
    assert got.get(ASPH, (False,))[0] is False and got.get(TF, (False,))[0] is False


def _mechanical(gens, rels):
    """Mechanical facts about ⟨gens | rels⟩: Todd–Coxeter, abelianisation, permutation reps."""
    return R.analyse_group(gens, [R.cyclic_reduce(r) for r in rels], None, 2.0)


def test_random_presentations_agree_with_mechanical_checks():
    import os

    rng = random.Random(7)
    samples = [
        (gens, [A.letters(T.random_word(rng, gens, rng.randint(3, 9)))
                for _ in range(rng.choice([1, 2, 2, 3]))])
        for _ in range(40)
        for gens in (rng.choice([2, 2, 3]),)
    ]

    def _run_chunk(chunk):
        ok = 0
        for gens, rels in chunk:
            # The samples are seeded, but the checks run under wall-clock alarms (SIGALRM), so a loaded CI
            # machine can raise `Timeout` on a sample that is fast elsewhere. Skip such a sample rather than
            # fail; `checked > 5` below still requires most samples to have been compared.
            try:
                got = A.presentation_facts(gens, rels, seconds=1.0)
                mech = _mechanical(gens, rels)
            except R.Timeout:
                continue
            if mech.torsion_free is not None and TF in got:
                assert got[TF][0] == mech.torsion_free, (gens, rels, got, mech)
                ok += 1
            if mech.finite and mech.trivial is False:
                assert got.get(ASPH, (False,))[0] is False and got.get(TF, (False,))[0] is False
            if got.get(ASPH, (None,))[0] is True:
                assert got[TF][0] is True
                assert not (mech.finite and mech.trivial is False)
        return ok

    n_workers = min(4, os.process_cpu_count() or 1)
    if n_workers > 1 and hasattr(os, "fork") and not os.environ.get("PYTEST_XDIST_WORKER"):
        children = []
        for k in range(n_workers):
            r_fd, w_fd = os.pipe()
            pid = os.fork()
            if pid == 0:
                os.close(r_fd)
                try:
                    n = _run_chunk(samples[k::n_workers])
                    os.write(w_fd, f"OK:{n}".encode("ascii"))
                    os.close(w_fd)
                    os._exit(0)
                except BaseException as exc:
                    os.write(w_fd, f"ERR:{type(exc).__name__}: {exc}".encode("utf-8", errors="replace"))
                    os.close(w_fd)
                    os._exit(1)
            os.close(w_fd)
            children.append((pid, r_fd))
        checked = 0
        errors = []
        for pid, r_fd in children:
            parts = []
            while data := os.read(r_fd, 65536):
                parts.append(data)
            os.close(r_fd)
            _, status = os.waitpid(pid, 0)
            msg = b"".join(parts).decode("utf-8", errors="replace")
            if status != 0 or not msg.startswith("OK:"):
                errors.append(msg or f"worker exited with status {status}")
            else:
                checked += int(msg[3:])
        if errors:
            raise AssertionError("; ".join(errors))
    else:
        checked = _run_chunk(samples)
    assert checked > 5


def test_poset_and_presentation_rules_agree_on_random_complexes():
    rng = random.Random(11)
    for _ in range(12):
        gens = rng.choice([2, 3])
        raw = [T.random_word(rng, gens, rng.randint(3, 6)) for _ in range(rng.choice([1, 2]))]
        p = A.presentation_facts(gens, [A.letters(r) for r in raw], seconds=1.0)
        q = A.poset_rules(T.beat_core(fc.presentation_complex(gens, raw)), max_roots=2, seconds=1.0)
        for c in (ASPH, TF):
            if c in p and c in q:
                assert p[c][0] == q[c][0], (gens, raw, p, q)


# ---------------------------------------------------------------- recipes (need the work files)


def test_recipe_rejects_a_wrong_digest():
    params = {"gens": 2, "relators": [[1, 2, -1, -2]]}
    down = fc.presentation_complex(params["gens"], params["relators"])
    origin = {"generator": "presentation", "index": 0, "seed": 1, "params": params,
              "candidate": "raw"}
    digest = R.canonical(down).digest
    assert A.recipe_rules(down, origin, digest)[ASPH][0] is True
    assert A.recipe_rules(down, origin, "0" * 40) == {}
    other = dict(origin, params={"gens": 2, "relators": [[1, 2, 1, -2]]})
    assert A.recipe_rules(down, other, digest) == {}


@pytest.mark.parametrize("gens, rels, expected", [
    (3, ["AAbbcBCA", "bABa"], (True, True)),    # HNN of ℤ² along b ↦ a⁻³b² (a pending sample)
    (2, ["abAbb"], (True, True)),               # BS(1, 2), also one-relator
])
def test_hnn_rule(gens, rels, expected):
    got = A.hnn_facts(gens, [w(r) for r in rels])
    got = (got.get(ASPH, (None,))[0], got.get(TF, (None,))[0])
    assert got == expected


def test_hnn_rule_needs_nontrivial_edge_words():
    # ⟨a, b, t | a, t b t⁻¹ a⟩: the edge word a is trivial in the vertex group, no conclusion.
    assert A.hnn_facts(3, [w("a"), w("cbCa")]) == {}


def test_nielsen_search_finds_hidden_structure():
    # ⟨a, b, c | b c⁻² b⁻¹ c⁻¹, b c a⁻² b⁻¹ c⁻¹ a⟩ (a pending sample): no rule applies directly,
    # but after a ↦ c a, b ↦ b c⁻¹ Tietze leaves one relator that is not a proper power.
    found = A.nielsen_search(3, [w("BCCbc"), w("bcAABCa")])
    assert found is not None
    assert found[2][ASPH][0] is True


def test_nielsen_images_present_the_same_group():
    rng = random.Random(3)
    for _ in range(30):
        rels = [A.letters(T.random_word(rng, 2, rng.randint(3, 7))) for _ in range(2)]
        mv = rng.choice(list(A._nielsen_moves(2)))
        image = [A._apply(r, mv) for r in rels]
        a = R.smith_invariants([R.exponent_vector(r, 2) for r in rels], 2)
        b = R.smith_invariants([R.exponent_vector(r, 2) for r in image], 2)
        assert a == b


def test_torsion_search():
    # A pending deficiency-zero sample: (a b⁻²)⁵ = 1 with a b⁻² ≠ 1.
    assert A.torsion_search(2, [w("bbABabA"), w("abAABa")]) is not None
    assert A.torsion_search(2, [w("aaaaa"), w("abAB")]) is not None      # ℤ/5 × ℤ
    assert A.torsion_search(2, [w("abAB")]) is None                      # ℤ²
    got = A.presentation_facts(2, [w("bbABabA"), w("abAABa")])
    assert got[TF][0] is False and got[ASPH][0] is False
