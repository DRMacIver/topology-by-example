"""Tests for the Forcing × Open-Problems Discovery Engine."""

from __future__ import annotations

import json

import pytest

from topology_by_example.forcing_discovery import (
    AXIOM_BY_ID,
    FORCING_AXIOMS,
    FORCING_MODELS,
    build_problem_dossier,
    detect_axioms_in_text,
    main,
    parse_frontier_literals,
    query_joint_consistency,
    run_discovery,
    run_frontier_crossjoin,
    scan_axiom_bridges,
    scan_existing_lean_certificates,
)


def test_matrix_dimensions_and_verified_cells():
    assert len(FORCING_AXIOMS) == 22
    assert len(FORCING_MODELS) == 15
    verified = sum(1 for m in FORCING_MODELS for v in m.values.values() if v in ("T", "F"))
    assert verified == 257


def test_scan_axiom_bridges_finds_existing_bridges():
    bridges = scan_axiom_bridges()
    for expected in (
        "ch",
        "continuum-aleph-two",
        "diamond",
        "martins-axiom-aleph-one",
        "binary-souslin-tree",
        "club-guessing-star",
        "bounding-number-aleph-one",
        "dominating-number-aleph-one",
        "splitting-number-aleph-one",
        "tower-number-aleph-one",
        "tower-number-continuum",
        "pseudo-intersection-number-continuum",
        "nsv-tower",
    ):
        assert bridges[expected].bridged, f"Expected {expected} to be bridged"
        assert bridges[expected].kind == "independent"


def test_query_joint_consistency_van_douwen_and_oca():
    # b = ℵ₁ < d = ℵ₂ with ST: witnessed by Model 2 (Cohen(ω₂)) and Model 3 (Cohen(ℵ_ω))
    res = query_joint_consistency(
        ["~ch", "bounding-number-aleph-one", "~dominating-number-aleph-one", "binary-souslin-tree"]
    )
    assert res.certified_zfc
    model_ids = {m.id for m in res.pure_zfc_models}
    assert "model2-cohen-aleph2" in model_ids
    assert "model3-cohen-aleph-omega" in model_ids

    # OCA + MA(ℵ₁) + ¬NSV: witnessed by Model 8 (pure ZFC) and Model 12 (PFA from supercompact)
    res_oca = query_joint_consistency(["oca", "martins-axiom-aleph-one", "~nsv-tower"])
    assert res_oca.certified_zfc
    assert any(m.id == "model8-oca-ma-aleph1" for m in res_oca.pure_zfc_models)
    assert any(m.id == "model12-pfa" for m in res_oca.witnessing_models)

    # Contradictory: CH ∧ MA(ℵ₁)
    res_contra = query_joint_consistency(["ch", "martins-axiom-aleph-one"])
    assert not res_contra.certified_with_lc


def test_query_joint_consistency_unknown_axiom_raises():
    with pytest.raises(ValueError, match="Unknown forcing axiom"):
        query_joint_consistency(["not-a-real-axiom"])


def test_detect_axioms_in_text():
    hits = detect_axioms_in_text(
        "Refuted under CH and diamond; consistent under PFA and OCA with b = aleph_1 < d."
    )
    assert "ch" in hits
    assert "diamond" in hits
    assert "pfa" in hits
    assert "oca" in hits
    assert "bounding-number-aleph-one" in hits


def test_scan_existing_lean_certificates():
    certs = scan_existing_lean_certificates()
    assert "TBE-OP-2647" in certs
    assert "TBE-OP-4634" in certs
    assert "TBE-OP-4862" in certs


def test_run_discovery_and_cli(capsys):
    report = run_discovery()
    assert report.total_problems >= 4800
    assert report.matrix_verified_cells == 257
    assert len(report.bridge_bottlenecks) == len(FORCING_AXIOMS)
    assert len(report.missing_model_demands) > 0

    rc = main(["bridges", "--format", "json"])
    assert rc == 0
    data = json.loads(capsys.readouterr().out)
    assert len(data) == len(FORCING_AXIOMS)

    rc2 = main(["consistent", "~ch", "dominating-number-aleph-one", "--format", "json"])
    assert rc2 == 0
    cdata = json.loads(capsys.readouterr().out)
    assert "model9-random-aleph2" in cdata["pure_zfc_models"]


def test_build_problem_dossier():
    dossier = build_problem_dossier("TBE-OP-2647")
    assert dossier["id"] == "TBE-OP-2647"
    assert "ch" in dossier["matched_axioms"]
    assert any(c["kind"] == "independent" for c in dossier["existing_lean_certs"])


def test_frontier_crossjoin_and_new_certificates():
    certs = scan_existing_lean_certificates()
    assert any(c.kind == "split" for c in certs.get("TBE-OP-3393", ()))
    assert any(c.kind == "split" for c in certs.get("TBE-OP-4521", ()))

    lits = parse_frontier_literals(
        "def Foo : Prop := ∃ (X : Type) (_ : TopologicalSpace X), "
        "CompactSpace X ∧ T2Space X ∧ ¬ CountablyTightSpace X ∧ CompletelyNormalSpace X"
    )
    assert dict(lits) == {
        "compact": True,
        "t2": True,
        "countable-tightness": False,
        "completely-normal": True,
    }

    rows = run_frontier_crossjoin()
    by_id = {r.problem_id: r for r in rows}
    assert "TBE-OP-4521" in by_id
    r4521 = by_id["TBE-OP-4521"]
    assert r4521.status == "certified"
    assert r4521.conditional_witnesses
    assert r4521.conditional_obstructions
