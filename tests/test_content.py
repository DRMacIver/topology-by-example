"""Unit tests for the canonical-layer tooling, on the synthetic fixture tests/fixtures/content.

The fixture has properties alpha, beta, gamma; one implication alpha => beta; sum transfer
theorems (iff-all) for all three; base spaces top (111), s011, s110, s001; and pair = s110 + s001.
"""

import dataclasses
import pickle
import re
import shutil
from pathlib import Path

import pytest
from study_fixtures import forms

from forked import exit_child
from topology_by_example import _query
from topology_by_example import content as content_mod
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
from topology_by_example.content_lean import slice_lean_name
from topology_by_example import catalogue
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
    # (``_front`` and ``_dirs`` hold files/listings read ahead while the content loads, and are
    # empty afterwards; ``_symlink_free_root`` records that the loaded tree had no symlinks and
    # is cleared on scratch copies in case a test edits files; ``_projection_laws`` holds the
    # laws of the sparse studies' check with the digest of the content they were made of, so a
    # copy that is then edited makes its own)
    assert {f.name for f in fields if not f.init} == {
        "_induced", "_combine_cache", "_char_by_space", "_front", "_dirs",
        "_symlink_free_root", "_projection_laws"}
    assert scratch._projection_laws is None
    assert toy._front == {} == scratch._front
    assert toy._dirs == {} == scratch._dirs
    assert scratch._symlink_free_root is None
    memos = set(vars(toy)) - {f.name for f in fields}
    assert "_rows" in memos and memos <= {"_rows", "_derived_case_cache", "_axiom_cache"}
    assert scratch._induced is None
    assert scratch._combine_cache == {} and scratch._char_by_space is None
    assert set(vars(scratch)) - {f.name for f in fields} == set()


def test_content_pickles_without_memos(toy):
    """Other code keeps memos on the content, some with native objects: a site build that starts
    its workers without ``fork`` pickles the content after such code may have run."""
    native = _query.QuietClauses([[(0, True)]])
    vars(toy)["_native_memo"] = native
    vars(toy)["_theory_cnf", True] = native
    try:
        restored = pickle.loads(pickle.dumps(toy))
    finally:
        del vars(toy)["_native_memo"], vars(toy)["_theory_cnf", True]
    assert not {"_native_memo", ("_theory_cnf", True), "_axiom_cache"} & set(vars(restored))
    assert restored.theorems == toy.theorems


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
    assert any(["inst", "c1", "Nonempty X"] in claim["vars"] for claim in catalogue.laws(c))


def test_side_condition_implied_by(copy):
    """A side condition may list the property literals that imply it; each is checked in Lean."""
    forms = ("forms: {adjective: nonempty, predicate: is nonempty, negation: is empty, plural: are nonempty, "
             "plural_negation: are empty}")
    write(copy / "conditions.yaml", f"- id: nonempty\n  lean: Nonempty X\n  {forms}\n  implied_by: [~alpha]\n"
                                    "  implied_by_proof: \"fun h ↦ Foo.proof h\"\n")
    c = load_content(copy)
    assert validate_content(c) == []
    assert c.conditions["nonempty"].implied_by == (("alpha", False),)
    r = next(r for r in catalogue.direct(c) if r["label"] == "alpha/nonempty")
    assert r["target"] == ["implies", ["not", c.properties["alpha"].lean], "Nonempty X"]
    assert r["proof"] == "fun h ↦ Foo.proof h"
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
    assert t.properties() == {"alpha"} and t.id not in {i.id for i in c.implications()}
    assert catalogue.declaration("Foo.bar") in catalogue.laws(c)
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
    assert len(check_slice(toy, toy.slices["toy"]).results) == 8


