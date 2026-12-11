"""Fast checks of the fundamental-group certificate generator (edge-path presentations of finite
posets, Tietze elimination with derivations), against the Python mirrors of the Lean checkers."""

from __future__ import annotations

import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))

import finite_t0_group_certificates as gc  # noqa: E402
import finite_t0_pi1_certificates as pc  # noqa: E402

CIRCLE_4 = (1, 2, 7, 11)


def test_edge_presentation_of_the_four_point_circle():
    tree = pc.bfs_tree(CIRCLE_4)
    assert pc.check_tree(CIRCLE_4, tree)
    assert pc.edge_list(CIRCLE_4) == [(0, 2), (1, 2), (0, 3), (1, 3)]
    p = pc.edge_pres(CIRCLE_4, tree)
    # no chains of length three; three tree edges
    assert p.gens == 4 and len(p.rels) == 3 and all(len(r) == 1 for r in p.rels)


def test_disconnected_poset_has_no_tree():
    with pytest.raises(ValueError):
        pc.bfs_tree((1, 2))


def test_bad_tree_is_rejected():
    tree = pc.bfs_tree(CIRCLE_4)
    tree.depth[tree.parent[3]] = 5
    assert not pc.check_tree(CIRCLE_4, tree)


def test_index_table_reads_back_the_positions():
    order = pc.build_model({"op": "presentation", "name": "z2"})
    width, bits = pc.index_table(order)
    n = len(order)
    for i, (a, b) in enumerate(pc.edge_list(order)):
        assert (bits >> (width * (a * n + b))) % (1 << width) == i


def test_telescope_and_cyclic_reduction():
    # w f(w)^-1 is the product of the telescoping factors
    table = [(0, 3)]          # lemma: a b^-1 (so f(a) = b)
    w = (0, 2, 1, 0)
    fs = pc.telescope(w, {0: ((2,), 0)})
    target = w + gc.inv_word(pc.substitute(w, {0: (2,)}))
    assert gc.derives(table, 1, fs, target)
    cr, x = pc.cyclic_reduce((4, 0, 2, 5))
    assert cr == (0, 2) and x == (4,)


@pytest.mark.parametrize("model", [m for m in pc.MODELS
                                   if m.name in ("circle4", "projectivePlane", "torus",
                                                 "kleinBottle", "kleinQuotient", "sphere")])
def test_certificates_check(model):
    tg = pc.targets()[model.target]
    cert = pc.certify(model, tg)
    assert gc.check_derivation(cert.deriv)
    assert pc.check_tietze(cert.deriv, tg.pres, cert.tietze)


def test_corrupted_certificate_is_rejected():
    model = next(m for m in pc.MODELS if m.name == "torus")
    tg = pc.targets()[model.target]
    cert = pc.certify(model, tg)
    t = cert.tietze
    i = next(k for k, fs in enumerate(t.fwd_back) if fs)
    bad = [list(fs) for fs in t.fwd_back]
    bad[i] = []
    assert not pc.check_tietze(cert.deriv, tg.pres,
                               pc.Tietze(t.fwd, t.bwd, t.fwd_rels, t.bwd_rels, bad, t.bwd_back))


def test_targets_found_for_every_model():
    tgs = pc.targets()
    for model in pc.MODELS:
        order = pc.core(pc.build_model(model.term))
        sim = pc.simplify(pc.edge_pres(order, pc.bfs_tree(order)))
        assert pc.find_matching(sim, tgs[model.target].pres) is not None, model.name


def test_binary_icosahedral_presentation_has_order_120_and_is_perfect():
    p = pc.construction_presentation("binary-icosahedral")
    assert len(gc.complete(p).normal_forms()) == 120
    assert len(gc.complete(p.with_commutators()).normal_forms()) == 1


def test_generated_files_are_up_to_date():
    assert pc.main(["--check"]) == 0


def test_auto_target():
    assert pc.auto_target(CIRCLE_4) == "free1"
    # the suspension of the circle is simply connected
    assert pc.auto_target(pc.build_model({"op": "suspension", "of": "circle-4"})) == "trivialPres"
