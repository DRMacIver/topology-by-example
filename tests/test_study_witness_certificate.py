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


def test_witness_import_plan_survives_unrelated_catalogue_addition(monkeypatch):
    from study_import_plan import imports_from_plan, select_import_plan

    modules = ["Synthetic.A"]
    monkeypatch.setattr(module, "hand_written_modules", lambda: list(modules))
    content = load_content()
    spaces, rows = dict(content.spaces), dict(content._rows)
    parts, witnesses = module.render_parts(content, inventory(), include_rows=True)
    plan = select_import_plan(parts.non_import_source, parts.imports, module_prefix="Synthetic.Bundle")
    modules.append("Synthetic.UnrelatedConditionalSpace")
    current, current_witnesses = module.render_parts(content, inventory(), include_rows=True)
    retained = select_import_plan(current.non_import_source, current.imports,
                                 module_prefix="Synthetic.Bundle", previous_plan=plan)
    source, selected_witnesses = module.render(
        content, inventory(), include_rows=True, imports=imports_from_plan(retained))
    assert current.non_import_source == parts.non_import_source
    assert current.render() != parts.render()
    assert source == parts.render()
    assert witnesses == current_witnesses == selected_witnesses
    assert content.spaces == spaces
    assert content._rows == rows


@pytest.mark.parametrize("change_rows", [False, True])
def test_witness_body_change_refreshes_import_plan(monkeypatch, change_rows):
    from study_import_plan import imports_from_plan, select_import_plan

    modules = ["Synthetic.A"]
    monkeypatch.setattr(module, "hand_written_modules", lambda: list(modules))
    content = load_content()
    old, _ = module.render_parts(content, inventory())
    plan = select_import_plan(old.non_import_source, old.imports, module_prefix="Synthetic.Bundle")
    modules.append("Synthetic.New")
    # The row remains the same, but the selected carrier/proof or row interface changes.
    changed = inventory(recipe="one-point-space" if change_rows
                        else "sum(one-point-space, one-point-space)")
    current, _ = module.render_parts(content, changed, include_rows=change_rows)
    fresh = select_import_plan(current.non_import_source, current.imports,
                              module_prefix="Synthetic.Bundle", previous_plan=plan)
    assert fresh["body_sha256"] != plan["body_sha256"]
    assert imports_from_plan(fresh) == current.imports


def test_witness_explicit_imports_preserve_order_and_cannot_bypass_validation(monkeypatch):
    from study_import_plan import ImportSpec

    monkeypatch.setattr(module, "hand_written_modules", lambda: ["Synthetic.A"])
    imports = [ImportSpec("public meta import", "Synthetic.Provider"),
               ImportSpec("public import", "Mathlib"),
               ImportSpec("import", "TopologyByExample.Crosswalk.AssertDecl"),
               ImportSpec("import all", "TopologyByExample.Slices.SparseBounds")]
    source, _ = module.render(load_content(), inventory(), imports=imports)
    assert "public meta import Synthetic.Provider\npublic import Mathlib\n" in source
    assert "import all TopologyByExample.Slices.SparseBounds\n" in source
    assert "import Synthetic.A\n" not in source
    with pytest.raises(ValueError, match="missing required imports"):
        module.render(load_content(), inventory(), imports=[])
    with pytest.raises(ValueError, match="not verified"):
        module.render(load_content(), inventory("0"), imports=imports)