def test_original_claims(toy):
    laws = list(catalogue.laws(toy))
    assert any(["inst", "h1", "ToyAlpha X"] in r["vars"] and r["target"] == "ToyBeta X"
               and r["proof"] == "inferInstance" for r in laws)
    assert not any(r["label"] == "sum-alpha" for r in laws)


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
    toy = ("---\nname: Toy slice\nproperties: [alpha, beta, gamma, delta]\n"
           "base_spaces: [top, s011, s110, s001]\ntop_space: top\n---\nToy slice.\n")
    # an uncounted property is recorded but left out of the vocabulary of the bounds
    path = copy / "properties" / "delta.md"
    text = path.read_text()
    write(path, text.replace("role: secondary\n", "role: secondary\ncounted: false\n"))
    c = load_content(copy)
    assert validate_content(c) == []
    assert "delta" in c.properties and list(c.counted_properties) == ["alpha", "beta", "gamma"]
    # a slice with an ambient condition may list it, as with any secondary property
    write(copy / "slices" / "toy.md", toy.replace("base_spaces:", "ambient: [alpha]\nbase_spaces:")
          .replace("[alpha, beta, gamma, delta]", "[beta, gamma, delta]"))
    assert not any("'delta'" in p for p in validate_content(load_content(copy)))
    (copy / "slices" / "toy.md").unlink()
    # a main property may be uncounted too: it stays a column of the grid
    write(path, text.replace("role: secondary\n", "counted: false\n"))
    c = load_content(copy)
    assert "delta" in c.main_properties and "delta" not in c.counted_properties
    write(path, text)
    # a slice may list only main properties
    write(copy / "slices" / "toy.md", toy)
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
    r = next(r for r in catalogue.laws(load_content(copy)) if r["proof"] == "Toy.foo")
    assert r["args"] == ["h2"]
    assert r["vars"][-1] == ["hyp", "h2", "∀ s : Set X, s.Countable"]


