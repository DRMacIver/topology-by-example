"""The Lean generator for studies whose witnesses are products, and the shared witness-tree
constructor `Expr.node`, on the synthetic fixture tests/fixtures/content.

The content side of a product study (a slice attribute ``combine: product`` and a Python
algorithm that builds products) does not exist yet, so these tests set the attribute on a loaded
slice and make the Python algorithm build ``product`` nodes where it would build ``sum`` nodes.
"""

from __future__ import annotations

from pathlib import Path

import pytest

from topology_by_example import slices
from topology_by_example.content import load_content
from topology_by_example.content_lean import (
    COMBINATORS,
    _expr_leaves,
    _lean_expr,
    _render_slice,
    _render_slice_theorems,
    slice_combine,
)

FIXTURE = Path(__file__).parent / "fixtures" / "content"
NS = "TopologyByExample.Slices.Toy"


@pytest.fixture
def toy():
    return load_content(FIXTURE)


def _product_of(spaces):
    e = spaces[0]
    for b in spaces[1:]:
        e = ("product", (e, b))
    return e


def _as_product_study(s, lean=None):
    """The slice, marked as combining its witnesses by products (and optionally formalised)."""
    s.combine = "product"
    if lean is not None:
        s.lean = lean
    return s


def test_combine_defaults_to_sum(toy):
    s = toy.slices["toy"]
    assert slice_combine(s) == "sum"
    s.combine = None
    assert slice_combine(s) == "sum"
    s.combine = "product"
    assert slice_combine(s) == "product"
    s.combine = "wedge"
    with pytest.raises(ValueError, match="unknown combine 'wedge'"):
        slice_combine(s)
    assert COMBINATORS == {"sum": ".sum", "product": ".prod"}


def test_lean_expr_uses_the_shared_node():
    index = {"a": 0, "b": 1, "c": 2}
    e = ("sum", (("sum", ("a", "b")), "c"))
    assert _lean_expr(e, index) == ".node (.node (.base 0) (.base 1)) (.base 2)"
    assert _expr_leaves(e, index) == [0, 1, 2]
    p = ("product", (("product", ("a", "b")), "c"))
    # the same tree: only its evaluation (`Expr.evalBy .prod`) differs
    assert _lean_expr(p, index, "product") == _lean_expr(e, index)
    assert _expr_leaves(p, index, "product") == [0, 1, 2]
    assert _lean_expr("b", index, "product") == ".base 1"


def test_lean_expr_rejects_other_operators():
    index = {"a": 0, "b": 1}
    with pytest.raises(ValueError, match="'product' is not supported"):
        _lean_expr(("product", ("a", "b")), index)
    with pytest.raises(ValueError, match="'sum' is not supported"):
        _lean_expr(("sum", ("a", "b")), index, "product")
    with pytest.raises(ValueError, match="'one-point-compactification' is not supported"):
        _expr_leaves(("one-point-compactification", ("a",)), index)


def test_sum_study_renders_node(toy):
    text = "\n".join(_render_slice(toy, toy.slices["toy"]))
    assert ".witness (.node (" in text
    assert ".sum (" not in text


def test_product_study_table(toy, monkeypatch):
    monkeypatch.setattr(slices, "sum_of", _product_of)
    s = _as_product_study(toy.slices["toy"])
    text = "\n".join(_render_slice(toy, s))
    # the per-row comparison is unchanged: the same table of full outcomes against `solve`
    assert "def toyTable : List (Row 3 × Outcome 3 4) := [" in text
    assert f"example : toyTable.all (fun e ↦ {NS}.data.solve e.1 == e.2) = true := by" in text
    assert ".witness (.node (" in text and ".prod" not in text


def test_product_study_correctness_shape(toy, monkeypatch):
    monkeypatch.setattr(slices, "sum_of", _product_of)
    lean = {"module": f"{NS}.Complete", "correctness": f"{NS}.solve_correct_library",
            "completeness": f"{NS}.exists_topCat_realises_iff_consistent",
            "count": f"{NS}.ncard_setOf_realisable"}
    s = _as_product_study(toy.slices["toy"], lean)
    text = "\n".join(_render_slice(toy, s))
    assert (f"example : ∃ B : Fin 4 → TopCat.{{0}}, ∀ r : Row 3,\n"
            f"    ({NS}.data.solve r).CorrectBy .prod {NS}.data {NS}.prop B r :=\n"
            f"  ⟨_, fun r ↦ {NS}.solve_correct_library r⟩") in text
    assert (f"example : ∀ r : Row 3, (∃ X : TopCat.{{u}}, Realises {NS}.prop X r) ↔ "
            f"{NS}.data.Consistent r :=\n  fun r ↦ {NS}.exists_topCat_realises_iff_consistent r") in text
    assert f"#print axioms {NS}.solve_correct_library" in text
    assert f"#print axioms {NS}.ncard_setOf_realisable" in text
    # a sum study keeps `Outcome.Correct`
    s.combine = "sum"
    monkeypatch.undo()
    text = "\n".join(_render_slice(toy, s))
    assert f"({NS}.data.solve r).Correct {NS}.data {NS}.prop B r :=" in text
    assert "CorrectBy" not in text


def test_product_study_with_open_rows_not_supported(toy):
    s = _as_product_study(toy.slices["toy"], {"module": "M", "correctness": "A.c", "completeness": "A.d"})
    with pytest.raises(ValueError, match="with open rows is not supported"):
        _render_slice_theorems(s, NS, 3, 4, open_rows=True, combine="product")
    # a sum study with open rows keeps the `solveExcept` shape
    text = "\n".join(_render_slice_theorems(s, NS, 3, 4, open_rows=True))
    assert f"({NS}.data.solveExcept {NS}.openRows r).Correct" in text
