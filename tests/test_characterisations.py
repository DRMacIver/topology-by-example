"""Characterisation theorems on the synthetic fixture tests/fixtures/content (toy data only).

The toy fixture: properties alpha, beta, gamma; alpha => beta; base spaces top (alpha, gamma; beta
derived), s011, s110 (alpha, not gamma), s001. Here a secondary property delta is added, with
"every delta space is homeomorphic to top or to s110": both are alpha and beta and differ on gamma,
so the characterisation induces "delta => alpha" and "delta => beta" (for the properties that have an
invariance lemma) and nothing about gamma.
"""

from __future__ import annotations

import shutil
from pathlib import Path

import pytest

from study_fixtures import forms
from topology_by_example.content import (
    induced_clauses,
    induced_implications,
    load_content,
    propagate,
    space_row,
    validate_content,
)
from topology_by_example.content_lean import _characterisation, _induced, _invariance
from topology_by_example.slices import slice_theorems, theory_projection_problems

FIXTURE = Path(__file__).parent / "fixtures" / "content"
CHAR = "delta-characterisation"


def write(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def value(v: str, status: str = "proved") -> str:
    src = "sources: [{source: toy, locator: here}]\n" if status == "claimed" else ""
    lean = "lean: instance\n" if status == "lean" else ""
    return f"---\nvalue: {v}\nstatus: {status}\n{lean}{src}---\nToy value.\n"


def invariant(root: Path, pid: str) -> None:
    p = root / "properties" / f"{pid}.md"
    text = p.read_text()
    p.write_text(text.replace(f"lean: Toy{pid.title()} X\n",
                              f"lean: Toy{pid.title()} X\nlean_invariant: Toy.{pid}_iff\n"))


def characterisation(root: Path, spaces: str = "top, s110", status: str = "proved", lean: str = "") -> None:
    write(root / "theorems" / f"{CHAR}.md",
          f"---\nname: Delta spaces are top or s110\nkind: characterisation\nhypotheses: [delta]\n"
          f"spaces: [{spaces}]\nstatus: {status}\n{lean}---\n## Statement\n\nToy.\n")


@pytest.fixture
def root(tmp_path):
    """The toy content with delta (secondary, invariant), alpha and beta invariant (gamma not),
    top and s110 recorded as delta, and the characterisation."""
    dst = tmp_path / "content"
    shutil.copytree(FIXTURE, dst)
    write(dst / "properties" / "delta.md",
          f"---\nname: Delta\n{forms('delta')}role: secondary\nlean: ToyDelta X\nlean_invariant: Toy.delta_iff\n"
          "---\nA secondary property.\n")
    invariant(dst, "alpha")
    invariant(dst, "beta")
    for s in ("top", "s110"):
        write(dst / "spaces" / s / "delta.md", value("true"))
    characterisation(dst)
    return dst


def test_valid_and_induced_clauses(root):
    c = load_content(root)
    assert validate_content(c) == []
    xs = induced_clauses(c)
    assert [(x.property, x.value) for x in xs] == [("alpha", True), ("beta", True)]  # not gamma: no lemma
    assert all(x.characterisation == CHAR and x.spaces == ("top", "s110") for x in xs)
    t = xs[0].theorem
    assert (t.id, t.kind, t.hypotheses, t.conclusion, t.induced_by) == (CHAR, "implication", (("delta", True),),
                                                                        ("alpha", True), CHAR)


def test_no_clause_where_the_listed_spaces_disagree(root):
    invariant(root, "gamma")  # top is gamma, s110 is not
    c = load_content(root)
    assert "gamma" not in {x.property for x in induced_clauses(c)}


def test_induced_clause_status_is_the_weakest(root):
    # top's alpha becomes claimed: the clause "delta => alpha" is then only claimed
    write(root / "spaces" / "top" / "alpha.md", value("true", "claimed"))
    c = load_content(root)
    status = {x.property: x.status for x in induced_clauses(c)}
    assert status["alpha"] == "claimed"
    assert status["beta"] == "claimed"  # top's beta is derived from its alpha


def test_derivations_use_induced_clauses(root):
    write(root / "spaces" / "d" / "index.md", "---\nname: d\nconstruction: base\nlean: null\n---\nToy.\n")
    write(root / "spaces" / "d" / "delta.md", value("true"))
    c = load_content(root)
    row = space_row(c, "d")
    assert row.get("alpha") is True and row.derivations["alpha"].theorem == CHAR
    # by contraposition: s001 is not alpha, so not delta
    d = space_row(c, "s001").derivations["delta"]
    assert (d.value, d.theorem) == (False, CHAR)
    # a characterisation is never applied to the spaces it lists (its clauses rest on their values)
    assert all(x.theorem != CHAR for x in space_row(c, "top").derivations.values())
    assert induced_implications(c, subject="top") == []
    assert len(induced_implications(c, subject="d")) == 2


def test_induced_clause_loses_ties_to_an_implication(root):
    write(root / "theorems" / "delta-implies-beta.md",
          "---\nname: Delta implies beta\nkind: implication\nhypotheses: [delta]\nconclusion: beta\n"
          "status: proved\n---\nToy.\n")
    write(root / "spaces" / "d" / "index.md", "---\nname: d\nconstruction: base\nlean: null\n---\nToy.\n")
    write(root / "spaces" / "d" / "delta.md", value("true"))
    c = load_content(root)
    assert space_row(c, "d").derivations["beta"].theorem == "delta-implies-beta"


def test_deferred_rule_in_propagate():
    from topology_by_example.content import Derivation

    facts = {("x", "p"): Derivation(True, "lean", recorded=True)}
    clauses = [("char", "lean", (("x", "p", False), ("x", "q", True))),
               ("zz-imp", "lean", (("x", "p", False), ("x", "q", True)))]
    known, _ = propagate(facts, clauses)
    assert known[("x", "q")].theorem == "char"  # by id, without the rule
    known, _ = propagate(facts, clauses, deferred={"char"})
    assert known[("x", "q")].theorem == "zz-imp"


def test_sharpness(root):
    characterisation(root, spaces="top, s011")  # s011 is not delta
    probs = validate_content(load_content(root))
    assert any("s011 does not satisfy the hypothesis delta" in p for p in probs)


def test_guard_against_listing_a_space_twice(root):
    shutil.copytree(root / "spaces" / "top", root / "spaces" / "top2")
    characterisation(root, spaces="top, top2")
    probs = validate_content(load_content(root))
    assert any("top and top2 have the same values" in p for p in probs)
    characterisation(root, spaces="top, top")
    assert any("listed twice" in p for p in validate_content(load_content(root)))


def test_characterisation_fields(root):
    write(root / "theorems" / "bad.md", "---\nname: Bad\nkind: characterisation\nhypotheses: [delta]\n"
          "conclusion: alpha\nspaces: [top]\nstatus: proved\n---\nx\n")
    c = load_content(root)
    assert any("bad.md" in p and "conclusion" in p for p in c.problems)
    write(root / "theorems" / "bad.md", "---\nname: Bad\nkind: implication\nhypotheses: [delta]\n"
          "conclusion: alpha\nspaces: [top]\nstatus: proved\n---\nx\n")
    assert any("'spaces' is a field of characterisations only" in p for p in load_content(root).problems)


def test_slices_project_but_never_list_induced_clauses(root):
    c = load_content(root)
    s = c.slices["toy"]
    assert CHAR not in {t.id for t in slice_theorems(c, s)}
    assert theory_projection_problems(c, s) == []


@pytest.mark.parametrize("custom_proof", [False, True])
def test_generator_output(root, custom_proof):
    if custom_proof:
        p = root / "theorems" / "alpha-implies-beta.md"
        p.write_text(p.read_text().replace("lean: instance", "lean: Toy.X\nlean_proof: Toy.X X"))
    for s, ty in (("top", "ToyTop"), ("s110", "ToyS110")):
        p = root / "spaces" / s / "index.md"
        p.write_text(p.read_text().replace("lean: null", f"lean: {{type: {ty}, module: Toy}}"))
        for f in (root / "spaces" / s).glob("*.md"):
            if f.name != "index.md":
                f.write_text(f.read_text().replace("status: proved", "status: lean\nlean: instance")
                             .replace("status: claimed", "status: lean\nlean: instance"))
    characterisation(root, status="lean", lean="lean: Toy.char\n")
    c = load_content(root)
    assert validate_content(c) == []
    t = c.theorems[CHAR]
    assert _characterisation(c, t) == [
        "example (X : Type u) [TopologicalSpace X] [ToyDelta X] :",
        "    Nonempty (X ≃ₜ ToyTop) ∨ Nonempty (X ≃ₜ ToyS110) :=",
        "    Toy.char (X := X)"]
    assert _invariance(c, "alpha")[-1] == "    Toy.alpha_iff e"
    (beta,) = [x for x in induced_clauses(c) if x.property == "beta"]
    assert beta.status == "lean"
    text = "\n".join(_induced(c, beta))
    # top's beta is derived from its alpha by "alpha => beta", stated at its type and applied
    assert "have i_1 : (ToyAlpha ToyTop) → ToyBeta ToyTop := by" in text
    if custom_proof:
        assert "exact (Toy.X ToyTop : ToyBeta ToyTop)" in text
        assert "Toy.X X" not in text
    assert "have v_beta : ToyBeta ToyTop := (i_1 v_alpha)" in text
    assert "rcases Toy.char (X := X) with h | h" in text
    assert "  · exact (Toy.beta_iff h.some).2 s2" in text