def test_space_results(toy, copy):
    sp = toy.spaces["s110"]
    assert list(sp.results) == ["toy-first", "toy-lemma"]  # by order, then id
    r = sp.results["toy-lemma"]
    assert r.key == "s110/toy-lemma" and r.status == "proved" and r.order is None and r.axioms == ()
    assert r in list(iter_records(toy))
    assert catalogue.declaration("Toy.lemma") not in catalogue.facts(toy)
    idx = copy / "spaces" / "s110" / "index.md"
    idx.write_text(idx.read_text().replace("lean: null", "lean: {type: Toy, module: Toy}"))
    f = copy / "spaces" / "s110" / "results" / "toy-lemma.md"
    f.write_text(f.read_text().replace("status: proved", "status: lean\nlean: Toy.lemma"))
    c = load_content(copy)
    assert validate_content(c) == []
    assert catalogue.declaration("Toy.lemma") in catalogue.facts(c)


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
    cases = [r for r in catalogue.facts(c) if r["label"].startswith("s001/beta")]
    assert [r["proof"] for r in cases] == ["Toy.c1", "fun h ↦ Toy.c2 h"]
    assert cases[0]["target"] == ["implies", "True", ["not", ["at", "ToyBeta X", "Toy001"]]]
    assert cases[1]["target"] == ["implies", ["not", "True"], ["at", "ToyBeta X", "Toy001"]]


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
    p.write_text(p.read_text().replace("{declaration: Toy.result, statement:", "{declaration: Toy.result, what:"))
    assert any("'lean' must be a list of {declaration" in x for x in load_content(copy).problems)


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
    page of the content, once)."""

    assert [f.link for f in toy.home.featured] == ["spaces/s011/index.md", "properties/beta.md", "spaces/s011/beta.md"]
    assert toy.home.body.startswith("A toy introduction")
    assert validate_content(toy) == []
    home = copy / "home.md"
    text = home.read_text(encoding="utf-8")
    home.write_text(text.replace("properties/beta.md", "spaces/s011/index.md"), encoding="utf-8")
    assert any("listed twice" in p for p in validate_content(load_content(copy)))
    home.write_text(text.replace("properties/beta.md", "properties/../properties/beta.md"), encoding="utf-8")
    assert any("is not a page of the content" in p for p in validate_content(load_content(copy)))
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


def test_verifier_binds_required_axioms_for_dependent_types_and_proofs(copy):
    from topology_by_example.content_lean import required_axiom_name

    write(copy / 'axioms' / 'ch.md', TOY_AXIOM)
    c = load_content(copy)
    sp = c.spaces['s001']
    sp.requires = ('ch',)
    sp.lean = {'type': 'ConditionalSpace required_pos_ch', 'module': 'ConditionalSpace'}
    v = sp.values['gamma']
    v.status, v.lean, v.lean_proof = 'lean', 'conditionalGamma', 'conditionalGamma required_pos_ch'
    r = next(r for r in catalogue.facts(c) if r["label"] == "s001/gamma")
    assert r["vars"] == [["hyp", "required_pos_ch", "True"]]
    assert r["proof"] == v.lean_proof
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


def test_row_cache_trims_rows_of_expressions_only():
    from topology_by_example.content import RowCache

    rows = RowCache()
    rows[("a", (), True)] = "space row"
    for i in range(10):
        rows[(f"sum(a, x{i})", (), "expression")] = i
    rows.trim_expressions(3)
    assert sorted(rows.values(), key=str) == [7, 8, 9, "space row"]
    rows.max_expressions = 2
    for i in range(10, 20):
        rows[(f"sum(a, x{i})", (), "expression")] = i
    assert ("a", (), True) in rows and 2 <= len(rows) - 1 <= 4 and 19 in rows.values()
    copy = pickle.loads(pickle.dumps(rows))
    assert copy == rows and copy.max_expressions == 2
    copy.trim_expressions()
    assert copy == {("a", (), True): "space row"}


def test_evaluate_is_unchanged_when_its_row_was_trimmed(toy):
    e = parse_expr("sum(s011, s110)")
    first = evaluate(toy, e)
    toy._rows.trim_expressions()
    again = evaluate(toy, e)
    assert again is not first and again == first


def test_views_that_share_derived_caches_share_grounded_clauses(toy):
    view = dataclasses.replace(toy, slices={})
    view.share_derived_caches(toy)
    row = space_row(toy, "s011")
    assert space_row(view, "s011") is row
    assert view._combine_cache is toy._combine_cache and toy._combine_cache


def test_glossary_loading_and_validation(copy):
    gdir = copy / "glossary"
    write(
        gdir / "scott-topology.md",
        "---\n"
        "name: Scott topology\n"
        "aliases: [Scott-open set]\n"
        "topics: [order-and-domain]\n"
        "summary: The topology on a poset of upward-closed sets inaccessible by directed suprema.\n"
        "---\n"
        "## Definition\n\n"
        "A subset is Scott-open if it is upward-closed and meets every directed set whose supremum lies in it.\n",
    )
    c = load_content(copy)
    assert "scott-topology" in c.glossary
    g = c.glossary["scott-topology"]
    assert g.name == "Scott topology" and g.aliases == ("Scott-open set",)
    assert g.topics == ("order-and-domain",)
    assert g in list(iter_records(c))
    assert validate_content(c) == []

    # Invalid topic, duplicate id with property, multiline summary, missing topics
    write(
        gdir / "bad-topic.md",
        "---\nname: Bad\ntopics: [nonexistent-topic]\nsummary: One line.\n---\n## Definition\n\nBody.\n",
    )
    write(
        gdir / "alpha.md",
        "---\nname: Collides\ntopics: [basics]\nsummary: Collides with property alpha.\n---\n## Definition\n\nBody.\n",
    )
    write(
        gdir / "multi-summary.md",
        "---\nname: Multi\ntopics: [basics]\nsummary: |\n  Line one.\n  Line two.\n---\n## Definition\n\nBody.\n",
    )
    write(
        gdir / "empty-topics.md",
        "---\nname: NoTopics\ntopics: []\nsummary: One line.\n---\n## Definition\n\nBody.\n",
    )
    c2 = load_content(copy)
    probs = validate_content(c2)
    assert any("unknown glossary topic 'nonexistent-topic'" in p for p in probs)
    assert any("id 'alpha' is used by both a property and a glossary" in p for p in probs)
    assert any("glossary 'summary' must be a single line" in p for p in probs)
    assert any("'topics' must be a non-empty list" in p for p in probs)


# ---------------------------------------------------------------------------
# The native readers and kernels of the loader against their references


def _same_content(a, b) -> bool:
    return all(getattr(a, f.name) == getattr(b, f.name) for f in dataclasses.fields(a) if f.compare)


def test_load_is_the_same_without_the_tree_reader(copy, monkeypatch):
    from topology_by_example import yaml_load

    # some files the tree reader leaves to the reference, and some it must not misread
    write(copy / "properties" / "crlf.md", "---\r\nname: X\r\n---\r\nBody\r\n")
    write(copy / "properties" / "no-front.md", "name: X\n")
    write(copy / "properties" / "sequence.md", "---\n- a\n---\n")
    write(copy / "properties" / ".hidden.md", "---\nname: Hidden\n---\n")
    write(copy / "spaces" / "stray.md", "---\nname: X\n---\n")
    write(copy / "spaces" / "pair" / "notes" / "x.md", "x")
    write(copy / "spaces" / "pair" / "results" / "note.txt", "x")
    write(copy / "spaces" / "pair" / "results" / "r.md", "---\nname: R\nstatus: lean\nlean: A.b\n---\n\n Text \u3000\n")
    native = load_content(copy)
    assert not native._front
    monkeypatch.setattr(yaml_load, "_NATIVE_TREE", None)
    reference = load_content(copy)
    assert native.problems == reference.problems and len(native.problems) >= 6
    assert _same_content(native, reference)
    assert native.spaces["pair"].results["r"].body == "Text\n"


def test_native_candidate_projection_is_the_sat_solvers(monkeypatch):
    import random

    from topology_by_example import sparse_studies

    if sparse_studies._NATIVE_PROJECTOR is None:
        pytest.skip("the extension is not built")
    rng = random.Random(20261220)
    cases = []
    for round_ in range(150):
        names = [f"p{i}" for i in range(rng.randint(1, 9))]
        var = {p: i for i, p in enumerate(names, 1)}
        clauses = [[rng.choice([1, -1]) * rng.randint(1, len(names)) for _ in range(rng.randint(1, 4))]
                   for _ in range(rng.randint(0, 14))]
        if round_ % 3 == 0:  # implications of one set of hypotheses, as a characterisation gives
            body = [-rng.randint(1, len(names)) for _ in range(rng.randint(1, 3))]
            clauses += [[*body, rng.choice([1, 1, -1]) * rng.randint(1, len(names))] for _ in range(rng.randint(3, 6))]
        pool = names + ["new", "newer"]
        properties = [rng.choice(pool) for _ in range(rng.randint(0, 5))]
        ambient = [rng.choice(pool) for _ in range(rng.choice([0, 0, 1, 2]))]
        cases.append((var, clauses, properties, ambient))

    def outcomes():
        out = []
        for var, clauses, properties, ambient in cases:
            for limit in (100000, 2):
                try:
                    out.append(sparse_studies.enumerate_candidates(
                        None, properties, ambient=ambient, theory=(var, clauses), candidate_limit=limit))
                except ValueError as exc:
                    out.append(str(exc))
        return out

    native = outcomes()
    monkeypatch.setattr(sparse_studies, "_PROJECTION_BUDGET", 0)  # the search gives up: the solver is asked
    assert outcomes() == native
    monkeypatch.setattr(sparse_studies, "_NATIVE_PROJECTOR", None)
    assert outcomes() == native
    assert any(isinstance(o, str) for o in native) and sum(len(o) > 1 for o in native if isinstance(o, list)) > 50


@dataclasses.dataclass
class _Record:
    id: str
    lean: object
    values: object
    name: str = "presentation only"
    _memo: object = None


def test_native_digest_text_is_the_references(toy, monkeypatch):
    import hashlib
    import json
    import random

    from topology_by_example import sparse_studies

    if sparse_studies._NATIVE_JSON is None:
        pytest.skip("the extension is not built")

    def reference(value):
        return json.dumps(sparse_studies._mathematical(value), sort_keys=True, separators=(",", ":"),
                          ensure_ascii=False).encode("utf-8")

    def native(value):
        return sparse_studies._NATIVE_JSON(value, sparse_studies._record_fields)

    rng = random.Random(20261220)
    strings = ["", "a", "é", "\U0001f600", 'q"uote', "back\\slash", "\n\r\t\b\f", "\x00\x01\x1f\x7f\x80", "\u2028\u2029",
               "</script>", "ключ", "a b"]

    def value(depth=0):
        kind = rng.randrange(11 if depth < 4 else 5)
        if kind == 0:
            return rng.choice(strings) + rng.choice(strings)
        if kind == 1:
            return rng.choice([0, -1, 7, 2**63 - 1, -2**63, 2**80, -10**30])
        if kind == 2:
            return rng.choice([True, False])
        if kind in (3, 4):
            return None
        if kind in (5, 6):
            return [value(depth + 1) for _ in range(rng.randint(0, 4))]
        if kind == 7:
            return tuple(value(depth + 1) for _ in range(rng.randint(0, 4)))
        if kind in (8, 9):
            return {rng.choice(strings) + str(rng.randint(0, 9)): value(depth + 1) for _ in range(rng.randint(0, 4))}
        return _Record(rng.choice(strings), value(depth + 1), value(depth + 1), "n", value(depth + 1))

    for _ in range(400):
        v = value()
        assert native(v) == reference(v), v
    # what the kernel leaves to the reference
    class Text(str):
        pass

    for odd in (1.5, {1, 2}, frozenset(), {1: "a"}, {("a",): 1}, Text("a"), "\ud800", {"\ud800": 1}, Path("a"), b"a",
                _Record, object()):
        assert native(odd) is None, odd
        assert native({"a": [odd]}) is None, odd
    deep = []
    for _ in range(100):
        deep = [deep]
    assert native(deep) is None
    # the digest of a content either way
    digest = sparse_studies.input_digest(toy)
    from topology_by_example.profile_clauses import checked_clauses
    from topology_by_example.reuse_evidence import named_facts

    numbers = {p: i for i, p in enumerate(sorted(toy.properties), 1)}
    extra = {"profile_clauses": list(checked_clauses(toy, numbers)), "named_evidence": list(named_facts(toy))}
    assert digest == hashlib.sha256(
        reference({**{k: getattr(toy, k) for k in sparse_studies._DIGESTED}, **extra})).hexdigest()
    monkeypatch.setattr(sparse_studies, "_NATIVE_JSON", None)
    assert sparse_studies.input_digest(toy) == digest
    toy.property_order.append(1.5)  # a value the kernel declines
    declined = sparse_studies.input_digest(toy)
    monkeypatch.undo()
    assert sparse_studies.input_digest(toy) == declined != digest


def test_parse_expr_errors_and_nesting():
    assert parse_expr("a") == "a"
    assert parse_expr("f(a)") == ("f", ("a",))
    assert parse_expr("f(g(a, b), h(c), d)") == ("f", (("g", ("a", "b")), ("h", ("c",)), "d"))
    for bad in ("", "f(a", "f(a,", "f(a b)", "f(a))", "a b", "f()"):
        with pytest.raises((ValueError, IndexError)):
            parse_expr(bad)


def test_space_requirements_follow_arguments_once(toy):
    from topology_by_example.content import space_requirements

    def reference(sid):
        seen, out = set(), set()

        def visit(name):
            if name in seen or name not in toy.spaces:
                return
            seen.add(name)
            out.update(toy.spaces[name].requires)
            for arg in toy.spaces[name].args:
                visit(arg)

        visit(sid)
        return tuple(sorted(out))

    toy.spaces["s110"].requires = ("b", "a")
    toy.spaces["s001"].requires = ("c", "a")
    toy.spaces["top"].requires = ("d",)
    toy.spaces["pair"].args = ("s110", "s001", "s110", "pair", "missing")  # repeated, cyclic, unknown
    for sid in [*toy.spaces, "missing"]:
        assert space_requirements(toy, sid) == reference(sid), sid
    assert space_requirements(toy, "pair") == ("a", "b", "c")
    assert space_requirements(toy, "s110") == ("a", "b")


def test_row_memo_goes_with_the_rows(toy):
    from topology_by_example.content import _row_memo

    row = evaluate(toy, parse_expr("sum(s011, s110)"))
    memo = _row_memo(toy)
    assert "sum(s011, s110)" in memo and _row_memo(toy) is memo
    toy._rows.clear()
    assert _row_memo(toy) == {} and _row_memo(toy) is not memo
    again = evaluate(toy, parse_expr("sum(s011, s110)"))
    assert again is not row and again == row


def test_slice_theorems_are_the_implications_over_the_slice(toy):
    from topology_by_example.slices import slice_theorems

    for s in toy.slices.values():
        props = set(s.properties)
        for zfc in (True, False):
            assert slice_theorems(toy, s, zfc) == [
                t for t in toy.theorems.values()
                if t.kind == "implication" and t.unconditional and t.properties() <= props and t.zfc == zfc]


# --- the grid's cells, the derived cases and the rows of examples by the Rust kernel
# (``content.NATIVE_GRID``, ``content.BATCH_ROWS``): the Python loops are the reference


def _cell_tuples(cells):
    return list(cells)


def _cells_both_ways(monkeypatch, c, ask):
    """``ask(c)`` with the kernel's cells and with the reference's (their derived cases are kept
    apart on the content, so one content serves both)."""
    out = []
    for native in (True, False):
        monkeypatch.setattr(content_mod, "NATIVE_GRID", native)
        out.append(ask(c))
    return out


@pytest.mark.skipif(not content_mod.NATIVE_GRID, reason="the extension has no row_cells")
def test_native_cells_agree_on_the_fixture(toy, monkeypatch):
    def ask(c):
        return (_cell_tuples(grid(c)), _cell_tuples(all_facts(c)),
                [_cell_tuples(facts(c, sid, (a,))) for sid in c.spaces for a in c.axioms],
                list(content_mod.derived_case_table(c, c.spaces).items()),
                [content_mod.derived_cases(c, sid, pid) for sid in c.spaces for pid in c.properties])

    native, reference = _cells_both_ways(monkeypatch, toy, ask)
    assert native == reference and len(native[0]) == len(toy.spaces) * len(toy.main_properties)


def _check_native_cells_real(real_content):
    c = dataclasses.replace(real_content)
    c.__dict__["_rows"] = real_content._rows
    sample = list(c.spaces)[::12]
    secondary = list(c.secondary_properties)

    def ask(c):
        return (_cell_tuples(grid(c, spaces=sample)),
                [_cell_tuples(facts(c, sid, _secondary=secondary)) for sid in sample],
                [_cell_tuples(facts(c, sid, ("ch",))) for sid in sample[::10]],
                list(content_mod.derived_case_table(c, sample).items()))

    with pytest.MonkeyPatch.context() as mp:
        native, reference = _cells_both_ways(mp, c, ask)
    assert native == reference
    assert native[3] and any(x.value == "independent" for x in native[0])


def _check_prefetched_rows_real(real_content):
    from topology_by_example.catalogue_recipes import solution_ids

    expressions = []
    for s in real_content.slices.values():
        if s.sparse is not None and s.sparse.manifest is not None:
            recipes = [w["recipe"] for w in s.sparse.manifest["witnesses"] if not solution_ids(w["recipe"])]
            expressions += [(parse_expr(r), ()) for r in recipes[::40]]
            expressions += [(parse_expr(x.recipe), x.axioms) for x in s.sparse.conditional_recipes[::10]]
    assert len(expressions) > 100

    content_mod._theory_table(real_content, True)
    content_mod._theory_table(real_content, False)

    def make():
        c = dataclasses.replace(real_content)
        c._combine_cache = real_content._combine_cache
        c._induced = real_content._induced
        return c

    with pytest.MonkeyPatch.context() as mp:
        mp.setattr(content_mod, "ROW_THREADS", 2)
        mp.setattr(content_mod, "_THREADED_ROWS_MIN", 8)
        (together, kept), (alone, kept_alone) = _prefetched_and_not(mp, make, expressions)
    _same_derived_rows(together[::5], alone[::5])
    assert kept == kept_alone
    compared = 0
    for x, y in zip(together, alone):
        bits = content_mod.theorem_bits([x])
        if "(" in x.subject and not x.contradictions:
            assert tuple(bits[1].theorem_ids(bits[0])) == tuple(sorted(y.derived_theorems()))
            compared += 1
    assert compared > 100


@pytest.fixture(scope="module")
def _parallel_real_content_checks(request, real_content):
    import json as _json
    import os
    import traceback as _tb

    names = {
        item.originalname
        for item in request.session.items
        if item.fspath.basename == "test_content.py"
    }
    if (
        not content_mod.NATIVE_GRID
        or not content_mod.BATCH_ROWS
        or "test_native_cells_agree_on_real_content" not in names
        or "test_prefetched_rows_agree_on_real_content" not in names
        or not hasattr(os, "fork")
        or os.environ.get("PYTEST_XDIST_WORKER")
        or (os.process_cpu_count() or 1) < 2
    ):
        return None
    # Warm immutable tables once before forking so both children share them copy-on-write.
    content_mod._theory_table(real_content, True)
    content_mod._theory_table(real_content, False)
    content_mod.prefetch_space_rows(real_content, real_content.spaces)
    tasks = [
        ("cells", lambda: _check_native_cells_real(real_content)),
        ("prefetch", lambda: _check_prefetched_rows_real(real_content)),
    ]
    children = []
    for key, fn in tasks:
        r_fd, w_fd = os.pipe()
        pid = os.fork()
        if pid == 0:
            os.close(r_fd)
            try:
                fn()
                payload = _json.dumps([True, ""]).encode("utf-8")
            except BaseException:
                payload = _json.dumps([False, _tb.format_exc()]).encode("utf-8")
            exit_child(w_fd, payload)
        os.close(w_fd)
        children.append((key, pid, r_fd))
    out: dict[str, tuple[bool, str]] = {}
    for key, pid, r_fd in children:
        parts = []
        while data := os.read(r_fd, 65536):
            parts.append(data)
        os.close(r_fd)
        _, status = os.waitpid(pid, 0)
        raw = b"".join(parts).decode("utf-8", errors="replace")
        try:
            ok, err = _json.loads(raw)
            out[key] = (ok, err)
        except Exception:
            out[key] = (False, raw or f"worker exited with status {status}")
    return out


@pytest.mark.integration
@pytest.mark.skipif(not content_mod.NATIVE_GRID, reason="the extension has no row_cells")
def test_native_cells_agree_on_real_content(real_content, _parallel_real_content_checks):
    if _parallel_real_content_checks is not None:
        ok, err = _parallel_real_content_checks["cells"]
        if not ok:
            raise AssertionError(err)
        return
    _check_native_cells_real(real_content)


@pytest.mark.skipif(not hasattr(_query, "fact_closure"), reason="the extension has no fact_closure")
def test_fact_closure_follows_the_premises(toy):
    cells = grid(toy) + all_facts(toy)
    cell = {(x.space, x.property): x for x in cells}
    secondary = set(toy.secondary_properties)
    # the reference: Site._compute_facts
    shown, todo = set(), list(cells)
    while todo:
        d = todo.pop().derivation
        if d is None or d.theorem is None:
            continue
        for premise in d.premises:
            if premise[1] in secondary and premise[:2] not in shown and premise[:2] in cell:
                shown.add(premise[:2])
                todo.append(cell[premise[:2]])
    found: set = set()
    _query.fact_closure(list(cells), found, cell, secondary)
    assert found == shown


@pytest.mark.skipif(not hasattr(_query, "compute_facts"), reason="the extension has no compute_facts")
def test_compute_facts_checks_premise_shape():
    from types import SimpleNamespace

    derivation = SimpleNamespace(theorem="example", premises=(("space",),))
    with pytest.raises(IndexError):
        _query.compute_facts([], [SimpleNamespace(derivation=derivation)], {}, [], set(), [])


def _prefetched_and_not(monkeypatch, make, expressions):
    """The rows of the expressions (each with its axioms), derived together and one by one, and
    the keys of the rows each way kept."""
    out = []
    for batch in (True, False):
        monkeypatch.setattr(content_mod, "BATCH_ROWS", batch)
        c = make()
        content_mod.prefetch_rows(c, expressions)
        kept = sum(content_mod._expression_key(k) for k in c._rows)
        assert bool(kept) == batch
        rows = []
        for e, axioms in expressions:
            try:
                rows.append(evaluate(c, e, axioms))
            except (KeyError, ValueError) as exc:
                rows.append(repr(exc))
        out.append((rows, [k for k in c._rows if content_mod._expression_key(k)]))
    return out


def _same_derived_rows(a, b):
    assert len(a) == len(b)
    for x, y in zip(a, b):
        if isinstance(x, str) or isinstance(y, str):
            assert x == y
            continue
        assert (x.subject, x.contradictions) == (y.subject, y.contradictions)
        assert list(x.derivations.items()) == list(y.derivations.items())


@pytest.mark.skipif(not content_mod.BATCH_ROWS, reason="the extension has no derive_rows")
def test_prefetched_rows_agree_on_the_fixture(monkeypatch):
    spaces = list(load_content(FIXTURE).spaces)
    expressions = [(("sum", (a, b)), ()) for a in spaces for b in spaces[:3]]
    expressions += [(("sum", (a, ("sum", (a, b)))), ()) for a in spaces[:3] for b in spaces[:2]]
    expressions += [(("sum", (spaces[0], "no-such-space")), ()), (("no-such-operator", (spaces[0],)), ())]
    (together, kept), (alone, kept_alone) = _prefetched_and_not(monkeypatch, lambda: load_content(FIXTURE), expressions)
    _same_derived_rows(together, alone)
    assert kept == kept_alone and any(not isinstance(row, str) and row.derivations for row in together)


@pytest.mark.skipif(not content_mod.ROW_FACTS, reason="the extension's derive_rows takes no facts")
def test_prefetched_space_rows_agree_on_the_fixture(monkeypatch):
    """The rows of the spaces derived together (each from its own values and the rows of its
    arguments) are those ``space_row`` derives one by one."""
    rows = []
    for batch in (True, False):
        monkeypatch.setattr(content_mod, "ROW_FACTS", batch)
        c = load_content(FIXTURE)
        before = len(c._rows)
        content_mod.prefetch_space_rows(c, [*c.spaces, "no-such-space"])
        assert (len(c._rows) - before >= len(c.spaces)) == batch
        rows.append([space_row(c, sid) for sid in c.spaces])
    _same_derived_rows(*rows)
    assert any(row.derivations for row in rows[0]) and any(c.spaces[sid].args for sid in c.spaces)


@pytest.mark.integration
@pytest.mark.skipif(not content_mod.BATCH_ROWS, reason="the extension has no derive_rows")
def test_prefetched_rows_agree_on_real_content(real_content, _parallel_real_content_checks):
    if _parallel_real_content_checks is not None:
        ok, err = _parallel_real_content_checks["prefetch"]
        if not ok:
            raise AssertionError(err)
        return
    _check_prefetched_rows_real(real_content)


def _exchange_theorem(copy, extra=""):
    write(copy / "theorems" / "sum-one-sided.md", f"""---
