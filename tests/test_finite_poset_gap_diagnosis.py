"""Check the gap diagnosis on synthetic coverage data and small posets."""

import importlib
from pathlib import Path

import pytest


@pytest.fixture(scope="module")
def diagnosis():
    tools = str(Path(__file__).parents[1] / "tools")
    with pytest.MonkeyPatch.context() as patch:
        patch.syspath_prepend(tools)
        yield importlib.import_module("finite_poset_gap_diagnosis")


def profile(diagnosis, *true):
    return sum(1 << diagnosis.INDEX[p] for p in ("connected", *true))


def witness(diagnosis, label, *true):
    return diagnosis.Witness(label, "synthetic", 3, profile(diagnosis, *true))


def test_allowed_projections_apply_forbidden_literals(diagnosis):
    props = ["extra", *diagnosis.PROJECTED]
    row = lambda *true: "".join("1" if p in true else "0" for p in props)
    frontier = {"properties": props, "candidate_enumeration_complete": True,
                "candidate_profiles": {"witnessed": [row("extra", "rigid"), row("rigid")],
                                       "no-compatible-bounded-poset": [row("h-space")]}}
    assert diagnosis.allowed_projections(frontier) == {
        1 << diagnosis.INDEX["rigid"], 1 << diagnosis.INDEX["h-space"]}
    assert diagnosis.allowed_projections(frontier, [["h-space"]]) == {1 << diagnosis.INDEX["rigid"]}
    with pytest.raises(ValueError):
        diagnosis.allowed_projections({**frontier, "candidate_enumeration_complete": False})


def test_repair_sets_classes_and_conjectures(diagnosis):
    witnesses = [witness(diagnosis, "fixed", "fixed-point-property"),
                 witness(diagnosis, "rigid", "rigid")]
    target = profile(diagnosis, "fixed-point-property", "rigid")
    allowed = {w.profile for w in witnesses} | {target}
    report = diagnosis.diagnose(allowed, witnesses, catalogue_points=5)
    assert report["allowed_complete_projections"] == 3
    assert report["witnessed_complete_projections"] == 2
    [gap] = report["gaps"]
    assert sorted(gap["literals"]) == ["fixed-point-property", "rigid"]
    assert gap["allowed_completions"] == 1
    [nearest] = gap["nearest_witnesses"]
    assert nearest["distance"] == 1 and nearest["count"] == 2
    repairs = {tuple(r["violates"]): r["class"] for r in gap["repair_sets"]}
    assert repairs == {("rigid",): "decorate", ("fixed-point-property",): "new-core"}
    assert gap["classification"] == "decorate"
    assert gap["unwitnessed_through"] == 5
    assert {m["dropped"]: m["witness_count"] for m in gap["near_misses"]} == {
        "rigid": 1, "fixed-point-property": 1}
    [rule] = report["conjectured_rules"]
    assert sorted(rule["clause"]) == ["~fixed-point-property", "~rigid"]
    assert rule["would_settle_gaps"] == [1]
    assert "Gap 1" in diagnosis.text_report(report)


def test_a_witnessed_gap_is_rejected(diagnosis):
    witnesses = [witness(diagnosis, "both", "rigid", "h-space")]
    with pytest.raises(ValueError):
        diagnosis.diagnose({witnesses[0].profile}, witnesses, [["rigid"]])


def test_classification_table_is_complete(diagnosis):
    assert set(diagnosis.CORE_INVARIANCE) == set(diagnosis.PROPERTIES)
    assert {k for k, _ in diagnosis.CORE_INVARIANCE.values()} <= {"invariant", "sensitive", "unknown"}
    for name in diagnosis.PASSES_TO_CORE:
        assert diagnosis.CORE_INVARIANCE[name][0] == "sensitive"
    assert diagnosis.classify(["rigid", "~semiregular"]) == "decorate"
    assert diagnosis.classify(["fixed-point-property", "~h-space"]) == "new-core"
    assert diagnosis.classify(["rigid", "h-space"]) == "mixed"


def test_beat_extensions_keep_the_core(diagnosis):
    chain = diagnosis.order_from_covers(2, [[0, 1]])
    extensions = list(diagnosis.beat_extensions(chain))
    assert extensions and all(len(e) == 3 for e in extensions)
    assert all(len(diagnosis.core_of(e)) == 1 for e in extensions)
    assert len(diagnosis.core_of(diagnosis.order_from_covers(4, [[0, 2], [0, 3], [1, 2], [1, 3]]))) == 4


def test_beat_check_agrees_with_the_table(diagnosis):
    result = diagnosis.beat_check(5)
    assert result["pairs"] > 0
    assert result["disagreements_with_table"] == []


def test_blocked_decoration(diagnosis):
    values = {p: False for p in diagnosis.PROJECTED}
    assert diagnosis.blocked_by_core(["dim-at-most-one", "rigid", "~normal"], values) == ["dim-at-most-one"]


def test_twin_beat_points_break_commutativity(diagnosis):
    point = diagnosis.order_from_covers(1, [])
    result = diagnosis.probe_decorations(["~abelian-homeomorphism-group", "connected"], point, 100)
    assert result["found"] and result["copies"] == 3 and result["n"] == 4


def test_full_property_set(diagnosis):
    """Over all 32 coordinates the nine homotopy coordinates are core-invariant."""
    try:
        diagnosis.use_properties(diagnosis.PROPERTIES)
        assert diagnosis.WIDTH == 32
        result = diagnosis.beat_check(5)
        assert result["disagreements_with_table"] == []
        assert all(diagnosis.CORE_INVARIANCE[p][0] == "invariant" for p in diagnosis.NINE)
        assert diagnosis.classify(["simply-connected", "~aspherical"]) == "new-core"
    finally:
        diagnosis.use_properties(diagnosis.PROJECTED)
