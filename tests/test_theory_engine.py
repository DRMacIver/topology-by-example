"""Small exhaustive checks of signed closure and counterfactual ranking."""
from itertools import combinations, product

import pytest

from topology_by_example.discovery import join, signed
from topology_by_example.problem_links import graph_from_checked
from topology_by_example.theory_engine import Engine, Question

A, B, C = ('a', True), ('b', True), ('c', True)
VARS = {'a': 1, 'b': 2, 'c': 3}


def graph(*pairs):
    return graph_from_checked(dict(checked=True, edges=[{'from': a, 'to': b} for a, b in pairs],
                                   dual_relations=[]))


def test_feedback_through_opaque_links_refines_cells_and_creates_a_witness():
    qs = [Question('P', (A,)), Question('Q'), Question('R', (B, C)),
          Question('cell', (A,), 'x'), Question('other', (C,), 'x')]
    engine = Engine(VARS, [(-1, 3)], {'x': []}, qs, graph(('P', 'Q'), ('Q', 'cell')))
    base = engine.close()
    assert not base.answers
    result = engine.close(assume=['R'], witness=[A])
    assert result.rounds == 2
    assert set(result.answers) == {'R', 'P', 'Q', 'cell', 'other'}
    assert result.answers['cell'] == {'via': 'Q'}
    assert A in result.profiles['x'] and C in result.profiles['x']
    assert base.answers == engine.close().answers
    assert result.profiles['R'] == {B, C}


def test_negative_answers_refute_stronger_goals_and_disjoint_sources_stay_separate():
    qs = [Question('both', (A, B)), Question('more', (A, B, C)),
          Question('some', (C,)), Question('cell', (B,), 'x')]
    engine = Engine(VARS, [], {'x': [A], 'y': [B]}, qs, graph(('both', 'some')))
    assert engine.close().answers == {}
    result = engine.close(assume=['~some'])
    assert set(result.answers) == {'~some', '~both', '~more', '~cell'}
    assert ('b', False) in result.profiles['x']
    with pytest.raises(ValueError, match='Contradiction|Inconsistent'):
        engine.close(assume=['both', '~cell', '~some'])
    with pytest.raises(ValueError, match='Contradiction on x'):
        engine.close(forbidden=[A])


def test_equivalence_cycles_and_guarded_counterexamples():
    engine = Engine(VARS, [], {'x': [A], 'y': [B]},
                    [Question('P', (A, B)), Question('Q')], graph(('P', 'Q'), ('Q', 'P')),
                    guarded={'z assuming CH': [A, B]}, consistency=['P'])
    base = engine.close()
    assert not base.answers
    assert engine.conditional == {'P': 'z assuming CH'}
    assert engine.conjectures(base) == []
    assert set(engine.close(assume=['~P']).answers) == {'~P', '~Q'}
    with pytest.raises(ValueError, match='Conditional counterexample'):
        engine.close(forbidden=[A, B])


def test_absent_conjunctions_and_payoffs_match_exhaustive_boolean_models():
    # All consistent nonempty partial profiles for a → b.
    worlds = [set(zip(VARS, bits)) for bits in product([False, True], repeat=3)
              if not bits[0] or bits[1]]
    def possible(facts):
        return [w for w in worlds if set(facts) <= w]
    partial = [tuple(sorted(c)) for w in worlds for n in range(1, 4) for c in combinations(w, n)]
    questions = [Question(str(i), c) for i, c in enumerate(sorted(set(partial)))]
    profiles = {'x': [A], 'y': [('b', False)], 'z': [C]}
    engine = Engine(VARS, [(-1, 2)], profiles, questions, {})
    base = engine.close()
    expected = {k: set.intersection(*possible(facts)) for k, facts in profiles.items()}
    assert base.profiles == expected
    open_rows = {q.key: set(q.facts) for q in questions
                 if not any(set(q.facts) <= v for v in expected.values())}
    assert set(engine.open_rows(base)) == set(open_rows)
    ranked = engine.conjectures(base, limit=100)
    checked = set()
    for lead in ranked:
        for c in [lead['forbid'], *lead['alternatives']]:
            bad = {(s.lstrip('~'), not s.startswith('~')) for s in c}
            checked.add(frozenset(bad))
            assert all(any(not bad <= w for w in possible(facts)) for facts in profiles.values())
            hits = {k for k, row in open_rows.items() if all(bad <= w for w in possible(row))}
            assert set(lead['goals']) == hits
            trial = engine.close(forbidden=bad)
            assert {s[1:] for s in trial.delta(base) if s.startswith('~')} == hits
    assert checked == {frozenset(c) for row in open_rows.values() for n in range(1, len(row)+1)
                       for c in combinations(row, n)
                       if not any(set(c) <= v for v in expected.values())
                       and all(any(set(c) - {lit} <= v for v in expected.values()) for lit in c)}


def test_bitset_join_matches_direct_scan_including_opposite_signs():
    def facts(seq):
        return {(p, v) for p, v in zip(VARS, seq) if v is not None}
    all_sets = [facts(seq) for seq in product([False, True, None], repeat=3)]
    goals = {str(i): f for i, f in enumerate(all_sets)}
    for subset in (all_sets[::4], all_sets[1::3], []):
        profiles = {str(i): f for i, f in enumerate(subset)}
        matches, gaps = join(profiles, goals, VARS)
        expect = {k: sorted(s for s, f in profiles.items() if g <= f) for k, g in goals.items()}
        assert matches == {k: ids for k, ids in expect.items() if ids}
        assert {(r['source'], signed(r['missing']), q) for r in gaps for q in r['goals']} == {
            (s, signed(lit), k) for s, f in profiles.items() for k, g in goals.items()
            if not expect[k] and len(g-f) == 1 for lit in g-f if (lit[0], not lit[1]) not in f}


