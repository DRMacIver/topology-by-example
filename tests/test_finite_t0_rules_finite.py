"""Tests of tools/finite_t0_rules_finite.py on known groups and spaces."""

import random
import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "tools"))

import finite_poset_constructions as fc  # noqa: E402
import finite_t0_reduce as R  # noqa: E402
import finite_t0_rules_finite as F  # noqa: E402
from finite_poset_search import upper_sets  # noqa: E402

AB, FIN, TF, SC, ASPH = F.AB, F.FIN, F.TF, F.SC, F.ASPH


def pres(gens, *relators):
    return gens, [F.letters_to_word(r) for r in relators]


def group_facts(gens, rels):
    f = F.Facts()
    F.analyse_presentation(gens, rels, f, "test", seconds=10)
    return {c: v for c, (v, _) in f.values.items()}


def sample(gens, relators, candidate="beat-core"):
    """A `presentation` sample as the random sampler stores it."""
    P = fc.presentation_complex(gens, relators)
    up = upper_sets(P)
    mask = R.beat_core_mask((1 << len(P)) - 1, P, up, linear=True)
    if candidate == "weak-core":
        mask = R.weak_core_mask(mask, P, up, linear=True)
    order = R.canonical(R.restrict(P, mask)).down
    return {"order": order, "origin": {"generator": "presentation", "candidate": candidate,
                                       "params": {"gens": gens, "relators": relators}}}


@pytest.mark.parametrize("n", [2, 3, 5, 6])
def test_finite_cyclic(n):
    got = group_facts(*pres(1, [1] * n))
    assert got[FIN] is True and got[TF] is False and got[SC] is False and got[ASPH] is False


def test_s3():
    got = group_facts(*pres(2, [1, 1], [2, 2], [1, 2, 1, 2, 1, 2]))
    assert got[FIN] is True and got[AB] is False and got[TF] is False


def test_binary_icosahedral():
    # (st)² = s³ = t⁵, order 120.
    f = F.Facts()
    gens, rels = pres(2, [1, 2, 1, 2, -1, -1, -1], [1, 1, 1, -2, -2, -2, -2, -2])
    n = F.rule_coset_enumeration(gens, rels, f, "test")
    assert n == 120
    F.consequences(f)
    assert f.get(TF) is False and f.get(ASPH) is False


def test_z2():
    got = group_facts(*pres(2, [1, 2, -1, -2]))
    assert got[AB] is True and got[FIN] is False and got[TF] is True


def test_klein_bottle():
    got = group_facts(*pres(2, [1, 2, 1, -2]))
    assert got[AB] is False and got[FIN] is False and got[TF] is True


def test_bs12():
    got = group_facts(*pres(2, [2, 1, -2, -1, -1]))
    assert got[AB] is False and got[FIN] is False and got[TF] is True


def test_free_product_with_torsion():
    gens, rels = pres(2, [1, 1], [2, 2, 2])     # ℤ/2 * ℤ/3 ≅ PSL(2, ℤ)
    got = group_facts(gens, rels)
    assert got[TF] is False and got[FIN] is False and got[AB] is False
    f = F.Facts()
    reps = list(F.transitive_reps(gens, rels, degrees=(2, 3)))
    F.rule_torsion_witness(gens, rels, f, "test", reps)
    assert f.get(TF) is False


def test_torsion_witness_hidden():
    # b³ = a⁴ and a² = b⁻³ give a⁶ = 1, with H₁ of order 18 (a random-sampler candidate).
    gens, rels = pres(2, [-1, -1, -1, 2, 2, 2, -1], [-2, -1, -1, -2, -2])
    f = F.Facts()
    kb, _ = F.kb_system(gens, rels)
    F.rule_torsion_witness(gens, rels, f, "test", [], kb=kb)
    assert f.get(TF) is False


def test_cover_homology_free_product():
    # PSL(2, ℤ) has a free subgroup of index 6 of rank 2.
    gens, rels = pres(2, [1, 1], [2, 2, 2])
    ranks = [F.cover_h1_rank(gens, rels, p) for p in F.transitive_reps(gens, rels, degrees=(6,))]
    assert max(ranks) >= 2
    # A finite group never has a cover of positive rank.
    gens, rels = pres(2, [1, 1], [2, 2], [1, 2, 1, 2, 1, 2])
    assert all(F.cover_h1_rank(gens, rels, p) == 0
               for p in F.transitive_reps(gens, rels, degrees=(2, 3, 6)))


def test_weight_test():
    assert F.weight_test(*pres(2, [1, 2, -1, -2])) is not None                  # torus
    assert F.weight_test(*pres(4, [1, 2, -1, -2, 3, 4, -3, -4])) is not None    # genus 2
    assert F.weight_test(*pres(2, [1, 1], [2, 2], [1, 2, 1, 2, 1, 2])) is None  # S₃
    f = F.Facts()
    assert not F.rule_weight_test(*pres(1, [1, 1]), f, "test")                  # a proper power


