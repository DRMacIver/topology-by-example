"""Tests for the Forcing × Open-Problems Discovery Engine."""

from __future__ import annotations

import json

import pytest

from topology_by_example.forcing_discovery import (
    FORCING_AXIOMS,
    detect_axioms_in_text,
    detect_missing_models_in_text,
    main,
    parse_frontier_literals,
    query_joint_consistency,
    run_discovery,
    scan_axiom_bridges,
)


@pytest.mark.integration
def test_every_forcing_axiom_is_bridged():
    bridges = scan_axiom_bridges()
    assert bridges.keys() == {a.id for a in FORCING_AXIOMS}
    for aid, b in bridges.items():
        assert b.bridged, f"Expected {aid} to be bridged"
        if aid == "cohen-two-columns":
            assert b.kind == "consistent"
            assert b.declaration == "TopologyByExample.Forcing.cohenTwoColumnsConsistent"
        elif aid == "borel-conjecture":
            assert b.kind == "consistent"
            assert b.declaration == "TopologyByExample.Forcing.borelConjectureConsistent"
        elif aid == "pfa":
            assert b.kind == "relative-supercompact"
        else:
            assert b.kind == "independent"


def test_miller_principles_and_cardinal_characteristics():
    bridge = scan_axiom_bridges()["miller-principles"]
    assert bridge.kind == "independent"
    assert bridge.declaration == "TopologyByExample.Forcing.millerPrinciplesIndependentOfZFC"
    res = query_joint_consistency(
        [
            "miller-principles",
            "~ch",
            "bounding-number-aleph-one",
            "~dominating-number-aleph-one",
            "~martins-axiom-aleph-one",
        ]
    )
    assert [m.id for m in res.pure_zfc_models] == ["model13-miller"]
    for opposite in (
        "ch",
        "~bounding-number-aleph-one",
        "dominating-number-aleph-one",
        "martins-axiom-aleph-one",
    ):
        assert not query_joint_consistency(["miller-principles", opposite]).certified_with_lc
    assert query_joint_consistency(["~miller-principles", "ch"]).certified_zfc
    assert query_joint_consistency(["~miller-principles", "borel-conjecture"]).certified_zfc
    for text in ("Miller model", "Miller’s model", "MillerPrinciples"):
        assert "miller-principles" in detect_axioms_in_text(text)
        assert not detect_missing_models_in_text(text)
    assert "miller-principles" not in detect_axioms_in_text("Add a single Miller real.")
    assert "no-q-points" in detect_missing_models_in_text("no Q-points")


def test_laver_principles_and_cardinal_characteristics():
    bridge = scan_axiom_bridges()["laver-principles"]
    assert bridge.kind == "independent"
    assert bridge.declaration == "TopologyByExample.Forcing.laverPrinciplesIndependentOfZFC"
    res = query_joint_consistency(
        ["laver-principles", "borel-conjecture", "~bounding-number-aleph-one", "~ch"]
    )
    assert [m.id for m in res.pure_zfc_models] == ["model11-laver"]
    for opposite in ("ch", "bounding-number-aleph-one", "miller-principles"):
        assert not query_joint_consistency(["laver-principles", opposite]).certified_with_lc
    assert query_joint_consistency(["~laver-principles", "ch"]).certified_zfc
    assert query_joint_consistency(["~laver-principles", "miller-principles"]).certified_zfc
    for text in ("Laver model", "Laver’s model", "LaverPrinciples"):
        assert "laver-principles" in detect_axioms_in_text(text)
        assert not detect_missing_models_in_text(text)
    assert "laver-principles" not in detect_axioms_in_text("Add a single Laver real.")


def test_borel_conjecture_in_the_laver_model():
    res = query_joint_consistency(["borel-conjecture", "~ch", "continuum-aleph-two"])
    assert [m.id for m in res.pure_zfc_models] == ["model11-laver"]
    assert not query_joint_consistency(["borel-conjecture", "ch"]).certified_with_lc
    assert "borel-conjecture" in detect_axioms_in_text("Assume Borel’s conjecture.")
    for text in (
        "BorelConjectureAsphericalManifolds",
        "Borel’s conjecture for closed aspherical manifolds",
        "Borel's Conjecture for S_fin(ℬ, ℬ)",
        "Borel’s conjecture for S₁(ℬ_Γ, ℬ_Ω)",
    ):
        assert "borel-conjecture" not in detect_axioms_in_text(text)


def test_cohen_two_columns_is_certified_only_on_the_known_side():
    res = query_joint_consistency(["cohen-two-columns", "~ch", "continuum-aleph-two"])
    assert [m.id for m in res.pure_zfc_models] == ["model2-cohen-aleph2"]
    assert not query_joint_consistency(["~cohen-two-columns"]).certified_with_lc
    assert not query_joint_consistency(["cohen-two-columns", "ch"]).certified_with_lc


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


@pytest.mark.integration
def test_run_discovery_and_cli(capsys):
    report = run_discovery()
    assert len(report.bridge_bottlenecks) == len(FORCING_AXIOMS)
    assert all(b.bridge.bridged for b in report.bridge_bottlenecks)

    rc = main(["bridges", "--format", "json"])
    assert rc == 0
    data = json.loads(capsys.readouterr().out)
    assert len(data) == len(FORCING_AXIOMS)

    rc2 = main(["consistent", "~ch", "dominating-number-aleph-one", "--format", "json"])
    assert rc2 == 0
    cdata = json.loads(capsys.readouterr().out)
    assert "model9-random-aleph2" in cdata["pure_zfc_models"]


def test_parse_frontier_literals():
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
