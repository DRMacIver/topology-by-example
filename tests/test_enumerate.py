"""Unit tests for the theory enumeration and model counting, on small synthetic theories."""

import itertools
import random

import pytest

from topology_by_example.enumerate import (
    Clause,
    and_closure_failures,
    generated_by,
    is_horn,
    meet_base,
    project,
    sum_kind,
    sum_row,
)
from topology_by_example.modelcount import count_models, formulas_count, project_count, theory_cnf
from topology_by_example.pibase import And, Atom, Or, PiTheorem, evaluate, refute


def thm(uid, when, then):
    return PiTheorem(uid=uid, when=when, then=then, refs=(), proof="")


def a(p, v=True):
    return Atom(p, v)


def models(theorems, props):
    """Brute force: all assignments to props satisfying every theorem."""
    out = []
    for bits in itertools.product([False, True], repeat=len(props)):
        val = dict(zip(props, bits))
        if all(evaluate(t.when, val) is False or evaluate(t.then, val) is True for t in theorems):
            out.append(val)
    return out


def brute_projection(theorems, props, columns):
    rows = set()
    for m in models(theorems, props):
        rows.add(sum(1 << i for i, f in enumerate(columns) if evaluate(f, m)))
    return sorted(rows)


def test_constraint_through_a_property_outside_the_set():
    # A => X, X => B: over {A, B} only the clause ~A | B, citing both theorems.
    ts = [thm("T1", a("A"), a("X")), thm("T2", a("X"), a("B"))]
    p = project(ts, [a("A"), a("B")])
    assert p.consistent == [0b00, 0b10, 0b11]  # bit 0 = A, bit 1 = B
    assert len(p.clauses) == 1
    c = p.clauses[0]
    assert c.literals == ((0, True), (1, False))
    assert c.theorems == ("T1", "T2")


def test_sat_refutes_what_unit_propagation_misses():
    # Under A the four clauses on X, Y are jointly unsatisfiable, but no unit is ever forced.
    ts = [
        thm("T1", a("A"), Or((a("X"), a("Y")))),
        thm("T2", And((a("A"), a("Y"))), a("X")),
        thm("T3", And((a("A"), a("X"))), a("Y")),
        thm("T4", And((a("A"), a("X"))), a("Y", False)),
    ]
    assert refute(ts, {"A": True}) is None  # pi-Base's engine does not refute A
    p = project(ts, [a("A")])
    assert p.consistent == [0]
    assert p.clauses[0].literals == ((0, True),)
    assert p.clauses[0].theorems == ("T1", "T2", "T3", "T4")


def test_theorem_core_is_minimal():
    # Two independent derivations of ~A | B; the cited set is one of them, not both.
    ts = [thm("T1", a("A"), a("B")), thm("T2", a("A"), a("X")), thm("T3", a("X"), a("B"))]
    p = project(ts, [a("A"), a("B")])
    assert p.clauses[0].theorems in (("T1",), ("T2", "T3"))


def random_theory(rng, props, n):
    ts = []
    for i in range(n):
        k = rng.randint(1, 3)
        when = [a(p, rng.random() < 0.8) for p in rng.sample(props, k)]
        rest = [p for p in props if p not in {x.property for x in when}]
        then_atoms = [a(p, rng.random() < 0.7) for p in rng.sample(rest, rng.randint(1, 2))]
        w = when[0] if len(when) == 1 else And(tuple(when))
        t = then_atoms[0] if len(then_atoms) == 1 else (Or if rng.random() < 0.5 else And)(tuple(then_atoms))
        ts.append(thm(f"T{i:03d}", w, t))
    return ts


@pytest.mark.parametrize("seed", range(12))
def test_split_and_merge_agree_with_brute_force(seed):
    rng = random.Random(seed)
    props = [f"P{i}" for i in range(9)]
    ts = random_theory(rng, props, rng.randint(4, 14))
    cols = [a(p) for p in props[:7]] + [And((a("P7"), a("P8", False)))]
    expected = brute_projection(ts, props, cols)
    for leaf in (2, 3, 10):
        p = project(ts, cols, leaf_size=leaf)
        assert p.consistent == expected
        # the clause set cuts out exactly the consistent rows
        allowed = [r for r in range(1 << len(cols)) if not any(c.violated_by(r) for c in p.clauses)]
        assert allowed == expected
        # every clause is entailed: no consistent row violates it
        assert not any(c.violated_by(r) for c in p.all_clauses for r in expected)


@pytest.mark.parametrize("seed", range(12))
def test_model_counts_agree_with_brute_force(seed):
    rng = random.Random(100 + seed)
    props = [f"P{i}" for i in range(10)]
    ts = random_theory(rng, props, rng.randint(3, 16))
    ms = models(ts, props)
    assert project_count(ts, props)[0] == len(ms)
    sub = props[:6]
    assert project_count(ts, props, sub)[0] == len({tuple(m[p] for p in sub) for m in ms})
    forms = [a("P0"), And((a("P1"), a("P2"))), a("P3", False)]
    assert formulas_count(ts, props, forms)[0] == len({tuple(evaluate(f, m) for f in forms) for m in ms})


def test_counter_on_small_cnf():
    # (x1 | x2) & (~x1 | x3): 8 assignments minus those violating: count = 4
    assert count_models([(1, 2), (-1, 3)], 3)[0] == 4
    assert count_models([(1,), (-1,)], 2)[0] == 0
    assert count_models([], 5)[0] == 32
    assert count_models([(1, 2)], 3, project=[1])[0] == 2


def test_theory_cnf_distributes():
    clauses, var = theory_cnf([thm("T", And((a("A"), a("B"))), Or((a("C"), And((a("D"), a("E"))))))], ["A"])
    assert var["A"] == 1
    assert len(clauses) == 2  # ~A | ~B | C | D and ~A | ~B | C | E


def test_horn_and_meet_irreducibles():
    # rows over 3 bits closed under AND
    rows = [0b000, 0b001, 0b010, 0b011, 0b111]
    assert and_closure_failures(rows) == []
    base = meet_base(rows, 3)
    assert base == [0b001, 0b010, 0b011, 0b111]  # 011 is below only 111, so irreducible; 000 = 001 & 010
    assert generated_by(base, rows, 3) == []
    assert and_closure_failures([0b01, 0b10, 0b11]) == [(0b01, 0b10, 0b00)]
    assert is_horn(Clause(((0, True), (1, True), (2, False)), ()))
    assert not is_horn(Clause(((0, True), (1, False), (2, False)), ()))


def test_sum_kinds_and_rows():
    assert sum_kind(a("P000003")) == "and"
    assert sum_kind(a("P000003", False)) == "or"
    assert sum_kind(a("P000036")) == "false"
    assert sum_kind(And((a("P000010"), a("P000003")))) == "and"
    assert sum_row(0b011, 0b110, ["and", "false", "or"]) == 0b100
