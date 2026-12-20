"""The Rust propagation kernel (``_query.ClauseSet``, and ``_query.TheoryTable`` that grounds the
theorems for it) against its Python reference implementation (``content._unit_propagate`` and
``content._preferred_derivations``, on the clauses of ``content._implication_ground_with_est`` and
``content._transfer_ground_with_est``): the same derived values, in the same order, with the same
derivations, and the same violations."""

from __future__ import annotations

import random
from pathlib import Path

import pytest

from topology_by_example import _query
from topology_by_example import content as content_mod
from topology_by_example.content import (
    CONTENT_DIR,
    STATUSES,
    Derivation,
    _occurrences,
    _preferred_derivations,
    _unit_propagate,
    literal_str,
    load_content,
    space_row,
    validate_content,
)

FIXTURE = Path(__file__).parent / "fixtures" / "content"


def _native_clause_set(clauses: Sequence[GroundClause], roles: Sequence[str], secondary: frozenset[str],
                       property_order: Sequence[str], deferred: frozenset[str]) -> tuple:
    """``(clause set, keys, key index)``: the clauses numbered for the Rust kernel, whose keys are
    the (role, property) pairs they mention, in order of first mention."""
    key_index: dict[tuple[str, str], int] = {}
    lit_key: list[int] = []
    lit_val: list[bool] = []
    clause_start = [0]
    for _, _, lits in clauses:
        for s, p, v in lits:
            k = (s, p)
            i = key_index.get(k)
            if i is None:
                i = key_index[k] = len(key_index)
            lit_key.append(i)
            lit_val.append(v)
        clause_start.append(len(lit_key))
    keys = list(key_index)
    position = {p: i for i, p in enumerate(property_order)}
    n_pos = len(position)
    prop_rank = {p: i for i, p in enumerate(sorted({p for _, p in keys}))}
    tid_rank = {t: i for i, t in enumerate(sorted({cl[0] for cl in clauses}))}
    role_index = {r: i for i, r in enumerate(roles)}
    cs = _query.ClauseSet(
        len(keys),
        [p in secondary for _, p in keys],
        [position.get(p, n_pos) for _, p in keys],
        [prop_rank[p] for _, p in keys],
        [role_index[s] for s, _ in keys],
        clause_start,
        lit_key,
        lit_val,
        [content_mod.STATUS_RANK.get(cl[1], -1) for cl in clauses],
        [tid_rank[cl[0]] for cl in clauses],
        [cl[0] in deferred for cl in clauses],
        bool(deferred),
    )
    return cs, keys, key_index


def _reference(facts, clauses, secondary, order, deferred, subj_of):
    occurs = _occurrences(clauses)
    known, problems = _unit_propagate(facts, clauses, occurs, subj_of=subj_of)
    best = _preferred_derivations(facts, clauses, known, secondary, order, deferred, occurs, subj_of=subj_of)
    return [(k, best.get(k, d)) for k, d in known.items()], problems


def _native(facts, clauses, secondary, order, deferred, subj_of, roles):
    cs, keys, key_index = _native_clause_set(clauses, roles, secondary, order, deferred)
    fk, fv, fs = [], [], []
    for k, d in facts.items():
        if k in key_index:
            fk.append(key_index[k])
            fv.append(d.value)
            fs.append(content_mod.STATUS_RANK.get(d.status, -1))
    names = [subj_of[r] for r in roles]
    rank = {n: i for i, n in enumerate(sorted(names))}
    derived, violations = cs.propagate(fk, fv, fs, [rank[n] for n in names])
    out = list(facts.items())
    for ki, v, st, j in derived:
        s, p = keys[ki]
        tid, _, lits = clauses[j]
        out.append(((s, p), Derivation(v, STATUSES[st], tid,
                                       tuple((subj_of[a], b, not w) for a, b, w in lits if (a, b, w) != (s, p, v)))))
    problems = []
    for j in violations:
        tid, _, lits = clauses[j]
        msg = f"{tid} is violated by " + ", ".join(f"{subj_of[a]}:{literal_str((b, not w))}" for a, b, w in lits)
        if msg not in problems:
            problems.append(msg)
    return out, problems


