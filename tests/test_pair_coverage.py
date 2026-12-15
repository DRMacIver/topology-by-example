"""Exhaustive small examples for the single and two-property audit."""

import csv
from contextlib import closing
from itertools import product
from pathlib import Path

import pytest

from topology_by_example.content import load_content
from topology_by_example.pair_coverage import (
    Answer, Theory, _consistency, assignments, canonical_rules,
    constructions, record, write_csv,
)

VARS = {'a': 1, 'b': 2, 'c': 3}
A, B, C = ((p, True) for p in VARS)
NA, NB, NC = ((p, False) for p in VARS)


def test_every_assignment_once_even_if_nonminimal():
    cases = list(assignments(VARS))
    assert len(set(cases)) == len(cases) == 6 + 3 * 4
    assert set(cases[:6]) == {(lit,) for lit in (A, B, C, NA, NB, NC)}
    assert set(cases[6:10]) == set(product((A, NA), (B, NB)))


def test_closure_and_exclusions_match_exhaustive_truth_table():
    clauses = [('left', (-1, 2, 3)), ('right', (-1, -2, 3)), ('neg', (-3, -2))]
    models = [set(m) for m in product(*[(i, -i) for i in VARS.values()])
              if all(set(m).intersection(clause) for _, clause in clauses)]
    with closing(Theory(VARS, clauses)) as theory:
        exclusions = dict(theory.refutations(assignments(VARS)))
        for q in assignments(VARS):
            possible = [m for m in models if set(theory.encode(q)) <= m]
            if possible:
                forced = set.intersection(*possible)
                assert set(theory.encode(theory.consequences(q))) == forced
                assert q not in exclusions
            else:
                assert q in exclusions
                with pytest.raises(ValueError, match='Inconsistent'):
                    theory.consequences(q)
        assert set(exclusions[A, NC]) == {'left', 'right'}
    with pytest.raises(ValueError, match='Inconsistent'):
        Theory(VARS, [('a', [1]), ('not a', [-1])])


def test_profiles_cannot_be_combined_and_models_are_not_examples():
    answers = {q: Answer() for q in assignments(VARS)}
    with closing(Theory(VARS, [('a implies c', [-1, 3])])) as theory:
        record(answers, theory, {'one': {A}, 'two': {B}})
        assert answers[A, B].status == 'missing'
        assert answers[A, C].examples == {'': 'one'}
        assert answers[A, NC].refutations == {'': ('a implies c',)}
        record(answers, theory, {'three': {A, B}}, 'ch')
        assert answers[A, B].status == 'conditional witness'
        record(answers, theory, {'four': {A, B}}, '~ch')
        assert answers[A, B].status == 'witness by cases'
        assert answers[A, C].examples == {'': 'one'}
        assert answers[NA,].status == 'missing'


def test_assumptions_and_consistency_are_kept_separate():
    assert Answer({'x,y': 'one', '~x,y': 'two'}).status == 'conditional witness'
    assert Answer({'x': 'one'}, {'~x': ('rule',)}).status == 'both conditional'
    assert Answer({}, {'x': ('rule',), '~x': ('lemma',)}).status == 'impossible by cases'
    assert Answer({}, {'x': ('rule',)}).status == 'conditional exclusion'
    with closing(Theory(VARS, [('a implies c', [-1, 3])])) as theory:
        answers = {(A, B): Answer(), (A,): Answer(), (B, NC): Answer()}
        _consistency(answers, theory, {'space': set()},
                     {'first': ('space', {A}), 'second': ('space', {B})}, {'third': [-3]})
        assert answers[A, B].status == 'conditional exclusion'
        assert answers[B, NC].status == 'missing'
        assert answers[A,].status == 'both conditional'


def test_nested_recipe_uses_theory_and_checks_arity_and_existence():
    c = load_content(Path(__file__).parent / 'fixtures/content')
    c.theorems = {k: t for k, t in c.theorems.items() if t.kind == 'transfer'}
    for t in c.theorems.values():
        t.status = 'lean'
    v, rules = canonical_rules(c)
    profiles = {'one': {('alpha', True)}, 'two': {('beta', True), ('alpha', False)}}
    rules.append(('alpha implies beta', [-v['alpha'], v['beta']]))
    with closing(Theory(v, rules)) as theory:
        key = 'sum(one, sum(one, two))'
        expected = {('beta', True), ('alpha', False)}
        assert expected <= constructions(c, theory, profiles, [key])[key]
        for bad in ['sum(one)', 'sum(one, unknown)', 'invalid(one)']:
            with pytest.raises(ValueError):
                constructions(c, theory, profiles, [bad])


def test_report_preserves_false_and_missing(tmp_path):
    file = tmp_path / 'results.csv'
    answers = {(NA,): Answer(), (NB, C): Answer({'ch': 'example'})}
    write_csv(file, answers)
    with file.open() as stream:
        rows = list(csv.DictReader(stream))
    assert rows[0]['a_true'] == '0' and rows[0]['b_true'] == ''
    assert rows[1]['examples_by_assumption'] == '{"ch": "example"}'
    write_csv(file, answers, missing_only=True)
    assert file.read_text().splitlines()[1:] == ['a,0,,,missing,{},{}']
