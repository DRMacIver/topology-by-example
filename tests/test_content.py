"""Unit tests for the canonical-layer tooling, on the synthetic fixture tests/fixtures/content.

The fixture has properties alpha, beta, gamma; one implication alpha => beta; sum transfer
theorems (iff-all) for all three; base spaces top (111), s011, s110, s001; and pair = s110 + s001.
"""

import dataclasses
import re
import shutil
from pathlib import Path

import pytest
from study_fixtures import forms

from topology_by_example.content import (
    ConditionalResult,
    Derivation,
    ProblemLean,
    all_facts,
    evaluate,
    facts,
    expand_rule,
    grid,
    grid_problems,
    grid_totals,
    iter_records,
    lean_module_problems,
    load_content,
    parse_expr,
    propagate,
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
    slice_theorems,
    theory_projection_problems,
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


def test_expression_cache_reuses_subtrees_and_is_invalidated(toy, monkeypatch):
    from topology_by_example import content as module

    space_row(toy, "s110")
    combine = module._combine
    calls = []

    def counted(subject, *args, **kwargs):
        calls.append(subject)
        return combine(subject, *args, **kwargs)

    monkeypatch.setattr(module, "_combine", counted)
    inner = parse_expr("sum(s110, s110)")
    outer = ("sum", (inner, inner))
    row = evaluate(toy, outer)
    assert row.values == {"alpha": True, "beta": True, "gamma": False}
    assert len(calls) == 2  # the repeated subtree is evaluated once
    assert evaluate(toy, outer) is row
    assert len(calls) == 2
    # An expression cache entry cannot make an unknown named-space lookup succeed.
    with pytest.raises(KeyError):
        space_row(toy, "sum(s110, s110)")

    # Clearing the existing row cache also clears expressions, including their subtrees.
    toy._rows.clear()
    fresh = evaluate(toy, outer)
    assert fresh is not row and fresh.derivations == row.derivations
    assert len(calls) == 5  # one leaf and two constructed rows

    # Filtered/replaced content must not reuse answers proved by an excluded theorem.
    filtered = dataclasses.replace(toy, theorems={k: t for k, t in toy.theorems.items() if k != "sum-alpha"})
    assert evaluate(filtered, outer).get("alpha") is None
    assert evaluate(toy, outer).get("alpha") is True


def test_scratch_copy_keeps_every_field_and_drops_only_the_memos(toy):
    from topology_by_example.content import derived_cases, induced_clauses

    for sid in toy.spaces:  # fill every memo the content keeps
        space_row(toy, sid)
        for pid in toy.properties:
            derived_cases(toy, sid, pid)
    induced_clauses(toy)
    scratch = toy.scratch_copy()
    assert type(scratch) is type(toy)
    fields = dataclasses.fields(toy)
    for f in fields:
        if f.init:
            original, copied = getattr(toy, f.name), getattr(scratch, f.name)
            assert copied == original, f.name
            if not isinstance(original, (str, bool, int, float, type(None), Path)):
                assert copied is not original, f.name
    # A new memo or stateful attribute must be added here deliberately, after deciding what
    # scratch_copy should do with it: these are left empty on the copy and recomputed.
    assert {f.name for f in fields if not f.init} == {"_induced", "_combine_cache", "_char_by_space"}
    memos = set(vars(toy)) - {f.name for f in fields}
    assert "_rows" in memos and memos <= {"_rows", "_derived_case_cache", "_axiom_cache"}
    assert scratch._induced is None
    assert scratch._combine_cache == {} and scratch._char_by_space is None
    assert set(vars(scratch)) - {f.name for f in fields} == set()


def test_status_is_weakest_dependency(toy):
    # top's gamma is claimed; anything derived from it is at most claimed
    assert space_row(toy, "top").derivations["gamma"].status == "claimed"
    row = evaluate(toy, parse_expr("sum(top, s011)"))
    assert row.derivations["gamma"].status == "claimed"
    assert row.derivations["beta"].status == "proved"


def _fact(value: bool, status: str = "lean") -> Derivation:
    return Derivation(value, status, recorded=True)


def _imp(tid: str, status: str, *lits: tuple[str, bool]) -> tuple:
    """A ground clause about the subject x: the disjunction of the literals."""
    return (tid, status, tuple(("x", p, v) for p, v in lits))


def test_preferred_derivation_is_shallowest():
    facts = {("x", "a"): _fact(True)}
    clauses = [
        _imp("a-b", "lean", ("a", False), ("b", True)),
        _imp("a-c", "lean", ("a", False), ("c", True)),
        # "aa-..." sorts first, but its route a -> b -> d is deeper than a -> d
        _imp("aa-b-d", "lean", ("b", False), ("d", True)),
        _imp("z-a-d", "lean", ("a", False), ("d", True)),
        _imp("c-e", "lean", ("c", False), ("e", True)),
    ]
    known, problems = propagate(facts, clauses)
    assert problems == []
    assert known[("x", "d")].theorem == "z-a-d" and known[("x", "d")].premises == (("x", "a", True),)
    # the result is independent of the order of the clauses
    assert propagate(facts, list(reversed(clauses)))[0] == known


def test_preferred_derivation_avoids_secondary_premises():
    facts = {("x", "m"): _fact(False), ("x", "s"): _fact(False)}
    clauses = [
        # both refute p by contraposition at depth 1: "a-..." through the secondary s, "z-..." through m
        _imp("a-p-s", "lean", ("p", False), ("s", True)),
        _imp("z-p-m", "lean", ("p", False), ("m", True)),
    ]
    known, _ = propagate(facts, clauses, secondary={"s"})
    assert known[("x", "p")].theorem == "z-p-m"
    # with no secondary properties the theorem id decides
    assert propagate(facts, clauses)[0][("x", "p")].theorem == "a-p-s"
    # then fewer premises
    facts2 = {("x", "m"): _fact(True), ("x", "n"): _fact(True)}
    clauses2 = [_imp("a-mn-p", "lean", ("m", False), ("n", False), ("p", True)),
                _imp("z-m-p", "lean", ("m", False), ("p", True))]
    assert propagate(facts2, clauses2)[0][("x", "p")].theorem == "z-m-p"


def test_preferred_derivation_names_the_most_basic_premises():
    facts = {("x", "basic"): _fact(False), ("x", "strong"): _fact(False)}
    clauses = [
        # both refute p at depth 1 with one premise; "a-..." through strong, "z-..." through basic
        _imp("a-p-strong", "lean", ("p", False), ("strong", True)),
        _imp("z-p-basic", "lean", ("p", False), ("basic", True)),
    ]
    # with no order the theorem id decides
    assert propagate(facts, clauses)[0][("x", "p")].theorem == "a-p-strong"
    # the premise earliest in the canonical order wins
    assert propagate(facts, clauses, order=["basic", "strong"])[0][("x", "p")].theorem == "z-p-basic"
    # a property the order does not list comes after every listed one
    assert propagate(facts, clauses, order=["basic"])[0][("x", "p")].theorem == "z-p-basic"
    assert propagate(facts, clauses, order=["strong"])[0][("x", "p")].theorem == "a-p-strong"


def test_preferred_derivation_has_best_status():
    facts = {("x", "a"): _fact(True), ("x", "b"): _fact(True, "claimed")}
    clauses = [
        # shallow but claimed: b is claimed
        _imp("b-d", "lean", ("b", False), ("d", True)),
        # deeper, but Lean-verified throughout: a -> c -> d
        _imp("a-c", "lean", ("a", False), ("c", True)),
        _imp("c-d", "lean", ("c", False), ("d", True)),
        # a proved theorem from a Lean-verified fact: proved
        _imp("a-e", "proved", ("a", False), ("e", True)),
        _imp("e-f", "lean", ("e", False), ("f", True)),
        _imp("b-f", "lean", ("b", False), ("f", True)),
    ]
    known, _ = propagate(facts, clauses)
    assert known[("x", "d")].theorem == "c-d" and known[("x", "d")].status == "lean"
    # where no route is Lean-verified, the best status wins (proved beats claimed, though deeper)
    assert known[("x", "f")].theorem == "e-f" and known[("x", "f")].status == "proved"
    # facts are kept as given, even where a theorem would give a better status
    assert propagate({**facts, ("x", "d"): _fact(True, "claimed")}, clauses)[0][("x", "d")].asserted


def test_preferred_derivation_keeps_values_and_contradictions():
    facts = {("x", "a"): _fact(True), ("x", "b"): _fact(True)}
    clauses = [_imp("a-c", "lean", ("a", False), ("c", True)),
               _imp("b-not-c", "lean", ("b", False), ("c", False))]
    known, problems = propagate(facts, clauses)
    assert known[("x", "c")].value is True and known[("x", "c")].theorem == "a-c"
    assert problems == ["b-not-c is violated by x:b, x:c"]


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


TOY_AXIOM = """---
name: Toy axiom
consistency: cited
lean: "True"
references:
  - {source: toy-book, locator: "p. 1", note: "consistency of the toy axiom"}
  - {source: toy-book, locator: "p. 2", note: "consistency of the negation of the toy axiom"}
---
Toy.
"""


def _axiom(name: str, negation: bool = False) -> str:
    neg = '  - {source: toy-book, locator: "p. 2", note: "consistency of the negation"}\n' if negation else ""
    return (f'---\nname: {name}\nconsistency: cited\nlean: "True"\nreferences:\n'
            f'  - {{source: toy-book, locator: "p. 1", note: "consistency"}}\n{neg}---\nToy.\n')


def test_axiom_needs_lean_statement_and_consistency_references(copy):
    write(copy / "axioms" / "bare.md", "---\nname: Bare\nconsistency: cited\n---\nToy.\n")
    probs = validate_content(load_content(copy))
    assert any("states itself in Lean" in p for p in probs)
    assert any("cite the consistency of the axiom" in p for p in probs)


def test_negated_axiom_needs_negation_reference(copy):
    write(copy / "axioms" / "toy-axiom.md", _axiom("Toy"))
    write(copy / "theorems" / "gamma-implies-beta.md",
          "---\nname: g\nkind: implication\nhypotheses: [gamma]\nconclusion: beta\naxioms: [~toy-axiom]\nstatus: proved\n---\nx\n")
    probs = validate_content(load_content(copy))
    assert any("~toy-axiom is used" in p for p in probs)


def test_property_order(copy):
    c = load_content(copy)
    assert c.property_order == []
    main = list(c.main_properties)
    write(copy / "property-order.yaml", "".join(f"- {p}\n" for p in reversed(main)))
    c = load_content(copy)
    assert validate_content(c) == [] and c.property_order == list(reversed(main))
    for bad, msg in [(main[:-1], "missing"), (main + ["nope"], "not main properties"),
                     (main + main[:1], "twice")]:
        write(copy / "property-order.yaml", "".join(f"- {p}\n" for p in bad))
        assert any(msg in p for p in validate_content(load_content(copy))), bad


def test_joint_consistency(copy):
    from topology_by_example.content import consistency_covered

    write(copy / "axioms" / "ax-a.md", _axiom("A"))
    write(copy / "axioms" / "ax-b.md", _axiom("B"))
    write(copy / "axioms" / "ax-c.md", _axiom("C"))
    write(copy / "theorems" / "gamma-implies-beta.md",
          "---\nname: g\nkind: implication\nhypotheses: [gamma]\nconclusion: beta\naxioms: [ax-a, ax-b]\nstatus: proved\n---\nx\n")
    c = load_content(copy)
    assert any("not known to be jointly consistent" in p for p in validate_content(c))
    # a recorded jointly consistent superset covers it
    write(copy / "consistency.yaml",
          "- {axioms: [ax-a, ax-b, ax-c], references: [{source: toy-book, locator: 'p. 3'}]}\n")
    c = load_content(copy)
    assert validate_content(c) == []
    assert consistency_covered(c, ["ax-a", "ax-c"]) and not consistency_covered(c, ["ax-a", "~ax-b"])
    # or a single literal implying both, through Lean-verified axiom implications
    (copy / "consistency.yaml").unlink()
    for i, concl in enumerate(["ax-a", "ax-b"]):
        write(copy / "theorems" / f"c-implies-{i}.md",
              f"---\nname: C implies it\nkind: general\naxiom_implication: {{hypothesis: ax-c, conclusion: {concl}}}\n"
              "status: lean\nlean: Foo.bar\n---\n## Statement\n\nC implies it.\n")
    c = load_content(copy)
    assert validate_content(c) == []
    # an unformalised implication does not count
    p = copy / "theorems" / "c-implies-1.md"
    p.write_text(p.read_text().replace("status: lean\nlean: Foo.bar\n", "status: proved\n"))
    assert any("jointly consistent" in x for x in validate_content(load_content(copy)))


def test_side_conditions(copy):
    write(copy / "conditions.yaml", "- {id: nonempty, lean: Nonempty X, forms: {adjective: nonempty, predicate: is nonempty, "
                                    "negation: is empty, plural: are nonempty, plural_negation: are empty}}\n")
    write(copy / "theorems" / "gamma-implies-beta.md",
          "---\nname: g\nkind: implication\nhypotheses: [gamma]\nconclusion: beta\nconditions: [nonempty]\n"
          "status: lean\nlean: Foo.thm\n---\nx\n")
    c = load_content(copy)
    assert validate_content(c) == []
    # not part of the slice's basis, and not applied to a space without the condition
    assert "gamma-implies-beta" not in {t.id for t in slice_theorems(c, c.slices["toy"])}
    assert space_row(c, "s001").contradictions == []  # s001 has gamma and not beta
    # applied once the condition is established for the space: now it contradicts s001's values
    p = copy / "spaces" / "s001" / "index.md"
    p.write_text(p.read_text().replace("construction: base\n",
                                       "construction: base\nconditions:\n  - {condition: nonempty, status: proved}\n"))
    c = load_content(copy)
    assert any("gamma-implies-beta is violated" in x for x in space_row(c, "s001").contradictions)
    assert "[Nonempty X] :" in render(c)  # the condition is a hypothesis of the theorem's statement


def test_side_condition_implied_by(copy):
    """A side condition may list the property literals that imply it; each is checked in Lean."""
    forms = ("forms: {adjective: nonempty, predicate: is nonempty, negation: is empty, plural: are nonempty, "
             "plural_negation: are empty}")
    write(copy / "conditions.yaml", f"- id: nonempty\n  lean: Nonempty X\n  {forms}\n  implied_by: [~alpha]\n"
                                    "  implied_by_proof: \"fun h ↦ Foo.proof h\"\n")
    c = load_content(copy)
    assert validate_content(c) == []
    assert c.conditions["nonempty"].implied_by == (("alpha", False),)
    out = render(c)
    assert "-- nonempty is implied by ~alpha" in out
    assert f"    (¬({c.properties['alpha'].lean})) → (Nonempty X) :=\n    fun h ↦ Foo.proof h" in out.replace(
        "(X : Type u) [TopologicalSpace X] :\n", "")
    # a proof is required, unknown properties and malformed literals are refused
    write(copy / "conditions.yaml", f"- id: nonempty\n  lean: Nonempty X\n  {forms}\n  implied_by: [~alpha]\n")
    assert any("implied_by_proof" in x for x in load_content(copy).problems)
    write(copy / "conditions.yaml", f"- id: nonempty\n  lean: Nonempty X\n  {forms}\n  implied_by: [~nope]\n"
                                    "  implied_by_proof: x\n")
    assert any("unknown property 'nope'" in x for x in validate_content(load_content(copy)))
    write(copy / "conditions.yaml", f"- id: nonempty\n  lean: Nonempty X\n  {forms}\n  implied_by: [Not Alpha]\n"
                                    "  implied_by_proof: x\n")
    assert any("distinct property literals" in x for x in load_content(copy).problems)


def test_general_theorem(copy):
    write(copy / "theorems" / "big-theorem.md",
          "---\nname: A general fact\nkind: general\nstatus: lean\nlean: Foo.bar\nconcerns: {properties: [alpha]}\n"
          "---\n## Statement\n\nSomething.\n\n## Proof\n\nEasy. $\\blacksquare$\n")
    c = load_content(copy)
    assert validate_content(c) == []
    t = c.theorems["big-theorem"]
    assert t.properties() == {"alpha"} and not c.implications() == []
    assert "assert_standard_axioms Foo.bar" in render(c)
    write(copy / "theorems" / "bad.md", "---\nname: Bad\nkind: general\nhypotheses: [alpha]\nstatus: proved\n---\nx\n")
    assert any("not a field of a general theorem" in p for p in load_content(copy).problems)


def test_problem_records(copy):
    write(copy / "problems" / "toy-problem.md",
          "---\nname: Toy problem\norigin: literature\nstatus: open\nstudies: [toy]\nproperties: [alpha]\n"
          "combinations: [[alpha, ~beta]]\nreferences:\n  - {source: toy-book, locator: 'p. 9'}\n---\n"
          "## Statement\n\nIs there such a space?\n")
    c = load_content(copy)
    assert validate_content(c) == []
    assert c.open_problems["toy-problem"].combinations == ((("alpha", True), ("beta", False)),)
    write(copy / "problems" / "bad-problem.md",
          "---\nname: Bad\norigin: literature\nstatus: solved-here\n---\nNo statement.\n")
    probs = validate_content(load_content(copy))
    assert any("settled_by" in p for p in probs) and any("cites it in 'references'" in p for p in probs)
    assert any("'## Statement'" in p for p in probs)


def test_in_progress_slice_field(copy):
    p = copy / "slices" / "toy.md"
    p.write_text(p.read_text().replace("top_space: top\n", "top_space: top\nin_progress: true\nlean_name: Toy2\n"))
    c = load_content(copy)
    assert c.slices["toy"].in_progress and c.published_slices() == {}
    assert slice_lean_name(c.slices["toy"]) == "Toy2"


def test_independent_pair(copy):
    write(copy / "axioms" / "toy-axiom.md", TOY_AXIOM)
    write(copy / "spaces" / "s001" / "index.md",
          "---\nname: s001\nconstruction: base\nrequires: [toy-axiom]\nlean: null\nforms: {subject: s001}\n---\n"
          "Needs the axiom.\n")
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
    write(copy / "properties" / "Bad_Id.md", "---\nname: b\n" + forms("b") + "---\nx\n")
    probs = validate_content(load_content(copy))
    text = "\n".join(probs)
    assert "unknown property 'nope'" in text
    assert "'lean' must be given exactly when status is lean" in text
    assert "missing-axiom" in text
    assert "not a kebab-case slug" in text


def test_claimed_needs_sources(copy):
    write(copy / "spaces" / "top" / "gamma.md", "---\nvalue: true\nstatus: claimed\n---\nx\n")
    assert any("must cite its sources" in p for p in validate_content(load_content(copy)))


def test_grid_allows_partial_profiles_without_placeholder_records(copy):
    c = load_content(copy)
    cells = grid(c)
    assert grid_problems(cells) == []
    assert grid_totals(cells)["by_value"]["unknown"] == 0
    write(copy / "properties" / "delta.md", "---\nname: Delta\n" + forms("delta") + "---\nA new property.\n")
    c = load_content(copy)
    cells = grid(c)
    assert validate_content(c) == [] and grid_problems(cells) == []
    missing = [x for x in cells if x.property == "delta"]
    assert len(missing) == 5
    assert all(x.value == "unknown" and not x.recorded_unknown and not x.explained
               and x.status is None and x.derivation is None and not x.flags for x in missing)
    assert check_slice(c, c.slices["toy"]).ok
    for s in ("top", "s011", "s110", "s001", "pair"):
        write(copy / "spaces" / s / "delta.md",
              "---\nvalue: unknown\n---\nOpen: nothing is known yet; a proof either way would settle it.\n")
    c = load_content(copy)
    assert validate_content(c) == []
    cells = grid(c)
    assert grid_problems(cells) == []
    assert grid_totals(cells)["by_value"]["unknown"] == 5


def test_unknown_value_is_optional_metadata_not_a_researched_problem(copy):
    sf.open_cell(copy, explained=False)
    path = copy / "spaces" / "s110" / "delta.md"
    write(path, "---\nvalue: unknown\n---\n")
    c = load_content(copy)
    assert validate_content(c) == []
    assert "delta" not in space_row(c, "s110").derivations
    write(path, "---\nvalue: unknown\nlean_proof: by trivial\n---\n")
    assert any("unknown value has no status, lean or lean_proof" in p
               for p in validate_content(load_content(copy)))


def test_source_claim_does_not_make_a_partial_profile_a_disagreement(copy):
    from topology_by_example.content import References
    from topology_by_example.pibase import load_pibase
    from topology_by_example.slices import source_differences

    prop = copy / "properties" / "delta.md"
    write(prop, "---\nname: Delta\ncross_ids: {pi-base: P000001}\n" + forms("delta") + "---\nDelta.\n")
    index = copy / "spaces" / "top" / "index.md"
    index.write_text(index.read_text().replace("---\n", "---\ncross_ids: {pi-base: S000001}\n", 1))
    refs = References(pibase=load_pibase(FIXTURE.parent / "pibase"))
    c = load_content(copy)
    cells = grid(c, refs)
    cell = next(x for x in cells if (x.space, x.property) == ("top", "delta"))
    assert cell.value == "unknown" and cell.sources["pi-base#S000001"]["value"] == "true"
    assert cell.flags == [] and source_differences(c, [cell]) == []


def test_unknown_record_must_be_open(copy):
    write(copy / "spaces" / "pair" / "alpha.md", "---\nvalue: unknown\n---\nThought to be open, but it is derivable.\n")
    assert any("recorded as unknown" in p for p in validate_content(load_content(copy)))


def test_status_rollup(toy):
    r = status_rollup(toy, toy.slices["toy"])
    assert r["rows"] == {"total": 8, "refuted": 2, "witness": 6, "independent": 0, "open": 0, "unresolved": 0}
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


def test_space_lean_module_must_exist_outside_wip(copy, tmp_path):
    idx = copy / "spaces" / "s110" / "index.md"
    text = idx.read_text()
    idx.write_text(text.replace("lean: null", "lean: {type: Toy, module: TopologyByExample.Wip.NoSuch}"))
    probs = "\n".join(validate_content(load_content(copy)))
    assert "Lean module TopologyByExample.Wip.NoSuch is in the holding directory Wip/" in probs
    idx.write_text(text.replace("lean: null", "lean: {type: Toy, module: TopologyByExample.Spaces.NoSuch}"))
    probs = "\n".join(validate_content(load_content(copy)))
    assert "Lean module TopologyByExample.Spaces.NoSuch not found" in probs
    # an existing module of our library passes; other libraries' modules are not checked here
    (tmp_path / "TopologyByExample" / "Spaces").mkdir(parents=True)
    (tmp_path / "TopologyByExample" / "Spaces" / "Here.lean").write_text("")
    assert lean_module_problems("x", "TopologyByExample.Spaces.Here", tmp_path) == []
    assert lean_module_problems("x", "Mathlib.Topology.NoSuch", tmp_path) == []
    assert lean_module_problems("x", "Toy", tmp_path) == []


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
    # both checks of the full table are emitted, and go through the kernel (the elaborator's `decide`
    # exceeds the recursion limit on a 512-row table)
    assert "example : toyTable.map (·.1.toList) = (Row.all 3).map Row.toList :=" in text
    assert text.count("decide +kernel") == 2
    assert ("example : toyTable.all (fun e ↦ TopologyByExample.Slices.Toy.data.solve e.1 == e.2) = true := by\n"
            "  decide +kernel") in text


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


# ----- references


TOY_BIB = {
    "toy": {"id": "toy", "authors": ["A. Nonymous", "B. Second, Jr."], "title": "A Toy Book",
            "edition": "Second edition", "year": 1999},
    "pi-base": {"id": "pi-base", "authors": ["The pi-Base Community"], "title": "pi-Base",
                "live_site": "https://topology.pi-base.org"},
}


def _refs(bib=("toy", "pi-base", "steen-seebach-2e")):
    from topology_by_example.content import References

    return References(bibliography=set(bib))


def test_references_parsed_on_every_kind(copy):
    ref = "references:\n  - {source: toy, locator: \"p. 3\", note: definition}\n"
    write(copy / "properties" / "alpha.md", f"---\nname: Alpha\n{forms('alpha')}lean: ToyAlpha X\n{ref}---\nx\n")
    write(copy / "spaces" / "top" / "index.md", f"---\nname: top\nconstruction: base\nlean: null\n{ref}---\nx\n")
    write(copy / "spaces" / "top" / "alpha.md",
          f"---\nvalue: true\nstatus: proved\nsources: [{{source: toy, locator: here}}]\n{ref}---\nx\n")
    write(copy / "operators" / "sum.md", f"---\nname: Sum\narity: 2\nlean: null\n{ref}---\nx\n")
    write(copy / "slices" / "toy.md",
          "---\nname: Toy\nproperties: [alpha, beta, gamma]\nbase_spaces: [top, s011, s110, s001]\n"
          f"top_space: top\n{ref}---\nx\n")
    c = load_content(copy)
    assert c.problems == []
    for record in (c.properties["alpha"], c.spaces["top"], c.spaces["top"].values["alpha"], c.operators["sum"],
                   c.slices["toy"]):
        assert [(r.source, r.locator, r.note) for r in record.references] == [("toy", "p. 3", "definition")]
    assert validate_content(c, _refs()) == []


def test_reference_validation(copy):
    write(copy / "spaces" / "top" / "index.md",
          "---\nname: top\nconstruction: base\nlean: null\nreferences:\n"
          "  - {source: nowhere, locator: p. 1}\n"
          "  - {source: toy, locator: \"\"}\n"
          "  - {source: toy, locator: p. 2, note: \"\"}\n"
          "---\nx\n")
    probs = "\n".join(validate_content(load_content(copy), _refs()))
    assert "'nowhere' is not in data/sources/index.yaml" in probs
    assert "needs a non-empty locator" in probs
    assert "note must be a non-empty string" in probs
    # an unknown source in a value's sources is an error too
    write(copy / "spaces" / "top" / "alpha.md",
          "---\nvalue: true\nstatus: claimed\nsources: [{source: nowhere, locator: p. 1}]\n---\nx\n")
    assert any("source 'nowhere' is not in data/sources/index.yaml" in p and "alpha.md" in p
               for p in validate_content(load_content(copy), _refs()))


def test_reference_shape_errors(copy):
    write(copy / "properties" / "alpha.md", "---\nname: Alpha\n" + forms("alpha") + "references: [{source: toy, page: 3}]\n---\nx\n")
    write(copy / "properties" / "beta.md", "---\nname: Beta\n" + forms("beta") + "references: {source: toy}\n---\nx\n")
    c = load_content(copy)
    assert any("alpha.md" in p and "must be {source" in p for p in c.problems)
    assert any("beta.md" in p and "'references' must be a list" in p for p in c.problems)


def test_record_references_explicit_implied_and_deduplicated(copy):
    from topology_by_example.content_references import ReferenceContext, record_references

    write(copy / "spaces" / "top" / "index.md",
          "---\nname: top\nconstruction: base\nlean: null\n"
          "cross_ids: {steen-seebach: [7], pi-base: S000001}\n"
          "references:\n  - {source: steen-seebach-2e, locator: Example 7, note: the same space}\n"
          "  - {source: toy, locator: p. 3}\n---\nx\n")
    write(copy / "properties" / "alpha.md",
          "---\nname: Alpha\n" + forms("alpha") + "cross_ids: {steen-seebach: alpha-book, pi-base: P000002}\n---\nx\n")
    write(copy / "spaces" / "top" / "alpha.md",
          "---\nvalue: true\nstatus: proved\nsources: [{source: toy, locator: P. 3.}]\n"
          "references: [{source: toy, locator: p. 3}]\n---\nx\n")
    c = load_content(copy)
    bib = dict(TOY_BIB, **{"steen-seebach-2e": {"id": "steen-seebach-2e", "authors": ["Lynn Arthur Steen",
                                                 "J. Arthur Seebach, Jr."], "title": "Counterexamples in Topology",
                                                 "edition": "Second edition", "year": 1978}})
    ctx = ReferenceContext(bib, {"alpha-book": 12})

    sp = record_references(c.spaces["top"], ctx)
    assert [(r.source, r.locator, r.note, r.origin) for r in sp] == [
        ("steen-seebach-2e", "Example 7", "the same space", "references"),
        ("toy", "p. 3", None, "references"),
        ("pi-base", "S000001", None, "cross-id"),
    ]
    assert sp[0].citation() == "Steen and Seebach, *Counterexamples in Topology*, 2nd ed. (1978), Example 7"
    assert sp[1].short_authors == "Nonymous and Second"
    assert sp[2].url == "https://topology.pi-base.org/spaces/S000001"
    assert sp[2].citation() == "π-Base, S000001"
    assert sp[2].to_json()["url"] == sp[2].url

    prop = record_references(c.properties["alpha"], ctx)
    assert [(r.source, r.locator, r.note) for r in prop] == [
        ("steen-seebach-2e", "p. 12", "definition"), ("pi-base", "P000002", None)]
    assert prop[1].url.endswith("/properties/P000002")

    # an explicit reference and a source with the same locator (up to case and a full stop) merge
    val = record_references(c.spaces["top"].values["alpha"], ctx)
    assert [(r.source, r.locator, r.origin) for r in val] == [("toy", "p. 3", "references")]

    thm = c.theorems["alpha-implies-beta"]
    thm.cross_ids = {"pi-base": ["T000003"]}
    assert [r.url for r in record_references(thm, ctx)] == ["https://topology.pi-base.org/theorems/T000003"]


# ----- prose lint


def test_lint_flags_each_category():
    from topology_by_example.content_lint import lint_body

    body = (
        "In Lean it is `Foo.bar`, and Mathlib has TopologyByExample.Baz; instance search finds it.\n"
        "It is the S1 base space for the row 101101; the algorithm uses asserted values (both derived).\n"
        "The book's Example 48 is this space (Steen and Seebach, p. 73); see π-Base S000041.\n"
    )
    rules = {(f.line, f.rule) for f in lint_body(body, "x.md")}
    assert {(1, "lean-code"), (1, "lean-word"), (1, "lean-name"), (1, "lean-instance")} <= rules
    assert {(2, "internal-slice-id"), (2, "internal-base"), (2, "internal-row"), (2, "internal-algorithm"),
            (2, "internal-asserted"), (2, "internal-derived")} <= rules
    assert {(3, "source-book"), (3, "source-example"), (3, "source-author"), (3, "source-page"),
            (3, "source-pibase")} <= rules


def test_lint_is_quiet_on_ordinary_mathematics():
    from topology_by_example.content_lint import lint_body

    body = (
        "A space with a countable base; for instance, the real line. Each row of the matrix\n"
        "is an instance of the lemma. The derived set $S1$ of $A$ is closed, and $$p. 3 + 1010$$.\n"
        "See [the theorem](../theorems/slices-1.md). For example, 3 points suffice; 1/2 and 0.1.\n"
    )
    assert lint_body(body, "x.md") == []


def test_lint_exemptions(copy):
    from topology_by_example.content_lint import lint_content

    toy = copy / "slices" / "toy.md"
    toy.write_text(toy.read_text(encoding="utf-8").replace("Toy slice.", "Toy."), encoding="utf-8")
    write(copy / "properties" / "alpha.md", "---\nname: Alpha\n" + forms("alpha") + "---\nSome authors (Engelking) differ.\n")
    c = load_content(copy)
    assert any("[source-author] 'Engelking'" in p for p in lint_content(c))
    ok = [{"file": "properties/alpha.md", "rule": "source-author", "match": "Engelking", "reason": "a test"}]
    assert lint_content(c, ok) == []
    stale = ok + [{"file": "properties/beta.md", "rule": "lean-word", "reason": "nothing to silence"}]
    assert any("silences nothing" in p for p in lint_content(c, stale))
    write(copy / "lint-exemptions.yaml",
          "- {file: properties/alpha.md, rule: source-author, match: Engelking}\n"
          "- {file: properties/alpha.md, rule: no-such-rule, reason: x}\n")
    probs = lint_content(load_content(copy))
    assert any("needs a reason" in p for p in probs)
    assert any("known rule" in p for p in probs)
    write(copy / "lint-exemptions.yaml",
          "- {file: properties/alpha.md, rule: source-author, match: Engelking, reason: a test}\n")
    assert lint_content(load_content(copy)) == []


def test_lint_flags_mathematics_outside_tex():
    from topology_by_example.content_lint import lint_body

    body = (
        "Closed sets are G_δ sets, and the power X^ℕ is compact.\n"
        "It holds when 𝔱 = ℵ₁, since ω₁ ≤ 𝔱; in ω₁^ω too.\n"
        "Here $G_\\delta$, $\\omega_1 \\le\n\\mathfrak{t}$ and `a_b` are fine; so are T₁, σ-compact and βℕ.\n"
    )
    found = [(f.line, f.rule, f.text) for f in lint_body(body, "x.md")]
    assert (1, "math-pseudo-tex", "G_δ") in found and (1, "math-pseudo-tex", "X^ℕ") in found
    assert {(2, "math-unicode-formula"), (2, "math-pseudo-tex")} <= {(line, rule) for line, rule, _ in found}
    assert [x for x in found if x[0] == 3 and x[1].startswith("math-")] == []


def test_lint_checks_names_and_other_displayed_strings(copy):
    from topology_by_example.content_lint import lint_content

    toy = copy / "slices" / "toy.md"
    toy.write_text(toy.read_text(encoding="utf-8").replace("Toy slice.", "Toy."), encoding="utf-8")
    write(copy / "properties" / "alpha.md",
          "---\nname: Alpha G_δ\naliases: [X^ℕ, '$X^{\\mathbb{N}}$']\n" + forms("alpha") +
          "references:\n  - {source: toy, locator: p. 1, note: 'ω₁ ≤ 𝔱'}\n---\nAlpha.\n")
    probs = lint_content(load_content(copy))
    assert any("[math-pseudo-tex] 'G_δ'" in p for p in probs)
    assert any("[math-pseudo-tex] 'X^ℕ'" in p for p in probs)
    assert any("[math-unicode-formula]" in p for p in probs)
    assert all("properties/alpha.md" in p for p in probs)
    ok = [{"file": "properties/alpha.md", "rule": r, "reason": "a test"}
          for r in ("math-pseudo-tex", "math-unicode-formula")]
    assert lint_content(load_content(copy), ok) == []


def test_fixture_lint_only_flags_the_slice_word(toy):
    from topology_by_example.content_lint import lint_content

    assert [p for p in lint_content(toy) if "internal-slice]" not in p] == []


# ---------------------------------------------------------------------------
# Secondary properties


def _secondary(copy: Path, pid: str = "delta", lean: str = "ToyDelta X") -> None:
    write(copy / "properties" / f"{pid}.md", f"---\nname: {pid.title()}\n{forms(pid)}role: secondary\nlean: \"{lean}\"\n---\nA secondary property.\n")


def _implication(copy: Path, tid: str, hyps: str, concl: str, status: str = "proved", lean: str = "") -> None:
    write(copy / "theorems" / f"{tid}.md",
          f"---\nname: {tid}\nkind: implication\nhypotheses: [{hyps}]\nconclusion: {concl}\nstatus: {status}\n{lean}---\nx\n")


def test_secondary_property_schema(copy):
    write(copy / "properties" / "delta.md", "---\nname: Delta\n" + forms("delta") + "role: tertiary\n---\nx\n")
    assert any("'role' must be one of main, secondary" in p for p in validate_content(load_content(copy)))
    _secondary(copy)
    c = load_content(copy)
    assert validate_content(c) == []
    assert list(c.main_properties) == ["alpha", "beta", "gamma"] and list(c.secondary_properties) == ["delta"]
    # not a column of the grid, so the grid rule does not ask for it to be settled anywhere
    cells = grid(c)
    assert {x.property for x in cells} == {"alpha", "beta", "gamma"} and grid_problems(cells) == []
    # a slice may list only main properties
    write(copy / "slices" / "toy.md", "---\nname: Toy slice\nproperties: [alpha, beta, gamma, delta]\n"
          "base_spaces: [top, s011, s110, s001]\ntop_space: top\n---\nToy slice.\n")
    assert any("'delta' is a secondary property" in p for p in validate_content(load_content(copy)))


def test_facts_asserted_and_derived(copy):
    _secondary(copy)
    _secondary(copy, "epsilon", "ToyEpsilon X")
    _implication(copy, "delta-implies-epsilon", "delta", "epsilon")
    write(copy / "spaces" / "s001" / "delta.md", "---\nvalue: true\nstatus: proved\n---\nToy fact.\n")
    write(copy / "spaces" / "s011" / "epsilon.md", "---\nvalue: false\nstatus: proved\n---\nToy fact.\n")
    c = load_content(copy)
    assert validate_content(c) == []
    fs = facts(c, "s001")
    assert [(x.property, x.value) for x in fs] == [("delta", "true"), ("epsilon", "true")]
    assert fs[0].derivation.asserted and fs[1].derivation.theorem == "delta-implies-epsilon"
    fs = facts(c, "s011")
    assert [(x.property, x.value) for x in fs] == [("delta", "false"), ("epsilon", "false")]
    assert facts(c, "top") == []  # nothing is known about delta or epsilon there, and nothing needs to be
    assert {(x.space, x.property) for x in all_facts(c)} == {
        ("s001", "delta"), ("s001", "epsilon"), ("s011", "delta"), ("s011", "epsilon")}
    # positive facts first, then negative ones, each in content order; explicit open questions last
    _secondary(copy, "zeta", "ToyZeta X")
    write(copy / "spaces" / "s110" / "delta.md", "---\nvalue: false\nstatus: proved\n---\nToy fact.\n")
    write(copy / "spaces" / "s110" / "zeta.md", "---\nvalue: true\nstatus: proved\n---\nToy fact.\n")
    write(copy / "spaces" / "s110" / "epsilon.md", "---\nvalue: unknown\n---\nRecorded as an open question here.\n")
    c = load_content(copy)
    assert validate_content(c) == []
    assert [(x.property, x.value) for x in facts(c, "s110")] == [("zeta", "true"), ("delta", "false"), ("epsilon", "unknown")]


def test_main_value_derived_through_fact(copy):
    _secondary(copy)
    (copy / "spaces" / "s001" / "gamma.md").unlink()
    write(copy / "spaces" / "s001" / "delta.md", "---\nvalue: true\nstatus: proved\n---\nToy fact.\n")
    _implication(copy, "delta-implies-gamma", "delta", "gamma")
    c = load_content(copy)
    assert validate_content(c) == []
    d = space_row(c, "s001").derivations["gamma"]
    assert d.theorem == "delta-implies-gamma" and d.premises == (("s001", "delta", True),)
    assert check_slice(c, c.slices["toy"]).problems == []
    r = status_rollup(c, c.slices["toy"])
    assert r["supporting_theorems"]["total"] == 1 and r["facts"]["total"] == 1


def test_theory_projection_guard_passes(copy):
    # alpha => delta => beta only re-proves the slice's own alpha => beta
    _secondary(copy)
    _implication(copy, "alpha-implies-delta", "alpha", "delta")
    _implication(copy, "delta-implies-beta", "delta", "beta")
    c = load_content(copy)
    assert theory_projection_problems(c, c.slices["toy"]) == []
    assert check_slice(c, c.slices["toy"]).problems == []


def test_theory_projection_guard_fails(copy):
    # gamma => delta => beta implies gamma => beta, which the slice's implications do not
    _secondary(copy)
    _implication(copy, "gamma-implies-delta", "gamma", "delta")
    _implication(copy, "delta-implies-beta", "delta", "beta")
    c = load_content(copy)
    probs = theory_projection_problems(c, c.slices["toy"])
    assert len(probs) == 1
    assert "forbid ~beta, gamma" in probs[0]
    assert "delta-implies-beta" in probs[0] and "gamma-implies-delta" in probs[0]
    assert probs[0].endswith("affected rows: 001")
    assert any(p in check_slice(c, c.slices["toy"]).problems for p in probs)


def test_render_lean_named_implication_with_non_class_hypothesis(copy):
    _secondary(copy, "delta", "∀ s : Set X, s.Countable")
    _implication(copy, "alpha-delta-implies-beta", "alpha, delta", "beta", "lean", "lean: Toy.foo\n")
    text = render(load_content(copy), lean_dir=FIXTURE)
    assert ("example (X : Type u) [TopologicalSpace X] [ToyAlpha X] (h2 : ∀ s : Set X, s.Countable) :\n"
            "    ToyBeta X :=\n    Toy.foo h2") in text
    assert "open Set Filter Topology Cardinal" in text


def test_lint_flags_disclaimers_in_definitions_only():
    from topology_by_example.content_lint import lint_body

    body = ("## Definition\n\nA space is **nice** if every open cover has a countable subcover. No separation\n"
            "axiom is included. Hausdorffness is not assumed, and a nice space need not be T₁.\n\n"
            "## Conventions\n\n- Some authors additionally require nice spaces to be regular; such a space need\n"
            "  not be normal.\n")
    found = [(f.line, f.text) for f in lint_body(body, "properties/nice.md") if f.rule == "style-disclaimer"]
    assert [t for _, t in found] == ["No separation\naxiom is included", "is not assumed", "need not be"]
    # outside a property's definition section the same words are ordinary mathematics
    assert not [f for f in lint_body(body, "spaces/x/index.md") if f.rule == "style-disclaimer"]
    assert not [f for f in lint_body("A product of normal spaces need not be normal.\n", "theorems/t.md")]


# ---------------------------------------------------------------------------
# Results about a single space


def test_space_results(toy, copy):
    sp = toy.spaces["s110"]
    assert list(sp.results) == ["toy-first", "toy-lemma"]  # by order, then id
    r = sp.results["toy-lemma"]
    assert r.key == "s110/toy-lemma" and r.status == "proved" and r.order is None and r.axioms == ()
    assert r in list(iter_records(toy))
    assert "-- Result" not in render(toy, lean_dir=FIXTURE)  # only lean-status results are checked
    idx = copy / "spaces" / "s110" / "index.md"
    idx.write_text(idx.read_text().replace("lean: null", "lean: {type: Toy, module: Toy}"))
    f = copy / "spaces" / "s110" / "results" / "toy-lemma.md"
    f.write_text(f.read_text().replace("status: proved", "status: lean\nlean: Toy.lemma"))
    c = load_content(copy)
    assert validate_content(c) == []
    text = render(c, lean_dir=FIXTURE)
    assert ("-- Result s110/toy-lemma: A toy lemma about $s_{110}$\nnoncomputable example := @Toy.lemma\n"
            "assert_standard_axioms Toy.lemma") in text


def test_space_result_schema_errors(copy):
    d = copy / "spaces" / "s110" / "results"
    write(d / "a.md", "---\nname: A\nstatus: proved\nvalue: true\n---\n## Statement\n\nx\n")
    write(d / "b.md", "---\nname: B\nstatus: proved\norder: first\n---\n## Statement\n\nx\n")
    write(d / "c.md", "---\nname: C\nstatus: lean\nlean: Toy.c\nlean_proof: trivial\n---\n## Statement\n\nx\n")
    write(d / "notes.txt", "x\n")
    write(copy / "spaces" / "s110" / "other" / "x.md", "x\n")
    probs = load_content(copy).problems
    assert any("results/a.md" in p and "unknown field(s): value" in p for p in probs)
    assert any("results/b.md" in p and "'order' must be an integer" in p for p in probs)
    assert any("results/c.md" in p and "no lean_proof" in p for p in probs)
    assert any("results/notes.txt" in p for p in probs)
    assert any("s110/other" in p for p in probs)


def test_space_result_validation(copy):
    d = copy / "spaces" / "s110" / "results"
    write(d / "no-statement.md", "---\nname: N\nstatus: proved\n---\nJust prose.\n")
    write(d / "lean-no-type.md", "---\nname: L\nstatus: lean\nlean: Toy.l\n---\n## Statement\n\nx\n")
    write(d / "instance.md", "---\nname: I\nstatus: lean\nlean: instance\n---\n## Statement\n\nx\n")
    write(d / "claimed.md", "---\nname: C\nstatus: claimed\n---\n## Statement\n\nx\n")
    write(d / "missing-lean.md", "---\nname: M\nstatus: lean\n---\n## Statement\n\nx\n")
    write(d / "axiom.md", "---\nname: X\nstatus: proved\naxioms: [nope]\n---\n## Statement\n\nx\n")
    write(d / "Bad_Id.md", "---\nname: B\nstatus: proved\n---\n## Statement\n\nx\n")
    probs = validate_content(load_content(copy))

    def has(f, text):
        return any(f"results/{f}.md" in p and text in p for p in probs)

    assert has("no-statement", "'## Statement'")
    assert has("lean-no-type", "the space has no lean type")
    assert has("instance", "no 'instance'")
    assert has("claimed", "must cite its sources")
    assert has("missing-lean", "'lean' must be given exactly when status is lean")
    assert has("axiom", "axiom 'nope' is not in content/axioms/")
    assert has("Bad_Id", "not a kebab-case slug")


def test_slice_order_field(copy):
    p = copy / "slices" / "toy.md"
    p.write_text(p.read_text().replace("top_space: top\n", "top_space: top\norder: 3\n"))
    assert load_content(copy).slices["toy"].order == 3
    p.write_text(p.read_text().replace("order: 3\n", "order: early\n"))
    assert any("'order' must be an integer" in x for x in load_content(copy).problems)


# ---------------------------------------------------------------------------
# Chains of implications, open combinations and conditional spaces in a study

import study_fixtures as sf  # noqa: E402

from topology_by_example.content import chain_resolvent  # noqa: E402
from topology_by_example.slices import (  # noqa: E402
    Open,
    Unresolved,
    conditional_results,
    impossible_combinations,
    result_json,
    study_clauses,
)


def test_chain_in_the_basis(copy):
    c = load_content(sf.chain_study(copy))
    assert validate_content(c) == []
    s = c.slices["toy"]
    assert slice_theorems(c, s) == []  # neither step is over the study's properties alone
    (cl,) = study_clauses(c, s)
    assert cl.id == sf.CHAIN_KEY and cl.chain and cl.theorems == ("alpha-implies-delta", "delta-implies-beta")
    assert cl.literals == {("alpha", True), ("beta", False)} and cl.status == "proved"
    res = decide(c, s, parse_row(s, "100"))
    assert res == Refuted(sf.CHAIN_KEY) and res.theorems == cl.theorems
    assert result_json(res)["theorems"] == list(cl.theorems)
    assert "theorems" not in result_json(Refuted("alpha-implies-beta"))  # single theorems: as before
    (e,) = impossible_combinations(c, s)
    assert e.key == sf.CHAIN_KEY and e.literals == (("alpha", True), ("beta", False))
    rep = check_slice(c, s)
    assert rep.problems == [] and sum(1 for r in rep.results.values() if r.kind == "refuted") == 2
    r = status_rollup(c, s)
    assert r["theorems"]["implication"]["proved"] == 2 and r["supporting_theorems"]["total"] == 0
    # without the chain the guard finds the missing constraint, and 100 has no answer
    sf.set_slice(copy, "chains:\n  - [alpha-implies-delta, delta-implies-beta]\n", "")
    c = load_content(copy)
    s = c.slices["toy"]
    assert isinstance(decide(c, s, parse_row(s, "100")), Unresolved)
    assert any("forbid alpha, ~beta" in p for p in check_slice(c, s).problems)


def test_chain_resolvent_and_validation(copy):
    c = load_content(sf.chain_study(copy))
    assert chain_resolvent(c, ["alpha-implies-delta", "delta-implies-beta"]) == {("alpha", True), ("beta", False)}
    sf.secondary(copy, "epsilon", "ToyEpsilon X")
    sf.implication(copy, "delta-implies-epsilon", "delta", "epsilon")
    sf.implication(copy, "not-alpha-implies-not-delta", "~alpha", "~delta")
    c = load_content(copy)
    cases = {
        ("alpha-implies-delta",): "at least two theorems",
        ("alpha-implies-delta", "alpha-implies-delta"): "occurs twice",
        ("alpha-implies-delta", "nope"): "unknown theorem 'nope'",
        ("alpha-implies-delta", "sum-alpha"): "sum-alpha is not an implication",
        ("delta-implies-beta", "delta-implies-epsilon"): "exactly one property (found none)",
        ("alpha-implies-delta", "not-alpha-implies-not-delta"): "exactly one property (found ",  # two pivots
    }
    for ids, msg in cases.items():
        with pytest.raises(ValueError, match=re.escape(msg)):
            chain_resolvent(c, ids)
    sf.set_slice(copy, "  - [alpha-implies-delta, delta-implies-beta]\n",
                 "  - [alpha-implies-delta, delta-implies-beta]\n  - [alpha-implies-delta, delta-implies-epsilon]\n"
                 "  - [delta-implies-beta, delta-implies-epsilon]\n  - [alpha-implies-delta, delta-implies-beta]\n")
    probs = validate_content(load_content(copy))
    assert any("chain alpha-implies-delta--delta-implies-epsilon: its resolvent mentions epsilon" in p for p in probs)
    assert any("chain delta-implies-beta--delta-implies-epsilon: delta-implies-epsilon must clash" in p for p in probs)
    assert any(f"chain {sf.CHAIN_KEY} is listed twice" in p for p in probs)
    sf.write(copy / "slices" / "toy.md", "---\nname: t\nproperties: [alpha]\nbase_spaces: [top]\ntop_space: top\n"
             "chains: [alpha-implies-delta]\n---\nt\n")
    assert any("'chains' must be a list of chains" in p for p in load_content(copy).problems)


def test_open_combinations(copy):
    c = load_content(sf.open_study(copy))
    assert validate_content(c) == []
    s = c.slices["toy"]
    assert decide(c, s, parse_row(s, "001")) == Open("toy-problem")
    assert decide(c, s, parse_row(s, "000")) == Open("toy-problem")
    rep = check_slice(c, s)
    # the base rows are the meet-irreducibles of the combinations other than the open ones
    assert rep.problems == []
    r = status_rollup(c, s)
    assert r["rows"]["open"] == 2 and r["rows"]["unresolved"] == 0 and r["open_problems"] == ["toy-problem"]
    # a problem that does not list the study, or is solved, explains nothing
    for studies in ("[]", "[toy]"):
        sf.problem(copy, "[[~alpha, ~beta]]", studies=studies)
        if studies == "[toy]":
            p = copy / "problems" / "toy-problem.md"
            p.write_text(p.read_text().replace("status: open\n", "status: solved-here\nsettled_by: Toy.\n"))
        c = load_content(copy)
        assert validate_content(c) == []
        assert isinstance(decide(c, c.slices["toy"], 0), Unresolved)
        assert any("000: no implication refutes" in p for p in check_slice(c, c.slices["toy"]).problems)


def test_open_combination_that_is_settled(copy):
    sf.open_study(copy)
    # a problem only about 001 leaves 000 unexplained
    sf.problem(copy, "[[~alpha, ~beta, gamma]]")
    c = load_content(copy)
    probs = check_slice(c, c.slices["toy"]).problems
    assert probs == ["000: no implication refutes the row and no sum of base spaces realises it",
                     "no base space for the meet-irreducible row 000"]
    # a combination the basis rules out, or one a sum of basic examples realises, is settled
    sf.problem(copy, "[[~alpha, ~beta], [alpha, ~beta], [~alpha, beta, gamma]]")
    probs = check_slice(load_content(copy), load_content(copy).slices["toy"]).problems
    assert any("asks about alpha, ~beta, which the slice's clauses rule out" in p for p in probs)
    assert any(p.startswith("011: witness, but it has the combination ~alpha, beta, gamma") for p in probs)
    # a space of the content with an open combination settles the problem
    sf.problem(copy, "[[~alpha, ~beta]]")
    sf.write(copy / "spaces" / "s001x" / "index.md", "---\nname: s001x\nconstruction: base\nlean: null\n---\nx\n")
    for pid, v in (("beta", "false"), ("gamma", "true")):
        sf.write(copy / "spaces" / "s001x" / f"{pid}.md", f"---\nvalue: {v}\nstatus: proved\n---\nx\n")
    c = load_content(copy)
    assert validate_content(c) == []
    assert check_slice(c, c.slices["toy"]).problems == [
        "001: open, but the space s001x has it: the problem is settled; update its record"]


def test_and_closure_helper():
    from topology_by_example.slices import _and_failure

    assert _and_failure([0b011, 0b110, 0b010, 0b111]) is None
    assert _and_failure([0b011, 0b110, 0b111]) == (0b011, 0b110)


def test_conditional_spaces(copy):
    c = load_content(sf.conditional_study(copy))
    assert validate_content(c) == []
    s = c.slices["toy"]
    assert s.conditional_spaces == ("s001",)
    assert space_row(c, "s001").get("beta") is None and space_row(c, "s001", ["toy-axiom"]).get("beta") is False
    assert check_slice(c, s).problems == []
    w, t = conditional_results(c, s, parse_row(s, "001"))
    # a single space with exactly the row is preferred to the canonical sum
    assert w == Witness("s001", ("toy-axiom",)) and t is None
    w, _ = conditional_results(c, s, parse_row(s, "000"))
    assert w == Witness(("sum", (("sum", ("s011", "s110")), "s001")), ("toy-axiom",))
    assert conditional_results(c, s, parse_row(s, "011")) == (None, None)  # no problem asks about it
    r = status_rollup(c, s)
    assert "s001" in r["spaces"]
    # of several axioms of the problem, the weakest that gives a witness is reported
    sf.write(copy / "axioms" / "strong-axiom.md", sf.TOY_AXIOM.replace("Toy axiom", "Strong axiom"))
    sf.write(copy / "theorems" / "strong-implies-toy.md",
             "---\nname: Strong implies toy\nkind: general\naxiom_implication: {hypothesis: strong-axiom, "
             "conclusion: toy-axiom}\nstatus: lean\nlean: Toy.strong\n---\n## Statement\n\nIt does.\n")
    sf.problem(copy, "[[~alpha, ~beta]]", axioms="axioms: [strong-axiom, toy-axiom]\n")
    c = load_content(copy)
    assert validate_content(c) == []
    w, _ = conditional_results(c, s := c.slices["toy"], parse_row(s, "001"))
    assert w.requires == ("toy-axiom",)
    sf.problem(copy, "[[~alpha, ~beta]]", axioms="axioms: [strong-axiom]\n")
    c = load_content(copy)
    w, _ = conditional_results(c, s := c.slices["toy"], parse_row(s, "001"))
    assert w.requires == ("strong-axiom",)
    # the field is validated
    sf.set_slice(copy, "conditional_spaces: [s001]", "conditional_spaces: [s001, s011, nope]")
    probs = validate_content(load_content(copy))
    assert any("unknown conditional space 'nope'" in p for p in probs)
    assert any("conditional space 's011' is also a base space" in p for p in probs)


def test_chain_pibase_crosscheck(copy):
    """A chain is compared with π-Base like an implication: by logical equivalence of the clause
    sets, and the union of its theorems' citations must refute what it forbids."""
    from topology_by_example.content import References
    from topology_by_example.pibase import load_pibase
    from topology_by_example.slices import pibase_crosscheck

    sf.chain_study(copy)
    for pid, pb in (("alpha", "P000003"), ("beta", "P000002"), ("gamma", "P000001")):
        p = copy / "properties" / f"{pid}.md"
        p.write_text(p.read_text().replace("---\nname:", f"---\ncross_ids: {{pi-base: {pb}}}\nname:", 1))
    refs = References(pibase=load_pibase(FIXTURE.parent / "pibase"))
    c = load_content(copy)
    assert pibase_crosscheck(c, c.slices["toy"], refs) == [
        {"slice": "toy", "source": "pi-base", "kind": "citation", "subject": sf.CHAIN_KEY, "ours": [],
         "theirs": "the cited theorems do not refute the forbidden assignment"}]
    p = copy / "theorems" / "delta-implies-beta.md"
    p.write_text(p.read_text().replace("status: proved\n", "status: proved\ncross_ids: {pi-base: [T000001]}\n"))
    c = load_content(copy)
    assert pibase_crosscheck(c, c.slices["toy"], refs) == []


def test_independent_value_resolves_under_its_case_axioms(copy):
    """An independent value takes the value of the case whose axioms are among the given ones (and
    what Lean-verified axiom implications derive from them); in ZFC it contributes nothing."""
    c = load_content(sf.independent_study(copy))
    assert validate_content(c) == []
    v = c.spaces["s001"].values["beta"]
    assert v.status == "proved" and [cs.status for cs in v.cases] == ["proved", "proved"]
    assert space_row(c, "s001").get("beta") is None
    d = space_row(c, "s001", ["toy-axiom"]).derivations["beta"]
    assert d.value is False and d.asserted and d.case == ("toy-axiom",) and d.status == "proved"
    assert space_row(c, "s001", ["~toy-axiom"]).get("beta") is True
    assert evaluate(c, ("sum", ("s011", "s001")), ["toy-axiom"]).get("beta") is False
    expression = ("sum", ("s011", "s001"))
    assert evaluate(c, expression, ["~toy-axiom"]).get("beta") is True
    assert evaluate(c, expression).get("beta") is None
    assert evaluate(c, expression, iter(["toy-axiom"])).get("beta") is False
    s = c.slices["toy"]
    assert check_slice(c, s).problems == []
    w, _ = conditional_results(c, s, parse_row(s, "001"))
    assert w == Witness("s001", ("toy-axiom",))
    # through a Lean-verified axiom implication: a stronger axiom gives the toy axiom's case
    sf.write(copy / "axioms" / "strong-axiom.md", sf.TOY_AXIOM.replace("Toy axiom", "Strong axiom"))
    sf.write(copy / "theorems" / "strong-implies-toy.md",
             "---\nname: Strong implies toy\nkind: general\naxiom_implication: {hypothesis: strong-axiom, "
             "conclusion: toy-axiom}\nstatus: lean\nlean: Toy.strong\n---\n## Statement\n\nIt does.\n")
    c = load_content(copy)
    assert validate_content(c) == []
    assert space_row(c, "s001", ["strong-axiom"]).get("beta") is False
    # the value's status is the weakest of its cases'
    p = copy / "spaces" / "s001" / "beta.md"
    p.write_text(p.read_text().replace("value: false, status: proved", "value: false, status: lean, lean: Toy.c1"))
    c = load_content(copy)
    assert c.spaces["s001"].values["beta"].status == "proved"


def test_independent_value_schema(copy):
    sf.independent_study(copy)
    p = copy / "spaces" / "s001" / "beta.md"
    good = p.read_text()

    def probs(text: str) -> str:
        p.write_text(text)
        return "\n".join(validate_content(load_content(copy)))

    assert "no 'status' of its own" in probs(good.replace("---\nToy", "status: proved\n---\nToy"))
    assert "case 1: status None" in probs(good.replace("value: false, status: proved", "value: false"))
    assert "case 1: 'lean' must be given exactly when status is lean" in probs(
        good.replace("value: false, status: proved", "value: false, status: lean"))
    assert "case 1: a case assumes at least one axiom literal" in probs(good.replace("[toy-axiom]", "[]"))
    assert "not contradictory" in probs(good.replace("[~toy-axiom]", "[toy-axiom]"))
    assert "needs cases with both values" in probs(good.replace("value: true", "value: false"))
    assert "axiom 'nope' is not in content/axioms/" in probs(good.replace("[~toy-axiom]", "[nope]"))
    assert "no 'instance'" in probs(good.replace("value: false, status: proved",
                                                 "value: false, status: lean, lean: instance"))
    # a case that contradicts the theorems under its axioms
    p.write_text(good)
    sf.implication(copy, "gamma-implies-beta", "gamma", "beta", "axioms: [toy-axiom]\n")
    assert "case 1 (toy-axiom) contradicts the theorems" in probs(good)


def test_render_lean_independent_cases(copy):
    sf.independent_study(copy)
    p = copy / "spaces" / "s001" / "index.md"
    p.write_text(p.read_text().replace("lean: null", "lean: {type: Toy001, module: Toy}"))
    p = copy / "spaces" / "s001" / "beta.md"
    p.write_text(p.read_text().replace("value: false, status: proved", "value: false, status: lean, lean: Toy.c1")
                 .replace("value: true, status: proved", "value: true, status: lean, lean: Toy.c2, lean_proof: \"fun h ↦ Toy.c2 h\""))
    c = load_content(copy)
    assert validate_content(c) == []
    text = render(c, lean_dir=FIXTURE)
    assert ("-- Case 1 of s001/beta: toy-axiom → beta = false\n"
            "example : (True) → (¬(ToyBeta Toy001)) :=\n    Toy.c1") in text
    assert ("-- Case 2 of s001/beta: ~toy-axiom → beta = true\n"
            "example : (¬(True)) → (ToyBeta Toy001) :=\n    fun h ↦ Toy.c2 h") in text
    assert "-- s001: beta = independent" not in text


def test_render_slice_with_a_chain(copy):
    """A chain is a clause of the Lean data like any other, keyed by its theorem ids; its
    hypotheses are listed in order of first appearance along the chain."""
    from topology_by_example.content_lean import slice_clauses

    sf.chain_study(copy)
    c = load_content(copy)
    text = "\n".join(_render_slice(c, c.slices["toy"]))
    assert f"    ⟨[0], some 1⟩ -- 0: {sf.CHAIN_KEY}" in text
    assert "def toyTable : List (Row 3 × Outcome 3 4) := [" in text  # no open rows: the full table
    assert f"refuted by {sf.CHAIN_KEY}" in text
    # first appearance along the chain, not slice order: gamma, then alpha
    (copy / "theorems" / "alpha-implies-delta.md").unlink()
    sf.implication(copy, "gamma-alpha-implies-delta", "gamma, alpha", "delta")
    sf.set_slice(copy, "[alpha-implies-delta, delta-implies-beta]", "[gamma-alpha-implies-delta, delta-implies-beta]")
    c = load_content(copy)
    assert validate_content(c) == []
    (x, hyps, concl), = [e for e in slice_clauses(c, c.slices["toy"]) if e[0].chain]
    assert x.order == ("gamma", "alpha", "beta") and (hyps, concl) == ([2, 0], 1)


def test_render_slice_with_open_rows(copy):
    """A study with open rows: the module's open rows are checked against the content's, the
    Python result on every row is a compact table compared with `solveExcept` by kernel
    evaluation, and the `lean` field's theorems have the shapes with the open rows set aside."""
    sf.open_study(copy)
    sf.set_slice(copy, "top_space: top\n", "top_space: top\nlean:\n  module: TopologyByExample.Slices.Toy.Complete\n"
                 "  correctness: Toy.correct\n  completeness: Toy.complete\n")
    c = load_content(copy)
    s = c.slices["toy"]
    text = "\n".join(_render_slice(c, s))
    ns = "TopologyByExample.Slices.Toy"
    assert (f"example : {ns}.openRows.map Row.toList = [\n    [false, false, false],\n    [false, false, true]\n"
            "    ] := by decide") in text
    assert "def toyTable : List OutcomeCode := [" in text
    assert "    .open, -- 000: open (toy-problem)" in text
    assert "    .refuted 0, -- 100: refuted by alpha-implies-beta" in text
    assert "    .witness [0] -- 111: witness" in text
    assert "    .witness [1, 2], -- 010: witness" in text
    assert (f"example : (Row.all 3).map (fun r ↦ ({ns}.data.solveExcept {ns}.openRows r).code {ns}.data) =\n"
            "    toyTable := by") in text
    assert "decide +kernel" in text
    assert f"({ns}.data.solveExcept {ns}.openRows r).Correct {ns}.data {ns}.openRows {ns}.prop B r :=" in text
    assert "  ⟨_, fun r ↦ Toy.correct (r := r)⟩" in text
    assert f"example : ∀ r : Row 3, r ∉ {ns}.openRows →" in text
    assert "  fun r hr ↦ Toy.complete (r := r) hr" in text
    assert "#print axioms Toy.complete" in text
    assert "Outcome 3" not in text


def test_conditional_results_of_a_study(copy):
    """A study's ``conditional`` list records completeness under axioms: validated, and backed by the
    content (every open row occurs under the axioms, from the base and conditional spaces)."""
    sf.conditional_study(copy)
    sf.set_slice(copy, "conditional_spaces: [s001]",
                 "conditional_spaces: [s001]\nconditional:\n  - axioms: [toy-axiom]\n    completeness: Toy.complete\n"
                 "    count: Toy.count\n")
    c = load_content(copy)
    s = c.slices["toy"]
    assert s.conditional == (ConditionalResult(("toy-axiom",), "Toy.complete", "Toy.count"),)
    assert check_slice(c, s).problems == []
    # checked with the slice's Lean module, so it needs the slice's lean field
    assert any("'conditional' results are checked with the slice's Lean module" in p for p in validate_content(c))
    # the axioms must be known; an axiom under which an open row is not shown to occur is a problem
    sf.write(copy / "axioms" / "other-axiom.md", sf.TOY_AXIOM.replace("Toy axiom", "Other axiom"))
    sf.set_slice(copy, "  - axioms: [toy-axiom]\n", "  - axioms: [other-axiom]\n")
    c = load_content(copy)
    assert check_slice(c, c.slices["toy"]).problems == [
        "conditional result under other-axiom: no base or conditional space shows that the open row 000 occurs "
        "under these axioms",
        "conditional result under other-axiom: no base or conditional space shows that the open row 001 occurs "
        "under these axioms"]
    sf.set_slice(copy, "  - axioms: [other-axiom]\n", "  - axioms: [nope]\n")
    assert any("nope" in p for p in validate_content(load_content(copy)))
    sf.set_slice(copy, "  - axioms: [nope]\n", "  - axioms: []\n")
    assert any("each entry of 'conditional'" in p for p in load_content(copy).problems)
    # a study with no open rows needs no axioms for completeness
    c = load_content(FIXTURE)
    s = dataclasses.replace(c.slices["toy"], conditional=(ConditionalResult(("toy-axiom",), "Toy.complete"),))
    assert check_slice(c, s).problems == [
        "conditional result under toy-axiom: the slice has no open rows, so its completeness needs no axioms"]


def test_problem_lean_list_and_axiom_negation(copy):
    sf.conditional_study(copy)
    p = copy / "problems" / "toy-problem.md"
    p.write_text(p.read_text().replace(
        "---\n## Statement", "lean:\n  - {declaration: Toy.result, statement: \"If the toy axiom holds, so does $x$.\"}\n"
        "---\n## Statement"))
    a = copy / "axioms" / "toy-axiom.md"
    a.write_text(a.read_text().replace("name: Toy axiom\n", "name: Toy axiom\nnegation: the toy axiom fails\n"))
    c = load_content(copy)
    assert validate_content(c) == []
    assert c.open_problems["toy-problem"].lean == (ProblemLean("Toy.result", "If the toy axiom holds, so does $x$."),)
    assert c.axioms["toy-axiom"].negation == "the toy axiom fails"
    # the statements are prose, linted like a body
    from topology_by_example.content_lint import lint_content

    p.write_text(p.read_text().replace("so does $x$.", "so does `Toy.result`."))
    assert any("lean-code" in x for x in lint_content(load_content(copy), []))
    p.write_text(p.read_text().replace("{declaration: Toy.result, statement:", "{declaration: Toy.result, what:"))
    assert any("'lean' must be a list of {declaration" in x for x in load_content(copy).problems)


def test_conditional_and_count_in_the_slice_check(copy):
    """The generated slice check states each conditional result with the axioms' statements as
    hypotheses, the count under them, and checks the axioms they use."""
    from topology_by_example.content_lean import _render_conditional, _render_count

    sf.conditional_study(copy)
    sf.set_slice(copy, "conditional_spaces: [s001]",
                 "conditional_spaces: [s001]\nconditional:\n  - axioms: [toy-axiom]\n    completeness: Toy.complete\n"
                 "    count: Toy.count\n")
    c = load_content(copy)
    text = "\n".join(_render_conditional(c, c.slices["toy"], "Ns", 3, 5))
    assert "example : (True) → ∀ r : Row 3,\n    ((∃ X : TopCat.{u}, Realises Ns.prop X r) ↔ Ns.data.Consistent r) :=\n" \
           "  fun h₁ r ↦ Toy.complete h₁ (r := r)" in text
    assert "example : (True) → {r : Row 3 | ∃ X : TopCat.{u}, Realises Ns.prop X r}.ncard = 5 :=\n" \
           "  fun h₁ ↦ Toy.count h₁" in text
    assert "#print axioms Toy.complete" in text and "#print axioms Toy.count" in text
    # without axioms, a study with open rows bounds the count
    assert _render_count("Ns", 3, 5, 2, "Toy.n")[0].endswith(".ncard ∈ Set.Icc 3 5 :=")


# ---------------------------------------------------------------------------
# Open cells: a value: unknown file that names the open problem asking it


def test_open_cell_explained(copy):
    from topology_by_example.content import DEFAULT_LITERATURE_SEARCH, cell_json

    sf.open_cell(copy)
    c = load_content(copy)
    assert validate_content(c) == []
    sid, pid, prob = sf.OPEN_CELL
    assert c.spaces[sid].values[pid].problem == prob
    pr = c.open_problems[prob]
    assert pr.cells == ((sid, pid),) and pr.origin == "here"
    # a problem of our own says, by default, only what is true: not found, not searched thoroughly
    assert pr.literature_search == DEFAULT_LITERATURE_SEARCH and "not searched thoroughly" in pr.literature_search
    cells = grid(c)
    cell = next(x for x in cells if (x.space, x.property) == (sid, pid))
    assert cell.value == "unknown" and cell.explained and cell.problem == prob and cell.derivation is None
    assert cell_json(cell)["problem"] == prob
    assert grid_problems(cells) == []
    totals = grid_totals(cells)
    assert totals["by_value"]["unknown"] == 1 and totals["open_explained"] == 1 and totals["open_unexplained"] == 0
    # the open cell contributes nothing to derivations, and the study (whose base space s110 has it,
    # outside the study's properties) is unaffected
    assert pid not in space_row(c, sid).derivations
    rep = check_slice(c, c.slices["toy"])
    assert rep.ok and rep.problems == []
    r = status_rollup(c, c.slices["toy"], cells=cells)
    assert r["open_cells"] == [] and r["grid_all"]["open_explained"] == 1


def test_open_cell_unexplained_is_still_valid(copy):
    from topology_by_example.slices import run_check

    sf.open_cell(copy, explained=False)
    c = load_content(copy)
    assert validate_content(c) == []
    cells = grid(c)
    assert grid_problems(cells) == []
    totals = grid_totals(cells)
    assert totals["open_explained"] == 0 and totals["open_unexplained"] == 1
    c.slices["toy"] = dataclasses.replace(c.slices["toy"], body="A toy study.")
    problems, info = run_check(c, None, with_sources=False)
    assert problems == []
    assert any("0 researched open questions, 1 currently unknown" in line for line in info)


def test_open_cell_in_study_listed_in_rollup(copy):
    sf.open_cell(copy)
    sf.set_slice(copy, "properties: [alpha, beta, gamma]", "properties: [alpha, beta, gamma, delta]")
    c = load_content(copy)
    cells = grid(c)
    r = status_rollup(c, c.slices["toy"], cells=cells)
    assert r["open_cells"] == [{"space": "s110", "property": "delta", "problem": "delta-question"}]
    assert r["grid"]["open_explained"] == 1


def _problem_text(copy) -> Path:
    return copy / "problems" / "delta-question.md"


def test_open_cell_problem_validation(copy):
    sf.open_cell(copy)
    value = copy / "spaces" / "s110" / "delta.md"
    # the value names a problem that does not exist
    value.write_text(value.read_text().replace("problem: delta-question", "problem: no-such-problem"))
    probs = validate_content(load_content(copy))
    assert any("unknown problem 'no-such-problem'" in p for p in probs)
    assert any("must be value: unknown with problem: delta-question" in p for p in probs)
    sf.open_cell(copy)
    # the problem does not list the cell
    p = _problem_text(copy)
    p.write_text(p.read_text().replace("cells:\n  - {space: s110, property: delta}\n", ""))
    assert any("does not list this cell" in x for x in validate_content(load_content(copy)))
    sf.open_cell(copy)
    # a problem that is solved settles its cells
    p.write_text(p.read_text().replace("status: open\n", "status: solved-here\nsettled_by: A toy proof.\n"))
    probs = validate_content(load_content(copy))
    assert any("so the cell is settled" in x for x in probs) and any("still recorded as unknown" in x for x in probs)
    sf.open_cell(copy)
    # cells of unknown spaces or properties
    p.write_text(p.read_text().replace("  - {space: s110, property: delta}\n",
                                       "  - {space: s110, property: delta}\n  - {space: nowhere, property: delta}\n"
                                       "  - {space: top, property: omega}\n"))
    probs = validate_content(load_content(copy))
    assert any("unknown space 'nowhere'" in x for x in probs) and any("unknown property 'omega'" in x for x in probs)
    sf.open_cell(copy)
    # a cell the problem asks must be the open cell naming it
    p.write_text(p.read_text().replace("  - {space: s110, property: delta}\n",
                                       "  - {space: s110, property: delta}\n  - {space: top, property: delta}\n"))
    assert any("(top, delta) is asked here" in x for x in validate_content(load_content(copy)))


def test_open_cell_field_shapes(copy):
    sf.open_cell(copy)
    write(copy / "spaces" / "top" / "delta.md", "---\nvalue: true\nstatus: proved\nproblem: delta-question\n"
          "sources: [{source: toy, locator: here}]\n---\nToy value.\n")
    assert any("'problem' goes only with value: unknown" in p for p in load_content(copy).problems)
    sf.open_cell(copy)
    p = _problem_text(copy)
    p.write_text(p.read_text().replace("cells:\n  - {space: s110, property: delta}\n",
                                       "cells:\n  - {space: s110}\n"))
    assert any("'cells' must be a list of {space" in x for x in load_content(copy).problems)
    sf.open_cell(copy)
    p.write_text(p.read_text().replace("cells:\n", "literature_search: Asked by nobody we know of.\ncells:\n"))
    c = load_content(copy)
    assert validate_content(c) == [] and c.open_problems["delta-question"].literature_search == "Asked by nobody we know of."
    p.write_text(p.read_text().replace("origin: here\n", "origin: literature\n"))
    assert any("'literature_search' is for a problem of our own" in x for x in load_content(copy).problems)


def test_home_record(copy, toy):
    """content/home.md: the front page's introduction and featured items, validated (each links a
    page of the content, once) and linted as prose."""
    from topology_by_example.content_lint import lint_content

    assert [f.link for f in toy.home.featured] == ["spaces/s011/index.md", "properties/beta.md", "spaces/s011/beta.md"]
    assert toy.home.body.startswith("A toy introduction")
    assert validate_content(toy) == []
    home = copy / "home.md"
    text = home.read_text(encoding="utf-8")
    home.write_text(text.replace("properties/beta.md", "spaces/s011/index.md"), encoding="utf-8")
    assert any("listed twice" in p for p in validate_content(load_content(copy)))
    home.write_text(text.replace("properties/beta.md", "properties/../properties/beta.md"), encoding="utf-8")
    assert any("is not a page of the content" in p for p in validate_content(load_content(copy)))
    home.write_text(text.replace("A toy property", "A property in Lean"), encoding="utf-8")
    assert any("home.md" in p and "[lean-word]" in p for p in lint_content(load_content(copy)))
    home.write_text("---\nfeatured: [x]\nextra: 1\n---\nBody.\n", encoding="utf-8")
    assert any(p.startswith("home.md: unknown field") for p in load_content(copy).problems)


def test_inherited_construction_requirements_and_local_deduction(copy):
    from topology_by_example.content import space_requirements

    write(copy / 'axioms' / 'ch.md', TOY_AXIOM)
    c = load_content(copy)
    c.spaces['s110'].requires = ('ch',)
    c.theorems['alpha-implies-beta'].axioms = ('ch',)
    assert space_requirements(c, 'pair') == ('ch',)
    assert space_row(c, 's110').get('beta') is True
    assert space_row(c, 'top').get('beta') is None
    assert space_row(c, 'pair', ['~ch']).contradictions
    assert evaluate(c, ('sum', ('s110', 's001')), ['~ch']).contradictions
    assert not space_requirements(c, 'top')


def test_required_constructed_witness_is_not_unconditional(copy):
    from topology_by_example.slices import sum_witness

    write(copy / 'axioms' / 'ch.md', TOY_AXIOM)
    c = load_content(copy)
    c.spaces['s001'].requires = ('ch',)
    s = c.slices['toy']
    row = parse_row(s, '000')
    assert sum_witness(c, s, row, ['pair'], axioms=()) is None
    res = sum_witness(c, s, row, ['pair'], axioms=('ch',))
    assert isinstance(res, Witness)
    assert res.requires == ('ch',)


def test_incompatible_inherited_requirements_are_rejected(copy):
    write(copy / 'axioms' / 'ch.md', TOY_AXIOM)
    c = load_content(copy)
    c.spaces['s001'].requires = ('ch',)
    c.spaces['s110'].requires = ('~ch',)
    problems = validate_content(c)
    assert any('pair/index.md' in p and 'jointly consistent' in p for p in problems)


def test_generator_binds_required_axioms_for_dependent_types_and_proofs(copy):
    from topology_by_example.content_lean import required_axiom_name

    write(copy / 'axioms' / 'ch.md', TOY_AXIOM)
    c = load_content(copy)
    sp = c.spaces['s001']
    sp.requires = ('ch',)
    sp.lean = {'type': 'ConditionalSpace required_pos_ch', 'module': 'ConditionalSpace'}
    v = sp.values['gamma']
    v.status, v.lean, v.lean_proof = 'lean', 'conditionalGamma', 'conditionalGamma required_pos_ch'
    out = render(c, lean_dir=FIXTURE)
    assert 'example (required_pos_ch : True) : TopologicalSpace (ConditionalSpace required_pos_ch)' in out
    assert 'conditionalGamma required_pos_ch' in out
    assert 'set_option linter.unusedVariables false\n' in out
    assert required_axiom_name('~ch') == 'required_neg_ch'
    assert required_axiom_name('a-b') != required_axiom_name('a_2d_b')


def test_required_space_rejects_inconsistent_independent_case(copy):
    from topology_by_example.content import Case

    write(copy / 'axioms' / 'ch.md', TOY_AXIOM)
    c = load_content(copy)
    sp = c.spaces['s001']
    sp.requires = ('ch',)
    sp.values['gamma'].cases = (Case(('~ch',), False, 'lean', 'test'),)
    problems = validate_content(c)
    assert any('s001/gamma.md' in p and 'case axioms ~ch' in p
               and 'jointly consistent' in p for p in problems)


def test_axiom_uses_includes_inherited_requirements(copy):
    from topology_by_example.content import axiom_uses

    write(copy / 'axioms' / 'ch.md', TOY_AXIOM)
    c = load_content(copy)
    c.spaces['s001'].requires = ('ch',)
    assert axiom_uses(c, 'ch')['spaces'] == ['pair', 's001']