name: One-sided law
kind: transfer
operator: sum
clauses:
  - [~arg1.alpha, ~arg2.beta, result.gamma]
  - [~arg1.beta, ~arg2.beta, result.beta]
exchange: true
status: proved
{extra}---
## Statement

Toy.
""")


def test_exchange_adds_the_clauses_with_the_arguments_exchanged(copy):
    write(copy / "operators" / "sum.md",
          '---\nname: Disjoint sum\narity: 2\nlean: "{arg1} ⊕ {arg2}"\nexchange: "⟨Homeomorph.sumComm _ _⟩"\n---\nToy sum.\n')
    for pid in ("beta", "gamma"):
        path = copy / "properties" / f"{pid}.md"
        if "lean_invariant" not in path.read_text(encoding="utf-8"):
            write(path, path.read_text(encoding="utf-8").replace("---\n", "---\nlean_invariant: Toy.invariant\n", 1))
    _exchange_theorem(copy)
    c = load_content(copy)
    t = c.theorems["sum-one-sided"]
    assert len(t.stated_clauses) == 2
    # the second clause is its own exchange
    assert [frozenset(cl) for cl in t.clauses[2:]] == [
        frozenset({("arg2", "alpha", False), ("arg1", "beta", False), ("result", "gamma", True)})]
    assert not [p for p in validate_content(c) if "exchange" in p]


def test_exchange_keeps_the_side_conditions_of_each_order_apart(copy):
    _exchange_theorem(copy, "conditions: [arg1.nonempty]\n")
    t = load_content(copy).theorems["sum-one-sided"]
    assert t.conditions == () and t.stated_conditions == (("arg1", "nonempty"),)
    first, exchanged = t.clauses[0], t.clauses[2]
    assert ("arg1", "empty-space-property", True) in first
    assert ("arg2", "empty-space-property", False) not in exchanged
    assert ("arg2", "empty-space-property", True) in exchanged
    assert ("arg1", "empty-space-property", True) not in exchanged


def test_exchange_needs_a_symmetric_construction_and_an_invariant_result(copy):
    _exchange_theorem(copy)
    problems = "\n".join(validate_content(load_content(copy)))
    assert "'exchange' needs sum to be the same for either order" in problems


def test_exchange_does_not_go_with_a_rule(copy):
    path = copy / "theorems" / "sum-alpha.md"
    write(path, path.read_text(encoding="utf-8").replace("status: proved", "exchange: true\nstatus: proved"))
    assert any("'exchange' goes with 'clauses'" in p for p in validate_content(load_content(copy)))
