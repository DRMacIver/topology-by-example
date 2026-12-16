import pytest

from topology_by_example.problem_parameters import in_model, specialise, split_prefix
from topology_by_example.problem_transfers import activate
from topology_by_example.theory_engine import Engine


def test_parameter_scope_and_admissible_instances():
    tail = ['all', 'Type', ['all', ['TopologicalSpace', 0], ['P', 1, 0, 2]]]
    assert split_prefix(['all', 'Nat', tail]) == (['Nat'], tail)
    assert specialise(['Cardinal', ['LE.le', 'Cardinal', 'inst', 'Cardinal.aleph0', 0]]) == (
        ['(ℵ₀ : Cardinal.{0})', 'le_rfl'], None)
    assert specialise(['Cardinal', ['LT.lt', 'Cardinal', 'inst', 'Cardinal.aleph0', 0]]) is None
    assert specialise(['UnrecognisedAxiom']) is None


def test_model_transfer_never_changes_unconditional_closure():
    records = {k: dict(logical_type='Type ' + t) for k, t in zip('PQRS', 'AABC')}
    a, b = ('a', True), ('b', True)
    data = dict(questions={k: dict(facts=[]) for k in records}, variables={'a': 1, 'b': 2},
                clauses=[], profiles={}, guarded={'z assuming ch': [a], 'x assuming ~ch': [b]},
                consistency=['S'], known=[], links=dict(checked=True, dual_relations=[],
                    edges=[{'from': 'S', 'to': 'P', 'proof': 'previous'}]))
    items = [dict(kind='translation', key='S', facts=[a], universal=False),
             dict(kind='translation', key='Q', facts=[b], universal=False),
             dict(kind='projection', key='R', requires='ch', facts=[b], universal=False)]
    augmented = activate(data, [dict(item, certificate={'file': 'checked'}) for item in items], records)
    assert not Engine.load(augmented).close().answers
    assert Engine.load(augmented).close(assume=['S']).answers.keys() == {'S'}
    ch = Engine.load(in_model(augmented, 'ch'))
    assert ch.close().answers.keys() == {'S', 'P'}
    assert ch.close(assume=['R']).answers.keys() == {'P', 'Q', 'R', 'S'}
    assert Engine.load(in_model(augmented, '~ch')).close().answers.keys() == {'Q'}
    assert not Engine.load(in_model(augmented)).close().answers
    assert not Engine.load(augmented).close().answers
    with pytest.raises(ValueError, match='Unknown context'):
        in_model(augmented, 'ch,~ch')


def test_parameter_transfer_cannot_drop_its_guard():
    from contextlib import closing
    from types import SimpleNamespace

    from topology_by_example.discovery import IncrementalSAT
    from topology_by_example.problem_terms import Dictionary
    from topology_by_example.problem_transfers import parameter_transfers

    body = ['all', 'Type', ['all', ['TopologicalSpace', 0], ['P', 1, 0]]]
    terms = {'plain': body, 'ch': ['all', 'CH', body], 'other': ['all', 'MA', body]}
    dictionary = Dictionary({'p': body})
    shapes = {k: dictionary.describe(t) for k, t in terms.items()}
    with closing(IncrementalSAT({'p': 1}, [])) as sat:
        pairs = list(parameter_transfers(SimpleNamespace(properties={'p'}), [], shapes,
                                         terms, dictionary, sat))
    assert {(i['source'], i['target']) for i in pairs} == {('plain', 'ch'), ('plain', 'other')}
    assert {tuple(i['binders']) for i in pairs} == {('CH',), ('MA',)}
    assert all(i['instantiated'] == 0 for i in pairs)
