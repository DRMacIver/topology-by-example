"""Checks of the acyclic, non-aspherical finite model with Higman's group (tools/finite_t0_acyclic_rows.py)."""

import importlib
from pathlib import Path
import random
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
R = importlib.import_module("finite_t0_acyclic_rows")
C = importlib.import_module("finite_poset_constructions")
S = importlib.import_module("finite_poset_search")


def _random_poset(n: int, rng: random.Random):
    pairs = [(i, j) for i in range(n) for j in range(i + 1, n) if rng.random() < 0.3]
    return C.order_from_cover_list(n, pairs)


def test_sparse_homology_agrees_with_dense():
    rng = random.Random(0)
    orders = [C.face_poset(C.PROJECTIVE_PLANE), C.CIRCLE_4, C.circle_model(), C.bicycle()]
    orders += [_random_poset(n, rng) for n in (5, 7, 9, 11) for _ in range(5)]
    for order in orders:
        simplices = S.order_complex((1 << len(order)) - 1, order)
        dense = C.integral_homology(simplices)
        sparse = R.reduced_homology(simplices)[1:]
        assert len(sparse) == max(s.bit_count() for s in simplices)
        for degree, (rank, torsion) in enumerate(sparse):
            want_rank, want_torsion = dense[degree] if degree < len(dense) else (0, ())
            if degree == 0:
                want_rank -= 1
            assert rank == want_rank
            primary = sorted(q for d in torsion for q in C._primary(d))
            assert primary == sorted(want_torsion)


def test_sphere_model_and_target():
    sphere = R.Poset()
    R.sphere_model(sphere)
    order, _ = sphere.order()
    assert R.reduced_homology(S.order_complex((1 << len(order)) - 1, order))[1:] == [
        (0, []), (0, []), (1, [])]


def test_space_is_acyclic_and_control_is_not():
    order, names = R.build_space()
    assert len(order) == 145
    assert R.is_acyclic(R.poset_homology(order))
    control, _ = R.build_space(opposite_second=True)
    assert R.poset_homology(control)[2] == (0, [3])


def test_local_cyclic_covers_detect_two_minus_t():
    local, names = R.build_space(local=True)
    assert R.poset_homology(local)[:3] == [(0, []), (1, []), (0, [])]
    for n in (2, 3, 4):
        homology = R.poset_homology(R.cyclic_cover(local, names, n))
        assert homology[1] == (1, [])
        assert homology[2] == (0, [2 ** n - 1])


def test_base_term_rebuilds_the_space():
    order, _ = R.build_space()
    assert C.build(R.base_term()) == order


def test_base_row_is_a_target_row():
    order, _ = R.build_space()
    values = R.row_of(order)
    assert values == R.TARGET_COMMON | {"rigid": True, "abelian-homeomorphism-group": True,
                                        "semiregular": False}
