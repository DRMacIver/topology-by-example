"""Small regression cases for directed, signed implications and their evidence."""

from contextlib import closing
import csv
from itertools import combinations, product

import pytest

from topology_by_example.implication_audit import (
    complete_profiles, conditional_recipes, implications, projection, report, slice_evidence, witness, write_index,
)
from topology_by_example.pair_coverage import Answer, Theory, _counting_rules, record
from topology_by_example.profile_dag import TheoryCNF


VARS = dict(a=1, b=2, c=3, d=4)
A, B, C, D = [(p, True) for p in VARS]
NA, NB, NC, ND = [(p, False) for p in VARS]


def test_conditional_recipes_keep_conjunctions_and_distinct_contexts(tmp_path):
    path = tmp_path / 'extras.tsv'
    header = 'assumptions\trecipe\n'
    path.write_text(header + 'a, ~b\tsum(x,y)\n~a\tsum(x,y)\n')
    assert list(conditional_recipes(path)) == [
        (('a', '~b'), 'sum(x,y)'), (('~a',), 'sum(x,y)')]
    for bad in ['\tx', 'a,\tx', 'a', 'a\t', 'a\tx\ty']:
        path.write_text(header + bad + '\n')
        with pytest.raises(ValueError):
            list(conditional_recipes(path))
    path.write_text('ch\tx\n')
    with pytest.raises(ValueError, match='columns'):
        list(conditional_recipes(path))


def test_both_directions_positive_pairs_and_genuine_ternary_consequences(tmp_path):
    rules = [('a forces c', (-1, 3)), ('ab rules out d', (-1, -2, -4))]
    with closing(Theory(VARS, rules)) as theory:
        answers = {}
        spaces = {'ac': {A}, 'bd': {B, D}, 'ab': {A, B}, 'cd': {C, D}}
        keys, support = record(answers, theory, spaces)
        rows = implications(theory, support, VARS, ['b', 'a'], answers)
        assert [r.premises for r in rows] == [('a',), ('b',), ('c',), ('d',), ('a', 'b')]
        assert rows[0].forced == {C}
        assert A in rows[2].pending and D not in rows[2].pending
        assert rows[-1].forced == {C, ND} and not rows[-1].pending
        counts = report(tmp_path, rows, answers, VARS, ['b', 'a'])
        assert counts['2 positive refuted'] == counts['2 negative proved'] == 1
        assert sum(v for k, v in counts.items() if k.startswith('1 positive')) == 10
        with (tmp_path / 'implications.tsv').open() as f:
            lines = list(csv.DictReader(f, delimiter='\t'))
        assert lines[-1]['additional_consequences'] == '~d'
        idx = tmp_path / 'index.json'
        write_index(idx, keys, support, VARS)
        assert witness(idx, ['c', '~d', 'a', 'b']) == 'ab'
        assert witness(idx, ['a', 'd']) is None
        with pytest.raises(ValueError):
            implications(theory, support, VARS, ['a', 'a'], {})


def test_no_combining_profiles_and_no_vacuous_implications():
    with closing(Theory(VARS, [('incompatible', (-1, -3))])) as theory:
        answers = {}
        _, support = record(answers, theory, {'one': {A, B}, 'two': {A, D}, 'three': {B, D}})
        rows = implications(theory, support, VARS, ['a', 'b', 'c'], answers)
        ab, ac, bc = rows[-3:]
        assert ND in ab.pending and D in ab.pending
        assert ac.impossible and not ac.forced and not ac.pending
        assert not bc.impossible and not bc.witnessed
        assert NA in bc.forced and A in bc.pending
        with pytest.raises(ValueError, match='impossible'):
            implications(theory, {A: 1, C: 1}, VARS, ['a', 'c'], {})


