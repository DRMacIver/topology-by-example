"""Check finite sum certificates against direct small truth tables."""

from itertools import product
from random import Random

import pytest

from topology_by_example.profile_dag import CompiledOperator, TheoryCNF
from topology_by_example.sum_profiles import Rule, SumIndex, _signed, check_rules, count_profiles


EMPTY = 'empty-space-property'
POWER = 'powerfully-lindelof'
COORDS = ('a', 'b', POWER, 'c')
ALL = (*COORDS, 'compact', EMPTY)


def _theory(clauses=()):
    return TheoryCNF(ALL, {p: i + 1 for i, p in enumerate(ALL)}, tuple(clauses), {})


def _operator():
    # With two nonempty operands a is AND, b is OR, c is false, and
    # power is AND provided the second summand is compact.
    op = CompiledOperator('sum', 2, 6, arg2_offset=6, result_offset=12)
    op.own_clauses = (
        (6, 12, -18), (6, 12, -16),
        (1, -13), (7, -13), (-1, -7, 13),
        (-2, 14), (-8, 14), (2, 8, -14),
        (3, -15), (9, -15), (-3, -9, -11, 15),
    )
    return op


def _index(rows, theory=None):
    theory = theory or _theory()
    rules = check_rules(theory, _operator(), COORDS)
    masks = {(k, y): sum(1 << i for i, row in enumerate(rows) if row.get(k) == y)
             for k in ALL for y in (False, True)}
    return SumIndex(rules, [f'x{i}' for i in range(len(rows))], masks, theory)


def test_sum_rule_certificates_reject_missing_reflections_and_guards():
    assert check_rules(_theory(), _operator(), COORDS) == {
        'a': Rule(), 'b': Rule(positive=False), POWER: Rule(guard='compact'), 'c': Rule(fixed=False)}
    for i in range(len(_operator().own_clauses)):
        op = _operator()
        op.own_clauses = op.own_clauses[:i] + op.own_clauses[i+1:]
        with pytest.raises(ValueError):
            check_rules(_theory(), op, COORDS)
    with pytest.raises(ValueError):
        check_rules(_theory(), _operator(), ('a', 'a'))


def test_partial_operands_and_nonempty_summands(tmp_path):
    rows = [{'a': False, POWER: True, EMPTY: False},
            {'b': True, POWER: True, 'compact': True, EMPTY: False},
            {'a': True, 'b': False, POWER: False, EMPTY: True}]
    index = _index(rows)
    assert list(index.assignments()) == [6]
    assert index.example({'a': False, 'b': True, POWER: True}) == 'sum(x0,x1)'
    assert index.example({'c': True}) is None
    assert index.example({'a': True}) is None
    assert index.example({POWER: False}) is None
    assert list(_index([]).assignments()) == []
    assert _index([]).example({}) is None
    path = tmp_path / 'masks.txt'
    assert count_profiles(index, {1: 'a', 6: 'b'}, ['a'], path) == {
        'direct': 2, 'sums': 1, 'union': 2, 'by_slice': {'a': 1, '~a': 1}}
    assert path.read_text().splitlines() == [' '.join(COORDS), '1000', '0110']
    assert _signed(['b', '~a'], list(COORDS)) == {'b': True, 'a': False}
    for bad in [['b', '~b'], ['p']]:
        with pytest.raises(ValueError):
            _signed(bad, COORDS)


def test_no_circular_use_of_selection_hypotheses():
    rows = [{'a': True, 'b': True, POWER: True, EMPTY: False}]
    assert _index(rows).example({POWER: True}) is None
    # Securing a on the result can discharge the guard via a separate theorem.
    index = _index(rows, _theory([(-1, 3)]))
    assert index.example({'a': True, POWER: True}) == 'sum(x0,x0)'
    assert list(index.assignments()) == [7]


def _holds(rows, query):
    for p, want in query.items():
        if p == 'c':
            if want:
                return False
        elif want == (p != 'b'):
            if not all(r.get(p) == want for r in rows):
                return False
            if p == POWER and not all(r.get('compact') for r in rows[1:]):
                return False
        elif not any(r.get(p) == want for r in rows):
            return False
    return True


def _operands(rows):
    # Repetition is harmless. Include two copies of an individual summand.
    for lead in rows:
        yield [lead, lead]
        for mask in range(1, 1 << len(rows)):
            yield [lead, *(r for i, r in enumerate(rows) if mask >> i & 1)]


def test_full_and_partial_sums_match_direct_search():
    rng = Random(5047)
    for _ in range(24):
        rows = [{p: rng.choice([None, True, False]) for p in ALL} for _ in range(5)]
        for row in rows[:3]:
            row[EMPTY] = False
        index = _index(rows)
        terms = list(_operands([r for r in rows if r[EMPTY] is False]))
        expected = set()
        for goal in product((True, False, None), repeat=len(COORDS)):
            query = {p: y for p, y in zip(COORDS, goal) if y is not None}
            exists = any(_holds(term, query) for term in terms)
            example = index.example(query)
            assert bool(example) == exists
            if example:
                names = example.replace('sum(', '').replace(')', '').split(',')
                assert _holds([rows[int(name[1:])] for name in names], query)
                if None not in goal:
                    expected.add(sum(1 << i for i, y in enumerate(goal) if y))
        assert sorted(index.assignments()) == sorted(expected)
