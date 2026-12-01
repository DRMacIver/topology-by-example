"""Witness inventories cannot bypass canonical validation."""

import importlib.util
from pathlib import Path

import pytest
from topology_by_example.content import load_content

pytestmark = pytest.mark.integration

spec = importlib.util.spec_from_file_location(
    "study_witness_certificate",
    Path(__file__).parents[1] / "tools/study_witness_certificate.py",
)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)


def inventory(pattern="1", recipe="one-point-space"):
    return {
        "properties": ["t0"],
        "rows": [{"pattern": pattern, "verified_witnesses": [recipe]}],
    }


def test_rejects_wrong_claim_and_invalid_recipe():
    with pytest.raises(ValueError, match="not verified"):
        module.render(load_content(), inventory("0"))
    with pytest.raises(ValueError):
        module.render(load_content(), inventory(recipe="sum(one-point-space)"))


def test_witness_is_reconstructed_and_audited():
    source, manifest = module.render(load_content(), inventory())
    assert len(manifest) == 1
    assert manifest[0]["pattern"] == "1"
    assert "assert_standard_axioms witness0" in source
    assert "theorem witness0" in source


def test_duplicate_patterns_rejected():
    data = inventory()
    data["rows"] *= 2
    with pytest.raises(ValueError, match="duplicate witness pattern"):
        module.render(load_content(), data)


def test_contradictory_recipe_rejected(monkeypatch):
    from types import SimpleNamespace

    monkeypatch.setattr(
        module, "evaluate", lambda *args: SimpleNamespace(contradictions=["conflict"])
    )
    with pytest.raises(ValueError, match="contradictory witness"):
        module.render(load_content(), inventory())


def test_multiline_recipe_is_normalized():
    data = inventory(recipe="sum(\n one-point-space,\n one-point-space)")
    source, manifest = module.render(load_content(), data)
    assert manifest[0]["recipe"] == "sum(one-point-space, one-point-space)"
    assert "-- 1: sum(one-point-space, one-point-space)" in source


def test_row_mode_preserves_nonpalindromic_bit_order():
    data = {
        "properties": ["t0", "connected", "has-isolated-point"],
        "rows": [{"pattern": "110", "verified_witnesses": ["empty-space"]}],
    }
    source, _ = module.render(load_content(), data, include_rows=True)
    assert "fun i ↦ (3 : Nat).testBit i.val" in source
    assert "theorem existsRow0" in source
    assert "theorem lower_bound : 1 ≤ realisedRows.ncard" in source
    assert "def witnessWord (_i : Fin 1) : Nat := 3" in source
    assert "decide_eq_false_iff_not" in source


@pytest.mark.parametrize("duplicate", [False, True])
def test_recipe_rendering_leaves_canonical_content_unchanged(duplicate):
    content = load_content()
    spaces = dict(content.spaces)
    rows = dict(content._rows)
    data = inventory(recipe="sum(one-point-space, one-point-space)")
    if duplicate:
        data["rows"] *= 2
        with pytest.raises(ValueError, match="duplicate witness pattern"):
            module.render(content, data)
    else:
        module.render(content, data)
    assert content.spaces == spaces
    assert content._rows == rows