def test_coverage_keeps_unsupported_questions_and_excludes_settled_targets():
    from topology_by_example.theory_engine import guidance, snapshot
    from types import SimpleNamespace
    names = dict.fromkeys(['P', 'Q', 'R', 'Other', 'Settled'])
    records = {'Settled': SimpleNamespace(resolution='disproved')}
    links = dict(checked=True, edges=[{'from': 'P', 'to': 'Q'}, {'from': 'Q', 'to': 'P'},
                                    {'from': 'R', 'to': 'Settled'}], dual_relations=[])
    data = snapshot(VARS, [], {'x': [A], 'y': [B]}, {'P': [A, B], 'R': [B, C]}, {}, names,
                    records, links, {}, [])
    report = guidance(data)
    assert report['coverage']['opaque'] == ['Other']
    assert report['coverage']['links_only'] == ['Q']
    assert report['derived']['~R'] == {'via': '~Settled'}
    assert report['hubs'][0]['equivalent_to'] == ['Q']
    assert [c['goals'] for c in report['conjectures']] == [['P']]
    assert Engine.load(data).close().rounds == 1


def test_obligation_counts_indirect_gain_and_checks_the_correct_carrier():
    engine = Engine(VARS, [(-1, -2, 3)], {'x': [A], 'y': [A]},
                    [Question('both', (A, B)), Question('indirect', (A, C))], {},
                    guarded={'x assuming CH': [('b', False)]})
    gaps = [dict(source=k, missing=B, goals=['both']) for k in ('x', 'y')]
    assert engine.obligations(engine.close(), gaps) == [
        dict(source='y', missing=B, goals=['both', 'indirect'], indirect=['indirect'])]


def test_common_hypotheses_use_closure_and_ignore_indirect_carriers():
    from topology_by_example.theory_engine import guidance, snapshot

    # d implies c, which implies not e. f already follows from a alone.
    # The two direct applications share c even though only P states it.
    d, ne = ('d', True), ('e', False)
    links = dict(checked=True, edges=[{'from': 'R', 'to': 'P'}], dual_relations=[])
    data = snapshot(dict(VARS, d=4, e=5, f=6), [(-4, 3), (-3, -5), (-1, 6)],
                    {'x': [A, d, C, ne, ('f', True)], 'y': [B, d, C, ne]},
                    {'P': [A, B, C], 'Q': [A, B, d]}, {}, ['P', 'Q', 'R'], {}, links, {}, [])
    report = guidance(data)
    lead, = report['conjectures']
    assert lead['forbid'] == ['a', 'b']
    assert lead['answers'] == ['~P', '~Q', '~R']
    assert lead['shared_hypotheses'] == [
        dict(literal='c', explicit=1, inferred=1, implies=['~e']),
        dict(literal='~e', explicit=0, inferred=2, implies=[]),
    ]
    assert lead['specialization'] == dict(forbid=['a', 'b', 'c'], applications_checked=False)
    engine = Engine.load(data)
    assert sorted(engine.close(forbidden=[A, B, C]).answers) == lead['answers']
    comparison, = engine.compare_conjectures(report, limit=1, restrict=[d])['comparisons']
    assert comparison['lost_goals'] == ['P']
    assert comparison['lost_answers'] == ['~P', '~R']
    assert comparison['retained_classes'] == 1


def test_counterexample_screen_respects_partial_information_and_signed_links():
    from topology_by_example.theory_engine import guidance, snapshot

    # P is universal. Its affirmative answer implies the negative answer
    # to Q and conversely. Dropping Q's direct route loses no class.
    links = dict(checked=True, edges=[{'from': 'P', 'to': '~Q'}, {'from': '~Q', 'to': 'P'}],
                 dual_relations=[])
    data = snapshot(VARS, [], {'x': [A, C], 'y': [B, C]},
                    {'P': [A, B, C], 'Q': [A, B]}, {}, ['P', 'Q'], {}, links, {}, [])
    data['questions']['P']['counterexample'] = True
    engine = Engine.load(data)
    report = guidance(data)
    lead, = report['conjectures']
    assert lead['shared_hypotheses'] == []
    assert lead['distinct_questions'] == 1

    def trial(*screen, restrict=()):
        return engine.compare_conjectures(report, limit=1, screen=screen,
                                          restrict=restrict)['comparisons'][0]

    assert trial(A)['screen'] == dict(status='unknown', conflicts=[], missing=['b'])
    assert trial(A, ('b', False))['screen']['status'] == 'excluded'
    nc = ('c', False)
    hit = trial(A, B, nc)
    assert hit['screen']['status'] == 'counterexample'
    assert hit['restrictions'] == [dict(add_one_of=['c'], direct=1, distinct_questions=1)]
    kept = trial(A, B, nc, restrict=[C])
    assert kept['screen']['status'] == 'excluded'
    assert kept['lost_goals'] == ['Q'] and kept['lost_answers'] == []
    assert kept['retained_classes'] == 1
    with pytest.raises(ValueError, match='Inconsistent'):
        trial(A, B, restrict=[C, nc])
    assert guidance(data) == report
