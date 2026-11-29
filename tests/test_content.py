"""Unit tests for the canonical-layer tooling, on the synthetic fixture tests/fixtures/content.

The fixture has properties alpha, beta, gamma; one implication alpha => beta; sum transfer
theorems (iff-all) for all three; base spaces top (111), s011, s110, s001; and pair = s110 + s001.
"""

import shutil
from pathlib import Path

import pytest

from topology_by_example.content import (
    evaluate,
    expand_rule,
    grid,
    grid_problems,
    grid_totals,
    load_content,
    parse_expr,
    space_row,
    validate_content,
)
from topology_by_example.content_lean import _render_slice, render, render_slices, slice_lean_name
from topology_by_example.slices import (
    Independent,
    Refuted,
    Witness,
    check_slice,
    compare_pinned,
    decide,
    meet_irreducibles,
    parse_row,
    pretty,
    row_str,
    status_rollup,
    unentailed_clauses,
)

FIXTURE = Path(__file__).parent / "fixtures" / "content"


@pytest.fixture
def toy():
    return load_content(FIXTURE)


@pytest.fixture
def copy(tmp_path):
    dst = tmp_path / "content"
    shutil.copytree(FIXTURE, dst)
    return dst


def write(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def test_fixture_valid(toy):
    assert validate_content(toy) == []
    assert set(toy.spaces) == {"top", "s011", "s110", "s001", "pair"}


def test_expand_rule():
    assert expand_rule("all-implies", "p", 2) == ((("arg1", "p", False), ("arg2", "p", False), ("result", "p", True)),)
    assert len(expand_rule("iff-all", "p", 2)) == 3


def test_space_row_and_derivations(toy):
    r = space_row(toy, "s001")
    assert r.values == {"alpha": False, "beta": False, "gamma": True}
    d = r.derivations["alpha"]
    assert d.theorem == "alpha-implies-beta" and d.premises == (("s001", "beta", False),)
    # the derived status is the weakest of the theorem (lean) and the premise (proved)
    assert d.status == "proved"


def test_constructed_space_row(toy):
    r = space_row(toy, "pair")
    assert r.values == {"alpha": False, "beta": False, "gamma": False}
    assert r.derivations["gamma"].theorem == "sum-gamma"


def test_status_is_weakest_dependency(toy):
    # top's gamma is claimed; anything derived from it is at most claimed
    assert space_row(toy, "top").derivations["gamma"].status == "claimed"
    row = evaluate(toy, parse_expr("sum(top, s011)"))
    assert row.derivations["gamma"].status == "claimed"
    assert row.derivations["beta"].status == "proved"


def test_evaluate_unknown(toy, copy):
    # with only one direction of the sum rule for alpha, sum(s011, top) no longer determines alpha=False
    write(copy / "theorems" / "sum-alpha.md",
          "---\nname: x\nkind: transfer\noperator: sum\nrule: all-implies\nproperty: alpha\nstatus: proved\n---\nx\n")
    c = load_content(copy)
    row = evaluate(c, parse_expr("sum(s011, top)"))
    assert row.get("alpha") is None
    assert row.get("gamma") is True


def test_parse_expr_and_pretty():
    e = parse_expr("sum(sum(a, b), c)")
    assert e == ("sum", (("sum", ("a", "b")), "c"))
    assert pretty(e) == "a + b + c"


def test_decide(toy):
    s = toy.slices["toy"]
    assert decide(toy, s, parse_row(s, "100")) == Refuted("alpha-implies-beta")
    assert decide(toy, s, parse_row(s, "111")) == Witness("top")
    assert decide(toy, s, parse_row(s, "011")) == Witness("s011")
    w = decide(toy, s, parse_row(s, "000"))
    assert isinstance(w, Witness) and sorted(w.expression[1][0][1] + (w.expression[1][1],)) == ["s001", "s011", "s110"]
    assert parse_row(s, "~alpha,beta,~gamma") == parse_row(s, "010")
    with pytest.raises(ValueError):
        parse_row(s, "alpha,beta")


def test_slice_check_passes(toy):
    rep = check_slice(toy, toy.slices["toy"])
    assert rep.problems == []
    assert len(rep.results) == 8
    assert sum(1 for r in rep.results.values() if r.kind == "refuted") == 2


def test_meet_irreducibles():
    rows = [int(r[::-1], 2) for r in ("000", "010", "001", "011", "110", "111")]
    got = {row_str(r, 3) for r in meet_irreducibles(rows, 3)}
    assert got == {"011", "110", "001"}


def test_slice_check_flags_missing_and_redundant_base(toy, copy):
    write(copy / "slices" / "toy.md",
          "---\nname: t\nproperties: [alpha, beta, gamma]\nbase_spaces: [top, s011, s110, pair]\ntop_space: top\n---\nt\n")
    c = load_content(copy)
    probs = check_slice(c, c.slices["toy"]).problems
    assert any("no base space for the meet-irreducible row 001" in p for p in probs)
    assert any("redundant base space(s) pair" in p for p in probs)


def test_independent_pair(copy):
    write(copy / "axioms" / "toy-axiom.md", "---\nname: Toy axiom\nconsistency: cited\n---\nToy.\n")
    write(copy / "spaces" / "s001" / "index.md",
          "---\nname: s001\nconstruction: base\nrequires: [toy-axiom]\nlean: null\n---\nNeeds the axiom.\n")
    write(copy / "theorems" / "gamma-implies-beta.md",
          "---\nname: g\nkind: implication\nhypotheses: [gamma]\nconclusion: beta\naxioms: [~toy-axiom]\nstatus: proved\n---\nx\n")
    c = load_content(copy)
    assert validate_content(c) == []
    s = c.slices["toy"]
    res = decide(c, s, parse_row(s, "001"))
    assert isinstance(res, Independent)
    assert res.witness == Witness(("sum", ("s011", "s001")), ("toy-axiom",))
    assert res.refutation == Refuted("gamma-implies-beta", ("~toy-axiom",))


def test_contradiction_detected(copy):
    write(copy / "spaces" / "s110" / "beta.md", "---\nvalue: false\nstatus: proved\n---\nWrong.\n")
    probs = validate_content(load_content(copy))
    assert any("contradict" in p and "alpha-implies-beta" in p for p in probs)


def test_reference_and_schema_errors(copy):
    write(copy / "theorems" / "bad.md",
          "---\nname: b\nkind: implication\nhypotheses: [nope]\nconclusion: beta\nstatus: lean\n---\nx\n")
    write(copy / "spaces" / "top" / "beta.md", "---\nvalue: true\nstatus: proved\nlean: foo\n---\nx\n")
    write(copy / "spaces" / "s011" / "index.md",
          "---\nname: s\nconstruction: base\nrequires: [missing-axiom]\nlean: null\n---\nx\n")
    write(copy / "properties" / "Bad_Id.md", "---\nname: b\n---\nx\n")
    probs = validate_content(load_content(copy))
    text = "\n".join(probs)
    assert "unknown property 'nope'" in text
    assert "'lean' must be given exactly when status is lean" in text
    assert "missing-axiom" in text
    assert "not a kebab-case slug" in text


def test_claimed_needs_sources(copy):
    write(copy / "spaces" / "top" / "gamma.md", "---\nvalue: true\nstatus: claimed\n---\nx\n")
    assert any("must cite its sources" in p for p in validate_content(load_content(copy)))


def test_grid_completeness(copy):
    c = load_content(copy)
    cells = grid(c)
    assert grid_problems(cells) == []
    assert grid_totals(cells)["by_value"]["unknown"] == 0
    write(copy / "properties" / "delta.md", "---\nname: Delta\n---\nA new property.\n")
    c = load_content(copy)
    probs = grid_problems(grid(c))
    assert len(probs) == 5 and all("delta" in p for p in probs)
    for s in ("top", "s011", "s110", "s001", "pair"):
        write(copy / "spaces" / s / "delta.md",
              "---\nvalue: unknown\n---\nOpen: nothing is known yet; a proof either way would settle it.\n")
    c = load_content(copy)
    assert validate_content(c) == []
    cells = grid(c)
    assert grid_problems(cells) == []
    assert grid_totals(cells)["by_value"]["unknown"] == 5


def test_unknown_record_must_be_open(copy):
    write(copy / "spaces" / "pair" / "alpha.md", "---\nvalue: unknown\n---\nThought to be open, but it is derivable.\n")
    assert any("recorded as unknown" in p for p in validate_content(load_content(copy)))


def test_status_rollup(toy):
    r = status_rollup(toy, toy.slices["toy"])
    assert r["rows"] == {"total": 8, "refuted": 2, "witness": 6, "independent": 0, "unresolved": 0}
    assert r["theorems"]["by_status"] == {"claimed": 0, "proved": 3, "lean": 1}
    assert r["asserted_values"]["by_status"]["claimed"] == 1
    assert "top/gamma" in r["remaining_for_lean"]["values"]
    assert r["algorithm"] == {"status": "not formalised", "module": None, "correctness": None, "completeness": None}
    assert r["remaining_for_lean"]["algorithm_correctness"] == "not formalised"


def _toy_slice_with(lean: str) -> str:
    return ("---\nname: Toy slice\nproperties: [alpha, beta, gamma]\nbase_spaces: [top, s011, s110, s001]\n"
            f"top_space: top\n{lean}---\nToy slice.\n")


def test_slice_lean_field_schema(copy):
    write(copy / "slices" / "toy.md", _toy_slice_with("lean:\n  module: A.B\n  correctness: A.c\n"))
    probs = validate_content(load_content(copy))
    assert any("'lean' must be null or {module" in p for p in probs)


def test_slice_lean_field_needs_lean_modules(copy):
    write(copy / "slices" / "toy.md", _toy_slice_with(
        "lean:\n  module: TopologyByExample.Slices.NoSuch\n  correctness: A.c\n  completeness: A.d\n"))
    c = load_content(copy)
    text = "\n".join(validate_content(c))
    assert "no Lean module TopologyByExample.Slices.Toy" in text
    assert "Lean module TopologyByExample.Slices.NoSuch not found" in text
    r = status_rollup(c, c.slices["toy"])
    assert r["algorithm"] == {"status": "lean", "module": "TopologyByExample.Slices.NoSuch",
                              "correctness": "A.c", "completeness": "A.d"}


def test_compare_pinned():
    d = {"slice": None, "source": "grid", "kind": "cell", "subject": "a/b", "ours": "true", "theirs": "x"}
    assert compare_pinned([d], [dict(d, note="why")]) == []
    assert compare_pinned([d], []) and compare_pinned([], [d])


def test_render_slices(toy):
    assert slice_lean_name("s1") == "S1" and slice_lean_name("big-slice") == "BigSlice"
    assert "-- slice toy: no Lean module TopologyByExample.Slices.Toy" in render_slices(toy, lean_dir=FIXTURE)
    text = "\n".join(_render_slice(toy, toy.slices["toy"]))
    assert "(TopologyByExample.Slices.Toy.prop 0).Holds X ↔" in text
    assert "def toyTable : List (Row 3 × Outcome 3 4) := [" in text
    assert text.count("    (![") == 8
    assert "example : TopologyByExample.Slices.Toy.data.top = 0 := rfl" in text


def test_render_lean(toy):
    text = render(toy, lean_dir=FIXTURE)  # no hand-written modules there
    assert "example (X : Type u) [TopologicalSpace X] [ToyAlpha X] :\n    ToyBeta X :=\n    inferInstance" in text
    assert "-- sum-alpha: status proved" in text
    assert "TopologicalSpace (X ⊕ Y)" in text


def test_clause_sets_compared_by_logical_equivalence():
    # Over properties 0, 1, 2: "0 => 1" with "0 and 2 => ... " in two equivalent forms.
    # A clause is the assignment it forbids. Basis A: {0:T,1:F}, {1:T,2:F}; basis B adds the
    # consequence {0:T,2:F} and is syntactically different but has the same models.
    a = [frozenset({(0, True), (1, False)}), frozenset({(1, True), (2, False)})]
    b = a + [frozenset({(0, True), (2, False)})]

    def models(cls):
        return [r for r in range(8) if not any(all(bool(r >> i & 1) == v for i, v in k) for k in cls)]

    assert models(a) == models(b)
    assert unentailed_clauses(a, models(a), b, models(b)) == ([], [])
    # A genuinely different theory is reported, on the side whose clause the other does not entail.
    c = [frozenset({(0, True), (1, False)})]
    not_ours, not_theirs = unentailed_clauses(a, models(a), c, models(c))
    assert not_ours == [frozenset({(1, True), (2, False)})] and not_theirs == []
