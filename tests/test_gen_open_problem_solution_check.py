"""Unit tests for tools/gen_open_problem_solution_check.py (no Lean needed)."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

import pytest
import yaml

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


def test_declared_names_handle_a_namespace_wrapped_onto_the_next_line():
    text = """
public section
namespace
  Very.Long.Name
theorem t : True := trivial
end Very.Long.Name
end
"""
    assert gen._declared_names(text) == ["Very.Long.Name.t"]


def _record(resolution: str, forcing: str = "", **kw) -> object:
    return gen.Record("TBE-OP-0001", resolution, "Sol.thm", forcing, "Cat.P", "Cat", **kw)


def test_check_lines_assert_the_claimed_form():
    assert gen.render_check_lines(_record("proved"))[1] == "example : Cat.P := Sol.thm"
    assert gen.render_check_lines(_record("disproved"))[1] == "example : ¬ Cat.P := Sol.thm"
    ind = "\n".join(gen.render_check_lines(_record("independent", "F.model")))
    assert "Nonempty (TopologyByExample.Forcing.IndependentOfZFC Cat.P)" in ind
    assert "| exact Or.inl ⟨Sol.thm⟩" in ind and "| exact Or.inr (⟨Sol.thm⟩)" in ind
    assert "@F.model" in ind
    # An independence claim without a forcing declaration fails the check.
    assert "#guard false" in gen.render_check_lines(_record("independent"))
    # A literature resolution recording no side must be a full resolution: no consistency forms.
    lit = "\n".join(gen.render_check_lines(_record("literature_resolution")))
    assert lit.count("| exact") == 4 and "ConsistentWithZFC" not in lit
    assert "| exact Or.inl Sol.thm" in lit and "| exact Or.inr (Or.inl Sol.thm)" in lit


def test_half_awards_accept_a_bundle_or_an_implication_with_a_certificate():
    half = "\n".join(gen.render_check_lines(_record("literature_resolution", "F.cert", side="consistent_not")))
    assert "Nonempty (TopologyByExample.Forcing.ConsistentWithZFC (¬ Cat.P))" in half
    assert "ConsistentRelativeToSupercompact (¬ Cat.P)" in half
    # The implication and the certificate are checked against the same hypothesis `H`.
    assert "∃ H : Prop, (H → ¬ Cat.P) ∧ (Nonempty (TopologyByExample.Forcing.ConsistentWithZFC H)" in half
    for cert in ("⟨F.cert⟩", "⟨F.cert.toConsistentWithZFC⟩", "⟨F.cert.consistentNot⟩"):
        assert f"⟨_, Sol.thm, Or.inl {cert}⟩" in half
    assert "⟨_, Sol.thm, Or.inr ⟨F.cert⟩⟩" in half
    assert "assert_standard_axioms F.cert" in half
    # Without a certificate only the bundles are accepted.
    bare = "\n".join(gen.render_check_lines(_record("consistent", side="consistent")))
    assert "∃ H" not in bare and bare.count("| exact") == 2
    assert gen.accepted_forms(_record("consistent", "F.c", side="consistent")) == (
        "consistent", "supercompact", "implies")


def test_equivalence_awards_check_the_iff_with_its_polarity():
    eq = "\n".join(gen.render_check_lines(_record("equivalent", other="Cat.Q", other_module="Cat")))
    assert "(Cat.P ↔ Cat.Q) := by" in eq or "Cat.P ↔ Cat.Q := by" in eq
    assert "| exact Sol.thm" in eq and "| exact Sol.thm.symm" in eq
    neg = "\n".join(gen.render_check_lines(_record("equivalent", other="Cat.Q", negated=True)))
    assert "Cat.P ↔ ¬ Cat.Q" in neg
    assert "#guard false" in gen.render_check_lines(_record("equivalent"))
    # Several awards on one problem are labelled and kept in order in one shard.
    r1 = _record("literature_resolution", "F.c", side="consistent", index=1, count=2)
    r2 = _record("proved", index=2, count=2)
    assert gen.render_check_lines(r1)[0] == "-- TBE-OP-0001 award 1 (literature_resolution, consistent)"
    (text,) = gen.render_shards([r2, r1], audit=False, module_prefix="X", modules={}).values()
    assert text.index("award 1") < text.index("award 2")
    assert "import TopologyByExample.Axioms.Independence.PFA" in text


def test_model_questions_refuse_the_opposite_side_and_equivalences():
    named = _record("literature_resolution", "F.c", side="consistent_not", model_question="consistent_not")
    assert named.refusal == "" and "#guard false" not in gen.render_check_lines(named)
    assert "∃ H : Prop, (H → ¬ Cat.P)" in "\n".join(gen.render_check_lines(named))
    for r in (_record("literature_resolution", "F.c", side="consistent", model_question="consistent_not"),
              _record("equivalent", other="Cat.Q", model_question="consistent"),
              _record("equivalent", other="Cat.Q", other_model_question="consistent")):
        assert r.refusal and gen.render_check_lines(r)[-1] == "#guard false"


def test_orphan_report_finds_unawarded_statements(tmp_path):
    import json

    cat = tmp_path / "catalogue.json"
    cat.write_text(json.dumps({"problems": [
        {"id": "TBE-OP-0001", "lean_name": "Cat.Alpha"}, {"id": "TBE-OP-0002", "lean_name": "Cat.Beta"},
        {"id": "TBE-OP-0003", "lean_name": "Cat.Gamma"}, {"id": "TBE-OP-0004", "lean_name": "Cat.Delta"}]}))
    sols = tmp_path / "solutions"
    sols.mkdir()
    (sols / "TBE-OP-0003.yaml").write_text("problem_id: TBE-OP-0003\n")
    lean = tmp_path / "lean-solutions"
    lean.mkdir()
    (lean / "A.lean").write_text("""namespace S
