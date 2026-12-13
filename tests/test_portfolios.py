"""Check the coverage bound independently of SAT and signed propagation."""
from itertools import combinations
from random import Random

import pytest

from topology_by_example.portfolios import attach_evidence, maximize, portfolio
from topology_by_example.theory_engine import Engine, Question

A, B, C, D = [(p, True) for p in 'abcd']
NB = ('b', False)
VARS = {p: i for i, p in enumerate('abcd', 1)}
EMPTY = dict(hubs=[], conjectures=[])


def test_exact_search_and_stopped_bound():
    # Greedy picks the first set and can reach only five.
    assert maximize([15, 19, 44], 2)[0] == (1, 2)
    random = Random(0)
    conflicts = [{0, 1}, {1, 2, 3}]
    for k in range(1, 6):
        for _ in range(20):
            masks = [random.randrange(1024) for _ in range(8)]
            def union(indices):
                bits = 0
                for i in indices:
                    bits |= masks[i]
                return bits.bit_count()

            optimum = max(union(c) for n in range(k + 1) for c in combinations(range(8), n)
                          if not any(f.issubset(c) for f in conflicts))
            chosen, search = maximize(masks, k, conflicts=conflicts)
            assert search['optimal'] and search['score'] == optimum == union(chosen)
            _, partial = maximize(masks, k, conflicts=conflicts, node_limit=2)
            assert partial['score'] <= optimum <= partial['upper_bound']


@pytest.mark.parametrize('conditional', [True, False])
def test_retry_joint_contradiction(conditional):
    profiles = {'b': [B], 'nb': [NB], 'c': [C], 'd': [D]}
    guard = {'x': [A]}
    if not conditional:
        profiles.update(guard)
        guard = {}
    engine = Engine(VARS, [], profiles, [Question('P', (A, B)), Question('Q', (A, NB)),
                                         Question('R', (C, D))], {}, guarded=guard)
    result = portfolio(engine, EMPTY, 2)
    assert result['search']['score'] == 2
    assert len(result['rejected']) == 1
    assert '~R' in result['answers']
    assert not engine.close().answers


def test_screen_separate_examples_and_restrictions():
    engine = Engine(VARS, [], {'a': [A], 'b': [B], 'c': [C]},
                    [Question('P', (A, B)), Question('Q', (A, C))], {})
    assert portfolio(engine, EMPTY, screens=[[A, B, C]])['eligible'] == 0
    trial = portfolio(engine, EMPTY, screens=[[A], [B, C]])
    assert trial['search']['score'] == 2
    assert [s['undecided'] for s in trial['screening']] == [2, 2]
    assert portfolio(engine, EMPTY, restrict=[B])['answers'] == ['~P']
    assert not engine.close().answers
    with pytest.raises(ValueError):
        portfolio(engine, EMPTY, screens=[[B, NB]])


def test_signed_routes_deduplicate_and_require_evidence():
    engine = Engine(VARS, [], {'a': [A], 'b': [B]},
                    [Question('P', (A, B), counterexample=True), Question('Q'), Question('R')],
                    {'P': ['~Q', 'R'], '~Q': ['P']})
    report = dict(hubs=[dict(id='P', representative='P',
                             if_proved={'~Q': ['P', '~Q'], 'R': ['P', 'R']}),
                        dict(id='Q', representative='P')], conjectures=[])
    trial = portfolio(engine, report)
    assert trial['search']['score'] == 2
    assert trial['answers'] == ['P', 'R', '~Q']
    links = dict(edges=[{'from': 'P', 'to': a, 'proof': 'lemma'} for a in ['~Q', 'R']],
                 dual_relations=[])
    report['conjectures'].append(dict(forbid=['a', 'b'], proofs={'P': {'certificate': 'checked'}}))
    attach_evidence(trial, report, links)
    assert trial['applications_checked']
    report['conjectures'][0]['forbid'].append('d')
    attach_evidence(trial, report, links)
    assert trial['unchecked_answers'] == trial['answers']


def test_unscored_joint_cell_and_screen_conflict():
    # A source carrying c gains neither a nor b individually. Together
    # the bans on ac and bc imply d via a ∨ b ∨ d.
    engine = Engine(VARS, [(1, 2, 4)], {'a': [A], 'b': [B], 'x': [C]},
                    [Question('P', (A, C)), Question('Q', (B, C)),
                     Question('cell', (D,), 'x'), Question('neg_cell', (('d', False),), 'x')], {})
    trial = portfolio(engine, EMPTY)
    assert trial['additional_simulated_answers'] == ['cell', '~neg_cell']
    assert trial['search']['score'] == 2
    expected = dict(carrier='x', positions=[1, 2], joint=True)
    assert trial['simulated_cell_support']['cell'] == expected
    assert trial['simulated_cell_support']['~neg_cell'] == expected
    for item in trial['selected']:
        assert 'cell' not in engine.close(forbidden=[(p, True) for p in item['forbid']]).answers
    screened = portfolio(engine, EMPTY, screens=[[C, ('d', False)]])
    assert screened['search']['score'] == 1
    assert len(screened['rejected']) == 1


def test_model_query_never_reuses_default_portfolio(tmp_path, monkeypatch, capsys):
    import gzip
    import json
    from pathlib import Path
    import sys

    monkeypatch.syspath_prepend(str(Path(__file__).resolve().parents[1] / 'tools'))
    import theory_guide

    links = dict(checked=True, edges=[], dual_relations=[])
    data = dict(variables=VARS, clauses=[], profiles={'a': [A], 'b': [B]}, guarded={}, known=[],
                consistency=['P'], without_direction=[], links=links, model_links=links,
                questions={'P': dict(facts=[])}, model_questions={'P': dict(facts=[A, B])})
    (tmp_path / 'engine.json.gz').write_bytes(gzip.compress(json.dumps(data).encode()))
    (tmp_path / 'guidance.json').write_text(json.dumps(dict(portfolio=dict(budget=5))))
    monkeypatch.setattr(sys, 'argv', ['guide', '--output', str(tmp_path), '--rank', 'portfolio',
                                      '--model', '--details'])
    theory_guide.main()
    result = json.loads(capsys.readouterr().out)
    assert result['context'] == 'single model'
    assert result['result']['unchecked_answers'] == ['~P']
    sys.argv.extend(['--screen', 'a,b', '--screen', '~a'])
    theory_guide.main()
    result = json.loads(capsys.readouterr().out)
    assert result['result']['answers'] == []