def test_one_question_three_readings_and_conditional_evidence(tmp_path):
    with closing(Theory(VARS, [])) as theory:
        answers = {}
        rows = implications(theory, {}, VARS, ['a', 'b', 'c'], answers)
        answers[A, B, C].examples.update({'ch': 'x', '~ch': 'y'})
        answers[A, B, ND].refutations.update({'ch': ('rule',), '~ch': ('lemma',)})
        answers[A, NB].examples['one assumption'] = 'z'
        answers[A, B, D].examples.update({'x,y': 'long', 'x': 'short'})
        answers[A, B, D].refutations['u'] = ('first', 'second')
        totals = report(tmp_path, rows, answers, VARS, ['a', 'b', 'c'])
        assert totals['2 negative refuted'] == 3
        assert totals['2 positive proved'] == 1
        assert totals['1 positive open'] == 12
        with (tmp_path / 'open.csv').open() as f:
            unanswered = list(csv.DictReader(f))
        assert any(r['counterexample_status'] == 'conditional witness' for r in unanswered)
        with (tmp_path / 'single-open.csv').open() as f:
            singles = list(csv.DictReader(f))
        assert singles == [r for r in unanswered if ' ' not in r['premises']]
        with (tmp_path / 'paired-open.tsv').open() as f:
            groups = list(csv.DictReader(f, delimiter='\t'))
        assert sorted((r['premises'], c, r['counterexample_status']) for r in groups
                      for c in r['open_conclusions'].split()) == sorted(
            (r['premises'], r['conclusion'], r['counterexample_status'])
            for r in unanswered if ' ' in r['premises'])
        example = next(r for r in groups if r['counterexample_status'] == 'both conditional')
        assert example['example_under'] == 'x' and example['example'] == 'short'
        assert example['excluded_under'] == 'u' and example['exclusion_rules'] == 'first | second'
        with (tmp_path / 'cases.csv').open() as f:
            assert list(csv.reader(f))[1:] == [
                ['a b c', 'witness by cases', 'ch', '"x"', '"y"'],
                ['a b ~d', 'impossible by cases', 'ch', '["rule"]', '["lemma"]'],
            ]


def test_counting_clause_remapping_and_complete_witnesses(tmp_path):
    source = TheoryCNF(('b', 'c', 'a'), dict(b=1, c=2, a=3), ((1, -3),), {('ch',): ((-2,),)})
    rules = list(_counting_rules(VARS, source))
    assert rules == [('profile clause b ~a', (2, -1))]
    with closing(Theory(VARS, rules)) as theory:
        keys, masks = record({}, theory, {'ab': {A}, 'c': {C}, 'ac': {A, C}, 'again': {A, C}})
        assert complete_profiles(['a', 'b', 'c'], keys, masks) == {7: 'ac'}
        assert complete_profiles(['a', 'b', 'c'], keys[:2], masks) == {}
        with pytest.raises(ValueError):
            complete_profiles(['a'], keys, {A: 1, NA: 1})
        questions = {}
        stats = projection(tmp_path, source, ['c'], ['a', 'b'], keys, masks, 4, slice_rows=questions)
        assert stats['complete'] == stats['slice_complete'] == 1
        assert stats['candidates'] == 6 and stats['slice_candidates'] == 2
        with (tmp_path / 'slice.csv').open() as f:
            assert list(csv.reader(f)) == [
                ['status', 'example', 'c'], ['open', '', '0'], ['witness', 'ac', '1']]
        assert list(questions) == [(A, B, NC), (A, B, C)]
        assert questions[A, B, NC].unresolved
        assert questions[A, B, C].examples == {'': 'ac'}
        record(questions, theory, {'b_only': {B, NC}, 'partial': {A}}, 'x')
        assert questions[A, B, NC].unresolved
        record(questions, theory, {'all': {A, NC}}, 'y')
        questions[A, B, NC].refutations['~y'] = ('rule',)
        counts = slice_evidence(tmp_path / 'evidence.tsv', questions, questions)
        assert counts == {'both conditional': 1, 'witness': 1}
        with (tmp_path / 'evidence.tsv').open() as f:
            assert list(csv.reader(f, delimiter='\t'))[1:] == [
                ['1', 'both conditional', 'y', 'all', '~y', 'rule', '', ''],
                ['2', 'witness', '', 'ac', '', '', '', '']]


def test_joint_support_matches_exhaustive_full_profiles():
    rules = [('joint', (-1, 2, -4)), ('one', (1, -3))]
    models = [{(p, v) for p, v in zip(VARS, values, strict=True)}
              for values in product([False, True], repeat=4)
              if (not values[0] or values[1] or not values[3]) and (values[0] or not values[2])]
    with closing(Theory(VARS, rules)) as theory:
        _, masks = record({}, theory, dict(enumerate(models)))
        rows = implications(theory, masks, VARS, list(VARS), {})
    assert len(rows) == len(VARS) + len(list(combinations(VARS, 2)))
    for row in rows:
        actual = [m for m in models if all((p, True) in m for p in row.premises)]
        assert not row.pending and row.witnessed == bool(actual)
        if actual:
            assert row.forced == {lit for lit in set.intersection(*actual) if lit[0] not in row.premises}