theorem a : ¬ Cat.Alpha := sorry
theorem b (h : Cat.Delta) : Beta := sorry
theorem c : Cat.Gamma := sorry
def d : IndependentOfZFC Cat.Delta := sorry
theorem e (h : Cat.Alpha) : True := trivial
end S
""")
    found = {o["problem_id"]: o for o in gen.find_orphans(cat, sols, lean)}
    assert set(found) == {"TBE-OP-0001", "TBE-OP-0002", "TBE-OP-0004"}  # 0003 has an award
    assert found["TBE-OP-0001"]["exact"] == ["S.a"]
    assert found["TBE-OP-0002"]["exact"] == [] and found["TBE-OP-0002"]["mentions"] == ["S.b"]
    assert found["TBE-OP-0004"]["exact"] == ["S.d"]


def test_generator_checks_every_award_of_the_real_records():
    """The link check (generated in CI, never committed) has one check per award on record.

    Module resolution is skipped (it scans every Lean source); `lake build` of the generated
    shards is what checks the declarations themselves.
    """
    records = gen.load_records()
    expected = 0
    for path in sorted(gen.SOLUTIONS.glob("*.yaml")):
        raw = yaml.safe_load(path.read_text(encoding="utf-8"))
        expected += len(raw["awards"]) if "awards" in raw else 1
    assert len(records) == expected > 0
    shards = gen.render_shards(records, audit=False, module_prefix="LinkCheck", modules={})
    assert 0 < len(shards) <= gen.SHARD_COUNT
    text = "\n".join(shards.values())
    labels = [line for line in text.splitlines() if line.startswith("-- TBE-OP-")]
    assert len(labels) == expected
    assert sorted(labels) == sorted(f"-- {r.label}" for r in records)
    for r in records:
        assert f"assert_standard_axioms {gen._ident(r.declaration)}" in text
    assert "#guard false" not in text


def test_identifiers_are_quoted_when_needed():
    assert gen._ident("A.b'.c₁") == "A.b'.c₁"
    assert gen._ident("A.1x") == "A.«1x»"
