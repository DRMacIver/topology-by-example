"""Structural dispatch and evidence for parameterized applications."""
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import theorem_applications as applications


def test_outer_constructor_ignores_nested_operators():
    shape = applications.carrier_shape
    assert shape("(X × (Y ⊕ Z))") == "Prod"
    assert shape("(X × Y) ⊕ Z") == "Sum"
    assert shape("OnePoint (X × Y)") == "OnePoint"
    assert shape("ℕ → (X × Y)") == "Function"
    assert shape("(((X)))") == "*"


def test_harvest_direct_and_equivalence_both_signs(tmp_path, monkeypatch):
    monkeypatch.setattr(applications, "ROOT", tmp_path)
    folder = tmp_path / "lean/TopologyByExample/OpenProblems/Solutions"
    folder.mkdir(parents=True)
    (folder / "Examples.lean").write_text(
        "variable {X Y : Type}\n"
        "theorem exclude [Nonempty X] : ¬P (X ⊕ Y) := proof\n"
        "theorem reflect : P (X × Y) ↔ P X ∧ P Y := proof\n"
        "private theorem hidden : P X := proof\n"
    )
    matches = applications.harvest({"P"})
    assert [(d.short_name, m) for d, m in matches["P", False, "Sum"]] == [("exclude", "apply")]
    for sign in (False, True):
        assert [(d.short_name, m) for d, m in matches["P", sign, "Prod"]] == [("reflect", "iff")]
    assert not matches["P", True, "*"]


def test_combine_distinct_methods_only_on_the_same_recipe_and_keep_negative_hits():
    rows = [("x", ("p", "~q"), ["a", "b"]), ("y", ("p", "~q"), ["b"])]
    outcomes = applications.coverage(rows, {("x", "p", "one"), ("x", "~q", "two"),
                                           ("y", "q", "three")})
    assert outcomes[0]["remaining"] == []
    assert outcomes[0]["found"] == {"p": ["one"], "~q": ["two"]}
    assert outcomes[1]["remaining"] == ["p", "~q"]
    assert outcomes[1]["refuted"] == {"~q": ["three"]}
