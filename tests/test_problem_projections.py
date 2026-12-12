from topology_by_example.problem_projections import GROUPABLE, projection
from topology_by_example.problem_terms import Dictionary
from topology_by_example.theory_engine import Engine, Question


def all_(args, body):
    for arg in reversed(args):
        body = ['all', arg, body, 'explicit']
    return body


def test_group_hypotheses_keep_only_underlying_space_facts():
    dictionary = Dictionary({'hausdorff': all_(['Type', ['TopologicalSpace', 0]], ['T2Space', 1, 0])})
    prefix = ['Type', ['Group', 0], ['TopologicalSpace', 1], ['IsTopologicalGroup', 2, 0, 1]]
    term = all_([*prefix, ['T2Space', 3, 1], ['GroupCondition', 4, 3]], 'Unknown')
    group, universal, facts, _, _ = projection(term, dictionary, {'hausdorff'})
    assert group and universal
    assert list(facts) == [(GROUPABLE, True), ('hausdorff', True)]
    assert projection(all_(prefix[:-1], 'Unknown'), dictionary, {}) is None


def test_projection_is_one_way_in_both_polarities():
    a, b = ('a', True), ('b', True)
    questions = [Question('group', (a, b), necessary_only=True),
                 Question('universal', (a, b), counterexample=True, necessary_only=True),
                 Question('plain', (a, b))]
    engine = Engine({'a': 1, 'b': 2}, [], {}, questions, {})
    assert set(engine.close(witness=[a, b]).answers) == {'plain'}
    assert set(engine.close(assume=['group']).answers) == {'group', 'plain'}
    assert set(engine.close(assume=['~universal']).answers) == {'~universal', 'plain'}
    assert set(engine.close(assume=['~group']).answers) == {'~group'}
    assert set(engine.close(assume=['universal']).answers) == {'universal'}
    assert set(engine.close(forbidden=[a, b]).answers) == {'universal', '~group', '~plain'}
    assert set(engine.open_rows(engine.close())) == {'plain'}
