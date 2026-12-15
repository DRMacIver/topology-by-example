"""Tests of the minimal-unresolved-combination enumeration (topology_by_example.frontier).

Synthetic toy content only (written into tmp_path), plus the synthetic π-Base and book layers
under tests/fixtures; the last test runs a small analysis on the real data and checks invariants.
"""

import json
from pathlib import Path

import pytest

from topology_by_example import frontier as F
from topology_by_example.content import evaluate, load_content
from topology_by_example.merged import merged_view
from topology_by_example.pibase import load_pibase
from topology_by_example.sources import load_source

FIXTURES = Path(__file__).parent / "fixtures"
PROVED = {"min_status": "proved", "jobs": 1}


# ---------------------------------------------------------------------------
# A toy content builder


def write(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def prop(root: Path, pid: str, role: str = "main", cross: str = "") -> None:
    write(root / "properties" / f"{pid}.md",
          f"---\nname: {pid.title()}\nrole: {role}\nlean: \"Toy{pid.title()} X\"\n{cross}"
          f"forms: {{adjective: {pid}, predicate: is {pid}, negation: is not {pid}, plural: are {pid}, "
          f"plural_negation: are not {pid}}}\n---\nToy property {pid}.\n")


def space(root: Path, sid: str, values: dict, extra: str = "", construction: str = "base") -> None:
    write(root / "spaces" / sid / "index.md",
          f"---\nname: {sid}\nconstruction: {construction}\nlean: null\n{extra}---\nToy space {sid}.\n")
    for pid, v in values.items():
        if v == "unknown":
            write(root / "spaces" / sid / f"{pid}.md", "---\nvalue: unknown\n---\nOpen.\n")
        elif v == "independent":
            write(root / "spaces" / sid / f"{pid}.md",
                  "---\nvalue: independent\ncases:\n  - {axioms: [toy-axiom], value: true, status: proved}\n"
                  "  - {axioms: [~toy-axiom], value: false, status: proved}\n---\nIndependent.\n")
        else:
            write(root / "spaces" / sid / f"{pid}.md",
                  f"---\nvalue: {'true' if v else 'false'}\nstatus: proved\n---\nToy value.\n")


def implication(root: Path, tid: str, hyps: str, concl: str, extra: str = "") -> None:
    write(root / "theorems" / f"{tid}.md",
          f"---\nname: {tid}\nkind: implication\nhypotheses: [{hyps}]\nconclusion: {concl}\n{extra}"
          "status: proved\n---\nToy.\n")


def operator(root: Path, oid: str, arity: int = 2) -> None:
    write(root / "operators" / f"{oid}.md", f"---\nname: {oid}\narity: {arity}\nlean: null\n---\nToy operator.\n")


def transfer(root: Path, oid: str, pid: str, conditions: str = "") -> None:
    write(root / "theorems" / f"{oid}-{pid}.md",
          f"---\nname: {oid} {pid}\nkind: transfer\noperator: {oid}\nrule: iff-all\nproperty: {pid}\n"
          f"{conditions}status: proved\n---\nToy.\n")


NONEMPTY = ("- {id: nonempty, lean: Nonempty X, forms: {adjective: nonempty, predicate: is nonempty, "
            "negation: is empty, plural: are nonempty, plural_negation: are empty}}\n")


def two_property_content(root: Path) -> Path:
    """Properties a, b; spaces x (a, not b) and y (not a, b)."""
    for p in ("a", "b"):
        prop(root, p)
    space(root, "x", {"a": True, "b": False})
    space(root, "y", {"a": False, "b": True})
    return root


def found(an: F.Analysis) -> set[frozenset]:
    return {frozenset(x.literals) for x in an.combinations}


def combo(*lits: str) -> frozenset:
    return frozenset((x.lstrip("~"), not x.startswith("~")) for x in lits)


# ---------------------------------------------------------------------------
# The definition


def test_missing_theorem_and_missing_example(tmp_path):
    for p in ("a", "b"):
        prop(tmp_path, p)
    space(tmp_path, "x", {"a": True, "b": True})
    space(tmp_path, "y", {"a": False, "b": False})
    an = F.analyse(load_content(tmp_path), F.Options(**PROVED))
    # each of a, not a, b, not b is witnessed; the mixed pairs are not, and nothing rules them out
    assert found(an) == {combo("a", "~b"), combo("~a", "b")}
    # a missing theorem: a => b settles "a, not b"
    implication(tmp_path, "a-implies-b", "a", "b")
    an = F.analyse(load_content(tmp_path), F.Options(**PROVED))
    assert found(an) == {combo("~a", "b")}
    # a missing example settles the other
    space(tmp_path, "z", {"a": False, "b": True})
    an = F.analyse(load_content(tmp_path), F.Options(**PROVED))
    assert found(an) == set()


def test_constructed_witness(tmp_path):
    """"Not a, not b" is witnessed only by the sum of x and y."""
    two_property_content(tmp_path)
    operator(tmp_path, "sum")
    for p in ("a", "b"):
        transfer(tmp_path, "sum", p)
    c = load_content(tmp_path)
    flat = F.analyse(c, F.Options(max_depth=0, **PROVED))
    assert found(flat) == {combo("a", "b"), combo("~a", "~b")}
    an = F.analyse(load_content(tmp_path), F.Options(max_depth=2, **PROVED))
    assert found(an) == {combo("a", "b")}
    assert an.closure.fixpoint
    # the witness is shown as a smallest expression, and evaluates to the row it is credited with
    rows = {(w.pos, w.neg): w.node.text for w in an.rows}
    neg_both = next(t for (pos, neg), t in rows.items() if pos == 0 and neg == 0b11)
    assert neg_both in ("sum(x, y)", "sum(y, x)")
    e = F.Search.build(an.properties, an.rows).first_witness([1, 3]).node.expr
    row = evaluate(load_content(tmp_path), e, ())
    assert (row.get("a"), row.get("b")) == (False, False)


def test_side_conditions_pass_through_constructions(tmp_path):
    """A product transfers a and b only for nonempty factors: without recorded nonemptiness the
    product of x and y has no values; with it, it witnesses "not a, not b"."""
    two_property_content(tmp_path)
    write(tmp_path / "conditions.yaml", NONEMPTY)
    operator(tmp_path, "product")
    for p in ("a", "b"):
        transfer(tmp_path, "product", p, "conditions: [arg1.nonempty, arg2.nonempty]\n")
    an = F.analyse(load_content(tmp_path), F.Options(max_depth=2, **PROVED))
    assert combo("~a", "~b") in found(an)
    nonempty = "conditions:\n  - {condition: nonempty, status: proved}\n"
    space(tmp_path, "x", {"a": True, "b": False}, nonempty)
    space(tmp_path, "y", {"a": False, "b": True}, nonempty)
    an = F.analyse(load_content(tmp_path), F.Options(max_depth=2, **PROVED))
    assert found(an) == {combo("a", "b")}


def test_independent_cell_witnesses_under_its_axiom(tmp_path):
    two_property_content(tmp_path)
    space(tmp_path, "z", {"a": "independent", "b": True})
    an = F.analyse(load_content(tmp_path), F.Options(**PROVED))
    (ab,) = [x for x in an.combinations if frozenset(x.literals) == combo("a", "b")]
    assert ab.axiom_witnesses == [("toy-axiom", "z")]
    assert ab.category == "under-axiom"
    # assuming the axiom, the independent value counts and the combination is witnessed
    an = F.analyse(load_content(tmp_path), F.Options(assume=("toy-axiom",), **PROVED))
    assert combo("a", "b") not in found(an)


def test_unknown_values_do_not_witness(tmp_path):
    two_property_content(tmp_path)
    space(tmp_path, "z", {"a": True, "b": "unknown"})
    an = F.analyse(load_content(tmp_path), F.Options(**PROVED))
    assert combo("a", "b") in found(an)
    (ab,) = [x for x in an.combinations if frozenset(x.literals) == combo("a", "b")]
    assert {"cell": "z/b", "problem": None} in ab.problems
    assert ab.category != "problem"  # an unexplained open cell is not a recorded problem


def test_status_threshold(tmp_path):
    """Values proved but not Lean-verified do not count by default: nothing is witnessed."""
    two_property_content(tmp_path)
    an = F.analyse(load_content(tmp_path), F.Options(jobs=1))
    assert found(an) == {combo("a"), combo("~a"), combo("b"), combo("~b")}


def test_non_horn_theory(tmp_path):
    """Four implications x & ±b => ±c rule out x only by a case split on b, which unit propagation
    misses and the SAT solver finds; "b or c" (not b => c) has two positive literals."""
    for p in ("x", "b", "c"):
        prop(tmp_path, p)
    implication(tmp_path, "t1", "x, ~b", "c")
    implication(tmp_path, "t2", "x, ~b", "~c")
    implication(tmp_path, "t3", "x, b", "c")
    implication(tmp_path, "t4", "x, b", "~c")
    implication(tmp_path, "t5", "~b", "c")
    space(tmp_path, "s1", {"x": False, "b": True, "c": True})
    space(tmp_path, "s2", {"x": False, "b": False, "c": True})
    c = load_content(tmp_path)
    th = F.Theory(c, "proved")
    assert not th.consistent([("x", True)])
    assert not th.consistent([("b", False), ("c", False)])
    assert th.consistent([("b", True), ("c", False)])
    assert th.entails([("b", False)], [("c", True)])
    assert th.entails_some([("b", False)], [[("c", True)], [("x", True)]])
    assert not th.entails_some([("b", True)], [[("c", False)]])
    an = F.analyse(c, F.Options(**PROVED))
    # x is not witnessed but impossible; "not c" is consistent (with b) and unwitnessed
    assert found(an) == {combo("~c")}
    assert an.candidates == 2


def test_minimality_and_size_bound(tmp_path):
    for p in ("a", "b", "c"):
        prop(tmp_path, p)
    space(tmp_path, "x", {"a": True, "b": True, "c": True})
    space(tmp_path, "y", {"a": False, "b": False, "c": False})
    space(tmp_path, "z", {"a": True, "b": False, "c": True})
    space(tmp_path, "w", {"a": False, "b": True, "c": False})
    an = F.analyse(load_content(tmp_path), F.Options(**PROVED))
    got = found(an)
    # a & ~c is unwitnessed and minimal; no superset of it is reported
    assert combo("a", "~c") in got
    assert not any(combo("a", "~c") < g for g in got)
    for g in got:  # every proper sub-combination is witnessed, the combination is not
        s = F.Search.build(an.properties, an.rows)
        idx = [F._lit_index(an.properties.index(p), v) for p, v in g]
        assert not s.witnesses(idx)
        assert all(s.witnesses([y for y in idx if y != d]) for d in idx)
    assert {x.size for x in an.combinations} == {2}
    small = F.analyse(load_content(tmp_path), F.Options(max_size=1, **PROVED))
    assert found(small) == set()


def test_determinism(tmp_path):
    two_property_content(tmp_path)
    space(tmp_path, "z", {"a": "independent", "b": True})
    outs = []
    for _ in range(2):
        c = load_content(tmp_path)
        obj = F.to_json_obj(c, F.analyse(c, F.Options(**PROVED)))
        del obj["summary"]["timings"]
        closure = obj["summary"]["closure"]
        # Per-level timings also vary with load; retain the deterministic counts.
        closure["levels_evaluated_added_seconds"] = [
            (evaluated, added)
            for evaluated, added, _seconds in closure["levels_evaluated_added_seconds"]
        ]
        outs.append(json.dumps(obj, sort_keys=True))
    assert outs[0] == outs[1]


def test_parallel_closure_matches_sequential(tmp_path, monkeypatch):
    two_property_content(tmp_path)
    prop(tmp_path, "c")
    space(tmp_path, "z", {"a": True, "b": True, "c": False})
    operator(tmp_path, "sum")
    for p in ("a", "b", "c"):
        transfer(tmp_path, "sum", p)
    c = load_content(tmp_path)
    seq = F.closure(c, "proved", max_depth=2, jobs=1)
    monkeypatch.setattr(F, "PARALLEL_THRESHOLD", 1)
    par = F.closure(load_content(tmp_path), "proved", max_depth=2, jobs=2)
    assert [(n.bits, n.text) for n in seq.nodes] == [(n.bits, n.text) for n in par.nodes]




def test_worker_contradiction_disagreement_is_reported(tmp_path, monkeypatch):
    """A worker's None is a contradiction report, not an abstention from fast evaluation."""
    import multiprocessing
    from types import SimpleNamespace

    two_property_content(tmp_path)
    operator(tmp_path, "sum")
    for p in ("a", "b"):
        transfer(tmp_path, "sum", p)

    class ContradictoryPool:
        def map(self, _fn, exprs, chunksize):
            return [None for _ in exprs]

        def terminate(self):
            pass

    monkeypatch.setattr(F, "PARALLEL_THRESHOLD", 1)
    monkeypatch.setattr(multiprocessing, "get_context",
                        lambda _: SimpleNamespace(Pool=lambda *args, **kwargs: ContradictoryPool()))
    with pytest.raises(RuntimeError, match="worker and main process disagree"):
        F.closure(load_content(tmp_path), "proved", max_depth=1, jobs=2)

@pytest.mark.parametrize("min_status", ["proved", "lean"])
def test_candidate_evaluation_preserves_full_closure(tmp_path, monkeypatch, min_status):
    """Screening must preserve witnesses, diagnostics and counters, including fallback cases."""
    two_property_content(tmp_path)
    prop(tmp_path, "c")
    space(tmp_path, "z", {"a": True, "b": True, "c": False})
    write(tmp_path / "conditions.yaml", NONEMPTY)
    space(tmp_path, "x", {"a": True, "b": False},
          "conditions:\n  - {condition: nonempty, status: proved}\n")
    for op in ("sum", "product"):
        operator(tmp_path, op)
        for p in ("a", "b", "c"):
            transfer(tmp_path, op, p, "conditions: [arg1.nonempty, arg2.nonempty]\n"
                     if op == "product" else "")
    # This affects construction results without contradicting the initial rows.
    implication(tmp_path, "negative-pair-implies-c", "~a, ~b", "c")
    opts = F.Options(max_size=3, max_depth=3, min_status=min_status)

    def snapshot():
        c = load_content(tmp_path)
        an = F.analyse(c, opts)
        obj = F.to_json_obj(c, an)
        del obj["summary"]["timings"]
        levels = obj["summary"]["closure"]["levels_evaluated_added_seconds"]
        obj["summary"]["closure"]["levels_evaluated_added_seconds"] = [x[:2] for x in levels]
        return obj, [(n.expr, n.row) for n in an.closure.witnesses]

    fast = snapshot()
    monkeypatch.setattr(F._CandidateEvaluator, "apply", lambda *_: None)
    assert snapshot() == fast


def test_candidate_evaluation_conditions_and_conflicts(tmp_path, monkeypatch):
    """The compiled transfer direction may be unconditional even when its converse is not."""
    two_property_content(tmp_path)
    operator(tmp_path, "product")
    write(tmp_path / "conditions.yaml", NONEMPTY)
    transfer(tmp_path, "product", "a", "conditions: [arg1.nonempty, arg2.nonempty]\n")
    c = load_content(tmp_path)
    c.theorems["product-a"].forward_lean = "instance"
    bits = F._Bits(c)
    candidate = F._CandidateEvaluator(c, (), "proved", bits)
    nodes = {sid: F.Node(sid, evaluate(c, sid), 0, 1, 0) for sid in c.spaces}
    for args in ([nodes["x"], nodes["x"]], [nodes["x"], nodes["y"]]):
        row = F._apply(c, "product", args, ())
        assert candidate.apply("product", args) == bits.of(c, row.subject, row, "proved")
    assert F._apply(c, "product", [nodes["x"], nodes["x"]], ()).get("a") is True
    assert F._apply(c, "product", [nodes["x"], nodes["y"]], ()).get("a") is None

    with monkeypatch.context() as patch:
        patch.setitem(F.CONDITION_TRANSFERS, ("nonempty", "product"), "unsupported")
        assert candidate.apply("product", [nodes["x"], nodes["x"]]) is None

    # A contradictory pair of result clauses must retain the original diagnostic text.
    from dataclasses import replace

    c.theorems["product-not-a"] = replace(c.theorems["product-a"], id="product-not-a",
                                         conditions=(), clauses=((("result", "a", False),),))
    candidate = F._CandidateEvaluator(c, (), "proved", bits)
    args = [nodes["x"], nodes["x"]]
    assert candidate.apply("product", args) is None
    assert F._apply(c, "product", args, ()).contradictions

def test_wording(tmp_path):
    two_property_content(tmp_path)
    c = load_content(tmp_path)
    lits = [("a", True), ("b", False)]
    assert F.clause_text(c, lits) == "¬a ∨ b"
    assert F.reading(c, lits) == "no space is a but not b?"
    assert F.reading(c, [("a", True), ("b", True)]) == "no space is a and b?"
    assert F.reading(c, [("a", False), ("b", False)]) == "every space is a or b?"


def test_properties_option(tmp_path):
    for p in ("a", "b"):
        prop(tmp_path, p)
    prop(tmp_path, "s", role="secondary")
    space(tmp_path, "x", {"a": True, "b": True, "s": True})
    space(tmp_path, "y", {"a": False, "b": False, "s": False})
    c = load_content(tmp_path)
    assert F.analysed_properties(c, F.Options()) == ["a", "b"]
    an = F.analyse(c, F.Options(also=("s",), **PROVED))
    assert combo("a", "~s") in found(an)
    an = F.analyse(c, F.Options(properties=("a",), **PROVED))
    assert found(an) == set()
    with pytest.raises(ValueError):
        F.analysed_properties(c, F.Options(properties=("nope",)))


# ---------------------------------------------------------------------------
# Annotations against the synthetic π-Base and book layers


def annotated_content(root: Path) -> Path:
    """w, s, v, m mapped to the toy π-Base's P1 (wobbly), P2 (sticky), P3 (very sticky), P4
    (smooth); w, s, v also to the toy book's properties (m has no book property)."""
    prop(root, "w", cross="cross_ids: {pi-base: P000001, steen-seebach: wobbly}\n")
    prop(root, "s", cross="cross_ids: {pi-base: P000002, steen-seebach: sticky}\n")
    prop(root, "v", cross="cross_ids: {pi-base: P000003, steen-seebach: very-sticky}\n")
    prop(root, "m", cross="cross_ids: {pi-base: P000004}\n")
    space(root, "p", {"w": True, "s": True, "v": True, "m": "unknown"},
          "cross_ids: {pi-base: S000001, steen-seebach: [1]}\n")
    space(root, "q", {"w": False, "s": False, "v": False, "m": False})
    space(root, "r", {"w": False, "s": True, "v": False, "m": True})
    return root


def toy_sources() -> F.Sources:
    book = load_source(FIXTURES / "toy")
    return F.Sources(
        pibase=load_pibase(FIXTURES / "pibase"),
        book={(m.space, m.property): m for m in merged_view(book)},
        book_names={s.number: s.name for s in book.spaces},
        book_to_pibase={2: ("S000002",)},
    )


def by_combo(an: F.Analysis) -> dict:
    return {frozenset(x.literals): x for x in an.combinations}


def test_source_annotations(tmp_path):
    c = load_content(annotated_content(tmp_path))
    an = F.analyse(c, F.Options(**PROVED), toy_sources())
    got = by_combo(an)
    # pi-Base's T1 (very sticky => sticky) refutes "v, not s": a theorem to import
    x = got[combo("v", "~s")]
    assert x.pibase["refuted"]["theorems"] == ["T000001"]
    assert x.pibase["refuted"]["not_imported"] == ["T000001"]
    assert x.category == "pibase-theorem"
    assert an.theorems_ranked[0]["theorem"] == "T000001" and an.theorems_ranked[0]["settles_alone"] >= 1
    # pi-Base's S1 (ours: p) has "w, m" (m deduced by T2); our row of p leaves m open
    x = got[combo("w", "m")]
    assert [(w["space"], w["ours"]) for w in x.pibase["witnesses"]] == [("S000001", "p")]
    assert x.pibase["witnesses"][0]["gaps"] == ["m: unknown here"]
    assert x.book == {"comparable": False, "missing": ["m"]}
    assert x.category == "ours-in-source"
    # the book's example 3 has "w, not s"; not one of ours
    x = got[combo("w", "~s")]
    assert [(w["number"], w["ours"]) for w in x.book["witnesses"]] == [(3, None)]
    assert x.category == "source-space"
    # pi-Base's S2 (not ours) has "s, not m"; the crosswalk maps book example 2 to it, so it is basic
    x = got[combo("s", "~m")]
    assert [w["space"] for w in x.pibase["witnesses"]] == ["S000002"]
    unit = next(u for u in an.candidates_ranked if u["unit"] == "pi-base:S000002")
    assert unit["book"] == [2] and unit["basic"]
    assert {u["unit"] for u in an.cover} >= {"pi-base:S000002", "book:3"}
    # nothing knows about "not w, v" (book example 2 is in conflict on very sticky): the residue
    x = got[combo("~w", "v")]
    assert x.category == "residue" and not x.pibase["witnesses"] and not x.book["witnesses"]
    assert not x.pibase["refuted"]
    # every output format renders
    assert "Residue" in F.to_text(c, an)
    assert F.to_csv(c, an).count("\n") == len(an.combinations) + 1
    json.dumps(F.to_json_obj(c, an), ensure_ascii=False)


def test_problem_annotations(tmp_path):
    annotated_content(tmp_path)
    write(tmp_path / "problems" / "toy-problem.md",
          "---\nname: Toy problem\norigin: here\nstatus: open\nproperties: [w, v, m]\n"
          "combinations: [[~w, v, ~m]]\n---\n## Statement\n\nToy.\n")
    c = load_content(tmp_path)
    an = F.analyse(c, F.Options(**PROVED), toy_sources())
    x = by_combo(an)[combo("~w", "v")]
    assert x.problems == [{"problem": "toy-problem", "relation": "answer-witnesses",
                           "combinations": [["~w", "v", "~m"]]}]
    assert x.category == "problem"


def test_not_comparable_without_cross_ids(tmp_path):
    two_property_content(tmp_path)
    c = load_content(tmp_path)
    an = F.analyse(c, F.Options(**PROVED), toy_sources())
    assert an.not_comparable_pibase == ["a", "b"]
    assert all(x.pibase == {"comparable": False, "missing": [p for p, _ in x.literals]} for x in an.combinations)


# ---------------------------------------------------------------------------
# Real data: invariants only


@pytest.mark.integration
def test_real_data_invariants():
    from topology_by_example.content import CONTENT_DIR

    c = load_content(CONTENT_DIR)
    # These invariants concern the unconditional closure and its minimal gaps.
    # Conditional witness annotations have separate synthetic coverage above.
    # The base spaces alone (no constructions) and pairs of literals: enough for the gaps and the
    # sampled rows below to be non-trivial, in seconds. The closure under operators is tested on synthetic content.
    opts = F.Options(max_size=2, max_depth=0, jobs=1, axiom_witnesses=False)
    an = F.analyse(c, opts)
    assert an.combinations
    props = an.properties
    th = F.Theory(c, opts.min_status)
    search = F.Search.build(props, an.rows)
    assert an.combinations == sorted(an.combinations, key=lambda x: x.size)
    for x in an.combinations:
        assert th.consistent(x.literals)
        idx = [F._lit_index(props.index(p), v) for p, v in x.literals]
        assert not search.witnesses(idx)
        assert all(search.witnesses([y for y in idx if y != d]) for d in idx)
    # the memoised construction agrees with content.evaluate on a sample of witnesses
    for w in an.rows[:: max(1, len(an.rows) // 15)]:
        row = evaluate(c, w.node.expr, ())
        for i, p in enumerate(props):
            d = row.derivations.get(p)
            v = d.value if d is not None and F._good(d.status, opts.min_status) else None
            assert v == (True if w.pos >> i & 1 else False if w.neg >> i & 1 else None), (w.node.text, p)


def _eager_candidates(ops, sym, frontier, older):
    """The former candidate enumeration, retained as an ordering oracle."""
    candidates = []
    for op in ops:
        if op.arity == 1:
            candidates.extend((op.id, (a,)) for a in frontier)
        elif sym[op.id]:
            for i, a in enumerate(frontier):
                candidates.extend((op.id, (a, b)) for b in older + frontier[i:])
        else:
            for a in frontier:
                candidates.extend((op.id, (a, b)) for b in older + frontier)
                candidates.extend((op.id, (b, a)) for b in older)
    candidates.sort(key=lambda x: (1 + sum(a.size for a in x[1]),
                                   F.expr_str((x[0], tuple(a.expr for a in x[1])))))
    return iter(candidates), len(candidates)


@pytest.mark.parametrize("frontier_size,older_size", [(0, 0), (0, 3), (1, 0), (9, 5)])
def test_streamed_candidates_match_eager_order(frontier_size, older_size):
    from types import SimpleNamespace

    # Include prefixes and nested expressions to exercise delimiter-sensitive sorting.
    expressions = ["a", "a-a", "aa", ("a", ("a",)), ("z", ("aa", "a")),
                   "b", ("z", ("a", "aa")), "z", "za", "c", "ca", "d", "e", "f"]
    nodes = [F.Node(e, None, i % 2, 1 + i % 3, 1 << i) for i, e in enumerate(expressions)]
    frontier = nodes[:frontier_size]
    older = nodes[frontier_size:frontier_size + older_size]
    ops = [SimpleNamespace(id="unary", arity=1), SimpleNamespace(id="symmetric", arity=2),
           SimpleNamespace(id="ordered", arity=2)]
    sym = {"symmetric": True, "ordered": False}
    actual, count = F._ordered_candidates(ops, sym, frontier, older)
    expected, expected_count = _eager_candidates(ops, sym, frontier, older)
    assert count == expected_count
    assert list(actual) == list(expected)


def test_streamed_candidates_start_without_rendering_all_pairs(monkeypatch):
    from types import SimpleNamespace

    nodes = [F.Node(f"space-{i}", None, 1, 1, i) for i in range(500)]
    rendered = 0
    original = F.expr_str

    def counted(expr):
        nonlocal rendered
        rendered += 1
        return original(expr)

    monkeypatch.setattr(F, "expr_str", counted)
    candidates, count = F._ordered_candidates(
        [SimpleNamespace(id="sum", arity=2)], {"sum": True}, nodes, [])
    assert count == 125250
    next(candidates)
    assert rendered < 5 * len(nodes)


def test_streaming_preserves_closure_witnesses_and_counters(tmp_path, monkeypatch):
    two_property_content(tmp_path)
    prop(tmp_path, "c")
    space(tmp_path, "z", {"a": True, "b": True, "c": False})
    operator(tmp_path, "sum")
    for p in ("a", "b", "c"):
        transfer(tmp_path, "sum", p)
    streamed = F.closure(load_content(tmp_path), "proved", max_depth=3)
    monkeypatch.setattr(F, "_ordered_candidates", _eager_candidates)
    eager = F.closure(load_content(tmp_path), "proved", max_depth=3)
    assert [(n.text, n.bits, n.row) for n in streamed.witnesses] == [
        (n.text, n.bits, n.row) for n in eager.witnesses]
    for attr in ("levels", "fixpoint", "capped", "evaluations", "dominated", "contradictions"):
        assert getattr(streamed, attr) == getattr(eager, attr)