def _random_case(rng: random.Random):
    """Small clause sets over few roles, properties and theorems, so that derivations tie often."""
    roles = ["_r", "_a0", "_a1"][: rng.randint(1, 3)]
    # subjects whose names sort in a random order relative to the roles
    subj_of = {r: rng.choice("xyz") + str(i) for i, r in enumerate(roles)}
    props = [f"p{i}" for i in range(rng.randint(2, 7))]
    tids = [f"t{i}" for i in range(rng.randint(1, 6))]
    statuses = list(STATUSES) + (["expected"] if rng.random() < 0.1 else [])
    clauses = []
    for _ in range(rng.randint(1, 25)):
        n = rng.choice([1, 2, 2, 3, 3, 3, 4])
        lits = tuple((rng.choice(roles), rng.choice(props), rng.random() < 0.5) for _ in range(n))
        clauses.append((rng.choice(tids), rng.choice(statuses), lits))
        if rng.random() < 0.2:
            # the same clause again, perhaps with another status: only the clause order breaks the tie
            clauses.append((clauses[-1][0], rng.choice(statuses), lits))
        if rng.random() < 0.15:
            # a run of clauses with the same hypotheses and one conclusion each, as a
            # characterisation induces (the kernel keeps such a run as one block)
            shared = tuple((rng.choice(roles), rng.choice(props), rng.random() < 0.5)
                           for _ in range(rng.choice([1, 2, 2, 3])))
            tid = rng.choice(tids)
            for _ in range(rng.randint(2, 7)):
                last = (rng.choice(roles), rng.choice(props), rng.random() < 0.5)
                clauses.append((tid if rng.random() < 0.8 else rng.choice(tids), rng.choice(statuses),
                                shared + (last,)))
    facts = {}
    for _ in range(rng.randint(0, 5)):
        k = (rng.choice(roles), rng.choice(props))
        facts[k] = Derivation(rng.random() < 0.5, rng.choice(statuses))
    secondary = frozenset(p for p in props if rng.random() < 0.3)
    order = tuple(rng.sample(props, rng.randint(0, len(props))))
    deferred = frozenset(t for t in tids if rng.random() < 0.3)
    return facts, clauses, secondary, order, deferred, subj_of, roles


def _outcome(f, *args):
    try:
        return f(*args)
    except KeyError:
        return "KeyError"


@pytest.mark.parametrize("seed", range(20))
def test_random_clause_sets_agree(seed):
    rng = random.Random(seed)
    for _ in range(500):
        facts, clauses, secondary, order, deferred, subj_of, roles = _random_case(rng)
        expected = _outcome(_reference, facts, clauses, secondary, order, deferred, subj_of)
        got = _outcome(_native, facts, clauses, secondary, order, deferred, subj_of, roles)
        assert got == expected, (facts, clauses, secondary, order, deferred, subj_of)


def test_clause_sets_pickle():
    import pickle

    clauses = [("t", "lean", (("_r", "a", False), ("_r", "b", True)))]
    cs, keys, _ = _native_clause_set(clauses, ("_r",), frozenset(), (), frozenset())
    again = pickle.loads(pickle.dumps(cs))
    assert again.propagate([0], [True], [2], [0]) == cs.propagate([0], [True], [2], [0]) == ([(1, True, 2, 0)], [])


@pytest.fixture
def shadow(monkeypatch):
    """Compute every row both ways and require the same result (values in the same order)."""
    original = content_mod._combine

    class Calls(list):
        every = 1  # compare one row in this many
        seen = 0

    calls = Calls()

    def both(*args, **kwargs):
        native = original(*args, **kwargs)
        calls.seen += 1
        if calls.seen % calls.every:
            return native
        monkeypatch.setattr(content_mod, "NATIVE_PROPAGATION", False)
        try:
            ref = original(*args, **kwargs)
        finally:
            monkeypatch.setattr(content_mod, "NATIVE_PROPAGATION", True)
        assert list(native.derivations.items()) == list(ref.derivations.items()), native.subject
        assert native.contradictions == ref.contradictions, native.subject
        calls.append(native.subject)
        return native

    monkeypatch.setattr(content_mod, "BATCH_ROWS", False)
    monkeypatch.setattr(content_mod, "_combine", both)
    return calls


