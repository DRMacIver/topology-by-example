"""Check the two elimination steps on small, independently controlled theories."""

from types import SimpleNamespace

import pytest
from pysat.solvers import Solver

from topology_by_example import profile_clauses as clauses
from topology_by_example.profile_dag import TheoryCNF


def test_combine_only_complementary_guards(monkeypatch):
    def consequences(_, assumptions):
        return set(assumptions) | ({"~b"} if "a" in assumptions else set())

    monkeypatch.setattr(clauses, "axiom_closure", consequences)
    theory = TheoryCNF(("p", "q", "r"), dict(p=1, q=2, r=3), (), {
        ("a",): ((1,),), ("~a",): ((-1, 2),), ("~b",): ((-3,),), ("b",): ((3,),),
        ("a", "b"): ((-2,),),
    })
    # p or (not p or q) is a tautology. Only the ~b route is informative.
    assert list(clauses.by_cases(None, theory, "a")) == [(-1, 2, -3)]


def test_operator_input_is_a_query_not_an_assumption(monkeypatch):
    monkeypatch.setattr(clauses, "_INPUTS", "op p\nop ~p")
    op = SimpleNamespace(lean="F X", arity=1, stub=False)
    transfer = SimpleNamespace(kind="transfer", status="lean", axioms=(), operator="op",
                               rule=None, conditions=(),
                               clauses=((("arg1", "p", False), ("result", "q", True)),))
    c = SimpleNamespace(operators={"op": op}, theorems={"transfer": transfer})
    theory = TheoryCNF(("p", "q"), dict(p=1, q=2), ((-2,),), {})
    assert list(clauses.operator_exclusions(c, theory)) == [(-1,)]
    assert not list(clauses.operator_exclusions(c, TheoryCNF(theory.all_props, theory.var, (), {})))
    op.stub = True
    with pytest.raises(ValueError, match="formal unary operator"):
        list(clauses.operator_exclusions(c, theory))


def test_removing_redundant_clauses_preserves_models():
    raw = ((-1, 2), (-2, 3), (-1, 3), (-1, 2), (2, -2), (-2, 3, 1))
    short = clauses.irredundant_prefix(raw)
    assert len(short) < len(raw)
    with Solver(bootstrap_with=raw) as orig, Solver(bootstrap_with=short) as new:
        assert {tuple(m) for m in orig.enum_models()} == {tuple(m) for m in new.enum_models()}


def test_auxiliary_purity_is_recomputed_under_each_guard():
    # Use the general projected counter above the small enumeration threshold.
    # In the base x is pure. Setting x first would make y pure as well.
    # Under a, however, not x forces not y, so both p0 and p1 are required.
    proj = tuple(f"p{i}" for i in range(36))
    props = proj + ("x", "y")
    th = TheoryCNF(props, {p: i for i, p in enumerate(props, 1)},
                   ((37, -38), (38, 1)), {("a",): ((-37,), (38, 2))})
    assert th.count_all_conditional_union(proj)[0] == 2**34


def test_operator_can_use_checked_output_constraint(monkeypatch):
    from topology_by_example.profile_dag import extract_theory_cnf

    # If p holds at the input, q holds at the output. Exclude p only when
    # the independently checked clause rules out q.
    monkeypatch.setattr(clauses, "_INPUTS", "op p\nop ~p")
    op = SimpleNamespace(lean="F X", arity=1, stub=False)
    transfer = SimpleNamespace(kind="transfer", status="lean", axioms=(), operator="op",
                               rule=None, conditions=(),
                               clauses=((("arg1", "p", False), ("result", "q", True)),))
    c = SimpleNamespace(root=clauses.CONTENT_DIR, properties={"p": None, "q": None},
                        operators={"op": op}, theorems={"transfer": transfer})
    monkeypatch.setattr(clauses, "by_cases", lambda *_: ())
    monkeypatch.setattr(clauses, "checked_clauses", lambda *_: ())
    assert not extract_theory_cnf(c, include_induced=False).zfc_clauses
    monkeypatch.setattr(clauses, "checked_clauses", lambda *_: ((-2,),))
    assert set(extract_theory_cnf(c, include_induced=False).zfc_clauses) == {(-2,), (-1,)}
    assert not extract_theory_cnf(c, include_induced=False, include_reuse=False).zfc_clauses
