from pathlib import Path

from topology_by_example.content import load_content
from topology_by_example.problem_terms import Shape
from topology_by_example.problem_transfers import activate, coverage, transfer
from topology_by_example.theory_engine import Engine, Question


def test_compound_transfer_reverses_assumptions_and_tracks_unused_inputs():
    content = load_content(Path(__file__).parent / 'fixtures/content')
    a, b, c = ('alpha', True), ('beta', True), ('gamma', False)
    conclusion = ('$nested', False)
    names = {'x': 'StrongerHypotheses', 'y': 'WeakerHypotheses'}
    shapes = {k: Shape('complex single prefix', True, facts)
              for k, facts in [('x', (a, c, conclusion)), ('y', (b, conclusion))]}
    proof, info = transfer(content, [], names, shapes, 'x', 'y', 'residual', {})
    assert (info['source'], info['target']) == ('y', 'x')
    assert info['unused'] == ['~gamma'] and info['dependencies']
    assert '(h : WeakerHypotheses) : StrongerHypotheses' in proof


def test_counterexample_polarity_both_directions():
    facts = (('a', True), ('b', False))
    questions = [Question('universal', facts, counterexample=True), Question('exists', facts)]
    engine = Engine({'a': 1, 'b': 2}, [], {}, questions, {})
    assert set(engine.close(assume=['universal']).answers) == {'universal', '~exists'}
    assert set(engine.close(assume=['~universal']).answers) == {'~universal', 'exists'}
    assert set(engine.close(witness=facts).answers) == {'~universal', 'exists'}
    assert set(engine.close(forbidden=facts).answers) == {'universal', '~exists'}


def test_contexts_preserve_links_without_upgrading_consistency_to_truth():
    records = {k: dict(logical_type='Type ' + t) for k, t in zip('PQRS', 'AABC')}
    data = dict(questions={k: dict(facts=[]) for k in records}, variables={'a': 1},
                clauses=[], profiles={'x': [('a', True)]}, guarded={}, consistency=['S'],
                known=[], links=dict(checked=True, edges=[], dual_relations=[]))
    items = [dict(kind='translation', key='P', universal=False, facts=[('a', True), ('@E', True)]),
             dict(kind='translation', key='S', universal=False, facts=[('a', True)]),
             dict(kind='identity', source='P', target='Q'),
             dict(kind='profile', source='S', target='P'),
             dict(kind='residual', source='~Q', target='R')]
    for item in items:
        item['certificate'] = {'file': 'Transfers.lean'}
    augmented = activate(data, items, records)
    engine = Engine.load(augmented)
    assert not engine.close().answers
    assert set(engine.close(assume=['S']).answers) == {'S'}
    assert set(engine.close(assume=['~P']).answers) == {'~P', '~Q'}
    assert set(engine.close(assume=['Q']).answers) == {'P', 'Q'}
    assert engine.close(assume=['Q']).profiles['P'] == {('a', True), ('@E', True)}
    assert len(augmented['reductions']['S']) == 2
    assert coverage(items, records, set(records))['zfc_linked'] == 2


def test_signed_equivalence_collapses_payoffs_but_retains_paths():
    from topology_by_example.theory_engine import guidance, snapshot

    links = dict(checked=True, edges=[{'from': 'P', 'to': '~Q'}, {'from': '~Q', 'to': 'P'},
                                    {'from': '~P', 'to': 'R'}], dual_relations=[])
    a, b = ('a', True), ('b', True)
    data = snapshot({'a': 1, 'b': 2}, [], {'x': [a], 'y': [b]}, {'P': [a, b]}, {},
                    ['P', 'Q', 'R'], {}, links, {}, [])
    report = guidance(data)
    hub = next(h for h in report['hubs'] if h['id'] == 'P')
    assert hub['equivalent_to'] == ['~Q']
    assert hub['if_disproved_distinct'] == 1
    lead, = report['conjectures']
    assert lead['distinct_questions'] == 2
    assert set(lead['answers']) == {'~P', 'Q', 'R'}