def test_toy_rows_agree(shadow):
    c = load_content(FIXTURE)
    for sid in c.spaces:
        space_row(c, sid)
        for axiom in c.axioms:
            space_row(c, sid, (axiom,))
            space_row(c, sid, ("~" + axiom,))
    assert shadow


@pytest.fixture
def plain_clause_sets(monkeypatch):
    """Check some of the clause sets of the reference implementation, which are made from what
    the clause sets of a kind share (``content._python_clause_set``), against the clauses grounded
    for the subject alone: the same clauses in the same order, the others never used."""
    original = content_mod._python_clause_set
    seen = {"sets": 0, "compared": 0, "absent": 0, "restated": 0}

    def checked(c, *args):
        entry = original(c, *args)
        seen["sets"] += 1
        if seen["sets"] % 6 == 1:
            clauses, _, clause_lens, _, phase_blocked, _, deferred, _ = entry
            shared = content_mod._python_shared(c, *args[:4])[0]
            there = [n != content_mod._NO_CLAUSE for n in clause_lens]
            assert [cl for cl, here in zip(clauses, there) if here] == content_mod._python_ground(c, *args)
            assert [n for n, here in zip(clause_lens, there) if here] \
                == [len(cl[2]) for cl, here in zip(clauses, there) if here]
            for (level, phase), blocked in phase_blocked.items():
                assert blocked == [
                    not here or content_mod._phase_blocks(cl, content_mod.STATUS_RANK[level], phase, deferred)
                    for cl, here in zip(clauses, there)]
            seen["compared"] += 1
            seen["absent"] += there.count(False)
            seen["restated"] += sum(a is not b for a, b in zip(clauses, shared))
        return entry

    monkeypatch.setattr(content_mod, "_python_clause_set", checked)
    return seen


@pytest.mark.integration
def test_real_content_rows_agree(shadow, plain_clause_sets):
    shadow.every = 15  # (before loading, which derives rows too)
    # (a content of its own, not the session's ``real_content``: on that one the rows may have
    # been derived already, and the comparison is made as rows are derived)
    c = load_content(CONTENT_DIR)
    validate_content(c)
    # The reference propagation in Python is what takes the time (30 ms a row): one row in fifteen
    # is compared, of those of validation, of every space in ZFC and of a sample under an axiom
    # (the random clause sets above and the toy content compare every row).
    for i, sid in enumerate(c.spaces):
        space_row(c, sid)
        if i % 5 == 0:
            space_row(c, sid, ("ch",))
    assert len(shadow) > 100
    assert plain_clause_sets["compared"] > 3 and plain_clause_sets["absent"], plain_clause_sets


# --- rows that make their derivations when they are read (``content.Row``, ``_query.RowResult``)


def _rows_both_ways(monkeypatch, root, ask):
    """``ask(content)`` (a list of rows) with rows that keep the kernel's result, and with rows
    whose derivations are made at once."""
    out = []
    c = None
    for lazy in (True, False):
        monkeypatch.setattr(content_mod, "LAZY_ROWS", lazy)
        # (the second is a copy of the first as it was recorded, which has no rows yet)
        c = load_content(root) if c is None else c.scratch_copy()
        out.append(ask(c))
    return out