def test_one_relator_rule():
    f = F.Facts()
    assert F.rule_one_relator(*pres(2, [1, 1, 1, 2, 2]), f, "t") is True
    assert f.get(TF) is True
    f = F.Facts()
    assert F.rule_one_relator(*pres(2, [1, 2] * 3), f, "t") is False
    assert f.get(TF) is False
    assert F.rule_one_relator(*pres(2, [1, 2], [2, 1, 1]), F.Facts(), "t") is None


def test_space_klein_bottle_aspherical():
    got = F.settle(sample(2, [[1, 2, 1, -2]]))
    assert got[ASPH][0] is True and got[TF][0] is True and got[AB][0] is False


def test_space_rp2_not_aspherical():
    got = F.settle(sample(1, [[1, 1]]))
    assert got[ASPH][0] is False and got[FIN][0] is True and got[TF][0] is False


def test_space_trivial_group():
    # ⟨a, b | a, b⟩: contractible presentation complex.
    got = F.settle(sample(2, [[1], [2]]))
    assert got[SC][0] is True and got[ASPH][0] is True
    # ⟨a | a, a⟩: a 2-sphere, simply connected but not acyclic.
    got = F.settle(sample(1, [[1], [1]]))
    assert got[SC][0] is True and got[ASPH][0] is False


def test_recipe_must_match():
    data = sample(2, [[1, 2, 1, -2]])
    data["origin"]["params"]["relators"] = [[1, 2, -1, -2]]
    assert F.recipe_presentation(data) is None


def test_no_contradiction_on_random_presentations():
    """Rules never contradict each other or coset enumeration (Facts raises on a conflict)."""
    import os

    rng = random.Random(7)
    samples = []
    for _ in range(8):
        gens = rng.choice([2, 2, 3])
        rels = []
        for _ in range(rng.choice([1, 2, 2])):
            w = []
            while len(w) < rng.randint(3, 8):
                x = rng.choice([g for g in range(1, gens + 1)] + [-g for g in range(1, gens + 1)])
                if not w or w[-1] != -x:
                    w.append(x)
            rels.append(w)
        g, rs = pres(gens, *rels)
        rs = [w for w in rs if w]
        if rs:
            samples.append((g, rs))

    n_workers = min(4, os.process_cpu_count() or 1)
    if n_workers > 1 and len(samples) >= n_workers and hasattr(os, "fork") and not os.environ.get("PYTEST_XDIST_WORKER"):
        children = []
        for k in range(n_workers):
            r_fd, w_fd = os.pipe()
            pid = os.fork()
            if pid == 0:
                os.close(r_fd)
                try:
                    for g, rs in samples[k::n_workers]:
                        F.analyse_presentation(g, rs, F.Facts(), "random", seconds=1)
                    os.write(w_fd, b"OK")
                    os.close(w_fd)
                    os._exit(0)
                except BaseException as exc:
                    os.write(w_fd, f"ERR:{type(exc).__name__}: {exc}".encode("utf-8", errors="replace"))
                    os.close(w_fd)
                    os._exit(1)
            os.close(w_fd)
            children.append((pid, r_fd))
        errors = []
        for pid, r_fd in children:
            parts = []
            while data := os.read(r_fd, 65536):
                parts.append(data)
            os.close(r_fd)
            _, status = os.waitpid(pid, 0)
            msg = b"".join(parts).decode("utf-8", errors="replace")
            if status != 0 or msg != "OK":
                errors.append(msg or f"worker exited with status {status}")
        if errors:
            raise AssertionError("; ".join(errors))
    else:
        for g, rs in samples:
            F.analyse_presentation(g, rs, F.Facts(), "random", seconds=1)


def test_weight_test_never_meets_torsion():
    """Presentations passing the weight test have no finite nontrivial quotient by coset
    enumeration and no Knuth–Bendix torsion witness (an offline scan of 400 had 104 passes and
    no conflict)."""
    rng = random.Random(3)
    passed = 0
    for _ in range(40):
        gens = rng.choice([2, 2, 3])
        rels = []
        for _ in range(rng.choice([1, 2, 2, 3])):
            w = []
            while len(w) < rng.randint(3, 9):
                x = rng.choice(list(range(1, gens + 1)) + [-g for g in range(1, gens + 1)])
                if not w or w[-1] != -x:
                    w.append(x)
            rels.append(w)
        g, rs = pres(gens, *rels)
        rs = [w for w in rs if w]
        if not rs or not F.rule_weight_test(g, rs, F.Facts(), "w"):
            continue
        passed += 1
        n = F.coset_enumeration(g, rs, limit=20000, seconds=2)
        assert n is None or n == 1
        f = F.Facts()
        kb, _ = F.kb_system(g, rs, max_rules=200, seconds=2)
        reps = list(F.transitive_reps(g, rs, degrees=(2, 3, 4), max_checks=5000))
        F.rule_torsion_witness(g, rs, f, "k", reps, kb=kb)
        assert f.get(F.TF) is not False
    assert passed > 3
