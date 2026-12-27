"""Tests for the Forcing × Open-Problems Discovery Engine."""

from __future__ import annotations

import json
from pathlib import Path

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


def test_forcing_modules_exist():
    lean = Path(__file__).resolve().parents[1] / "lean"
    missing = [
        a.forcing_module
        for a in FORCING_AXIOMS
        if not (lean / (a.forcing_module.replace(".", "/") + ".lean")).is_file()
    ]
    assert missing == []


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
        elif aid == "oca":
            assert b.kind == "independent"
            assert b.declaration == "TopologyByExample.Forcing.ocaIndependentOfZFC"
        elif aid == "pfa":
            assert b.kind == "relative-supercompact"
        else:
            assert b.kind == "independent"


def test_gch_distinguishes_the_two_ch_models():
    assert scan_axiom_bridges()["gch"].declaration == "TopologyByExample.Forcing.gchIndependentOfZFC"
    assert [m.number for m in query_joint_consistency(["gch"]).witnessing_models] == ["1"]
    assert [m.number for m in query_joint_consistency(["ch", "~gch"]).witnessing_models] == ["5a"]
    assert not query_joint_consistency(["~ch", "gch"]).witnessing_models
    for mention in ("GCH", "generalised continuum hypothesis", "Generalized Continuum Hypothesis"):
        assert detect_axioms_in_text(mention) == ("gch",)
    assert set(detect_axioms_in_text("CH without GCH")) == {"ch", "gch"}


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
            "meagre-covering-aleph-one",
        ]
    )
    assert [m.id for m in res.pure_zfc_models] == [
        "model13-miller", "model13a-miller-large-power"
    ]
    for opposite in (
        "ch",
        "~bounding-number-aleph-one",
        "dominating-number-aleph-one",
        "martins-axiom-aleph-one",
        "~meagre-covering-aleph-one",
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
    assert [m.id for m in res.pure_zfc_models] == [
        "model11-laver", "model11a-laver-large-power"
    ]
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
    assert [m.id for m in res.pure_zfc_models] == [
        "model11-laver", "model11a-laver-large-power"
    ]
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

    # Full OCA holds in Model 8a, built from ZFC, and in Model 12 (PFA from a supercompact).
    # Model 8 has it for sets of size at most ℵ₁.
    res_oca = query_joint_consistency(["oca", "martins-axiom-aleph-one", "~nsv-tower"])
    assert res_oca.certified_zfc
    assert [m.number for m in res_oca.pure_zfc_models] == ["8a"]
    assert any(m.id == "model12-pfa" for m in res_oca.witnessing_models)

    # Contradictory: CH ∧ MA(ℵ₁)
    res_contra = query_joint_consistency(["ch", "martins-axiom-aleph-one"])
    assert not res_contra.certified_with_lc


@pytest.mark.parametrize(
    ("covering", "uniformity", "model_id"),
    [
        (False, True, "model2-cohen-aleph2"),
        (True, False, "model9-random-aleph2"),
        (False, False, "modelA-fs-random"),
        (True, True, "modelB-sacks"),
    ],
)
def test_category_models_at_fixed_arithmetic(covering, uniformity, model_id):
    common = [
        "continuum-aleph-two",
        "continuum-power-aleph-one",
        "bounding-number-aleph-one",
        "splitting-number-aleph-one",
        "tower-number-aleph-one",
        "binary-souslin-tree",
    ]
    # The two equalities separate models 2, 9, A and B. The extra literals check
    # the hypotheses for the topological counterexamples in the same model. They
    # also separate 9 from 9b, which has a large dominating number.
    categories = [
        ("" if covering else "~") + "meagre-covering-aleph-one",
        ("" if uniformity else "~") + "meagre-uniformity-aleph-one",
    ]
    extra = [
        ("" if covering else "~") + "dominating-number-aleph-one",
        ("" if uniformity else "~") + "exists-luzin-set",
    ]
    also = ["model9b-random-over-cohen"] if model_id == "model9-random-aleph2" else []
    for more, expected in (([], [model_id, *also]), (extra, [model_id])):
        res = query_joint_consistency(common + categories + more)
        assert not res.unbridged_axioms
        assert [m.id for m in res.pure_zfc_models] == expected


def test_category_bridges_and_model_mentions():
    bridges = scan_axiom_bridges()
    for aid, declaration in [
        ("meagre-covering-aleph-one", "meagreCoveringEqAleph1IndependentOfZFC"),
        ("meagre-uniformity-aleph-one", "meagreUniformityEqAleph1IndependentOfZFC"),
        ("exists-luzin-set", "existsLuzinSetIndependentOfZFC"),
    ]:
        assert bridges[aid].declaration == f"TopologyByExample.Forcing.{declaration}"
        spec = next(a for a in FORCING_AXIOMS if a.id == aid)
        assert bridges[aid].file == "lean/" + spec.forcing_module.replace(".", "/") + ".lean"
    hits = detect_axioms_in_text(r"cov(\mathcal{M}), non(ℳ), and a Luzin set")
    assert set(hits) == {
        "meagre-covering-aleph-one", "meagre-uniformity-aleph-one", "exists-luzin-set"
    }
    assert "exists-luzin-set" in detect_axioms_in_text("Lusin sets")
    assert "exists-luzin-set" not in detect_axioms_in_text("Luzin gaps")
    assert not detect_missing_models_in_text("Sacks model, cov(M), non(ℳ)")
    assert "cichon-measure-category" in detect_missing_models_in_text("cov(𝒩) and non(M)")
    assert "cichon-measure-category" in detect_missing_models_in_text("add(ℳ)")
    assert not detect_axioms_in_text(r"non(\mathcal{N}) = cov(N)")


def test_category_constraints_and_unknown_cells():
    for hypotheses in [
        ["exists-luzin-set", "~meagre-uniformity-aleph-one"],
        ["dominating-number-aleph-one", "~meagre-covering-aleph-one"],
        ["meagre-covering-aleph-one", "martins-axiom-sigma-centred", "~ch"],
    ]:
        assert not query_joint_consistency(hypotheses).certified_with_lc
    assert not query_joint_consistency(
        ["miller-principles", "~meagre-covering-aleph-one"]
    ).compatible_uncertain_models
    # The present Miller certificate leaves uniformity open.
    res = query_joint_consistency(["miller-principles", "meagre-uniformity-aleph-one"])
    assert not res.certified_with_lc
    assert "model13-miller" in {m.id for m in res.compatible_uncertain_models}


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