def _same_rows(lazy_rows, eager_rows, properties):
    assert len(lazy_rows) == len(eager_rows)
    for lazy, eager in zip(lazy_rows, eager_rows, strict=True):
        assert "derivations" in eager.__dict__
        # what a row answers without making its derivations ...
        if "derivations" not in lazy.__dict__:
            assert lazy.known_each(properties) == eager.known_each(properties), lazy.subject
            assert [lazy.known(p) for p in properties] == eager.known_each(properties), lazy.subject
            assert [lazy.get(p) for p in properties] == [eager.get(p) for p in properties], lazy.subject
            assert lazy.theorems() == eager.theorems(), lazy.subject
            assert lazy.derived_theorems() == eager.derived_theorems(), lazy.subject
            assert "derivations" not in lazy.__dict__
        # ... and the derivations themselves, in the same order
        assert list(lazy.derivations.items()) == list(eager.derivations.items()), lazy.subject
        assert lazy.contradictions == eager.contradictions and lazy == eager
        assert lazy.known_each(properties) == eager.known_each(properties)
        assert [d and (d.value, d.status) for d in map(eager.derivations.get, properties)] \
            == eager.known_each(properties)


def _toy_rows(c):
    from topology_by_example.content import evaluate, parse_expr

    rows = []
    for sid in c.spaces:
        rows.append(space_row(c, sid))
        for axiom in c.axioms:
            rows += [space_row(c, sid, (axiom,)), space_row(c, sid, ("~" + axiom,))]
    spaces = list(c.spaces)
    for op in c.operators:
        for a in spaces:
            for b in spaces:
                try:
                    rows.append(evaluate(c, parse_expr(f"{op}({a}, {b})")))
                    rows.append(evaluate(c, parse_expr(f"{op}({op}({a}, {a}), {b})")))
                except ValueError:
                    pass
    return rows


@pytest.mark.skipif(not content_mod.LAZY_ROWS, reason="the extension has no RowResult")
def test_toy_lazy_rows_agree(monkeypatch):
    lazy, eager = _rows_both_ways(monkeypatch, FIXTURE, _toy_rows)
    assert any("derivations" not in row.__dict__ for row in lazy)
    assert any("(" in row.subject for row in lazy)
    _same_rows(lazy, eager, [*load_content(FIXTURE).properties, "no-such-property"])


@pytest.mark.skipif(not content_mod.LAZY_ROWS, reason="the extension has no RowResult")
def test_lazy_row_pickles_and_copies():
    import copy
    import pickle

    c = load_content(FIXTURE)
    row = space_row(c, next(iter(c.spaces)))
    assert "derivations" not in row.__dict__
    again = pickle.loads(pickle.dumps(row))
    assert again == row and list(again.derivations.items()) == list(row.derivations.items())
    assert "_native" not in again.__dict__ and copy.copy(row) == row
    renamed = row._renamed(row.subject + "#2")
    assert renamed.subject.endswith("#2") and renamed.derivations == row.derivations
    with pytest.raises(AttributeError):
        row.no_such_attribute


@pytest.mark.integration
@pytest.mark.skipif(not content_mod.LAZY_ROWS, reason="the extension has no RowResult")
def test_real_content_lazy_rows_agree(monkeypatch):
    from topology_by_example.content import evaluate, parse_expr

    def ask(c):
        rows = []
        for i, sid in enumerate(c.spaces):
            if i % 7 == 0:
                rows.append(space_row(c, sid))
            if i % 40 == 0:
                rows += [space_row(c, sid, ("ch",)), space_row(c, sid, ("~ch",))]
        for s in c.slices.values():
            if s.sparse is not None:
                from topology_by_example.catalogue_recipes import solution_ids

                # (a recipe that names a solution is evaluated on a content with its carrier)
                recipes = [w["recipe"] for w in s.sparse.manifest["witnesses"]
                           if "(" in w["recipe"] and not solution_ids(w["recipe"])]
                rows += [evaluate(c, parse_expr(r)) for r in recipes[::25]]
        return rows

    lazy, eager = _rows_both_ways(monkeypatch, CONTENT_DIR, ask)
    assert sum("(" in row.subject for row in lazy) > 50
    properties = list(dict.fromkeys(p for row in eager[:20] for p in row.derivations))
    _same_rows(lazy, eager, [*properties, "no-such-property"])
