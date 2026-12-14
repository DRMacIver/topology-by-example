"""Unit tests for tools/gen_open_problem_solution_check.py (no Lean needed)."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

_SCRIPT = Path(__file__).parents[1] / "tools" / "gen_open_problem_solution_check.py"
_spec = importlib.util.spec_from_file_location("gen_open_problem_solution_check", _SCRIPT)
gen = importlib.util.module_from_spec(_spec)
sys.modules["gen_open_problem_solution_check"] = gen
_spec.loader.exec_module(gen)


def test_declared_names_track_namespaces_sections_and_comments():
    text = """
/-! doc with theorem fake -/
namespace A.B
theorem t1 : True := trivial
section
@[simp] theorem t2 : True := trivial
end
-- theorem commented : True
/- theorem blocked : True /- nested -/ -/
protected def C.t3 : Nat := 0
theorem _root_.Top.t4 : True := trivial
end A.B
noncomputable def t5 : Nat := 0
"""
    assert gen._declared_names(text) == ["A.B.t1", "A.B.t2", "A.B.C.t3", "Top.t4", "t5"]


def _record(resolution: str, forcing: str = "") -> object:
    return gen.Record("TBE-OP-0001", resolution, "Sol.thm", forcing, "Cat.P", "Cat")


def test_check_lines_assert_the_claimed_form():
    assert gen.render_check_lines(_record("proved"))[1] == "example : Cat.P := Sol.thm"
    assert gen.render_check_lines(_record("disproved"))[1] == "example : ¬ Cat.P := Sol.thm"
    ind = "\n".join(gen.render_check_lines(_record("independent", "F.model")))
    assert "Nonempty (TopologyByExample.Forcing.IndependentOfZFC Cat.P)" in ind
    assert "| exact Or.inl ⟨Sol.thm⟩" in ind and "| exact Or.inr (⟨Sol.thm⟩)" in ind
    assert "@F.model" in ind
    # An independence claim without a forcing declaration fails the check.
    assert "#guard false" in gen.render_check_lines(_record("independent"))
    lit = "\n".join(gen.render_check_lines(_record("literature_resolution")))
    assert lit.count("| exact") == len(gen.FORMS)
    assert "| exact Or.inl Sol.thm" in lit and "| exact Or.inr (Or.inl Sol.thm)" in lit


def test_identifiers_are_quoted_when_needed():
    assert gen._ident("A.b'.c₁") == "A.b'.c₁"
    assert gen._ident("A.1x") == "A.«1x»"
