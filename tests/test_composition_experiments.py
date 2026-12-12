"""Small controls for the exploratory composition pipeline."""
from contextlib import closing
from pathlib import Path
import sqlite3
import sys

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
import composition_experiments as experiments
from topology_by_example.content import load_content
from topology_by_example.frontier import Theory


@pytest.fixture
def toy():
    return load_content(Path(__file__).parent / 'fixtures/content')


def test_incremental_chain_and_persistent_exclusion(toy):
    queries = {'chain': [('alpha', True), ('gamma', False)],
               'known': [('alpha', True), ('beta', False)], 'live': [('gamma', True)]}
    rules = [experiments.Rule('added', ('beta',), 'gamma', ''),
             experiments.Rule('duplicate', ('beta',), 'gamma', '')]
    with closing(Theory(toy)) as theory:
        initial, events, live = experiments.watch(theory, queries, rules)
        assert initial == ['known']
        assert events[0]['excluded'] == ['chain']
        assert events[1]['calls'] == 0
        assert live == {'live'}


def test_full_closure_before_join_and_same_witness_gaps(toy, tmp_path, monkeypatch):
    with closing(Theory(toy)) as theory:
        sources = {'a': {('alpha', True)}, 'b': {('gamma', True)}}
        goals = {'done': {('beta', True)}, 'one': {('beta', True), ('gamma', True)},
                 'two': {('alpha', True), ('gamma', True)}, 'blocked': {('beta', False)}}
        profiles = experiments.expand(theory, sources, toy.properties)
        matches, gaps = experiments.obligations(theory, profiles, goals)
    assert dict(matches) == {'done': ['a']}
    assert gaps['a', ('gamma', True)] == ['one', 'two']
    assert ('a', ('beta', False)) not in gaps
    monkeypatch.setattr(experiments, 'OUT', tmp_path)
    experiments.save_obligations(gaps, matches)
    with closing(sqlite3.connect(tmp_path / 'obligations.sqlite')) as db:
        assert db.execute("SELECT count(*) FROM gap WHERE goal = 'done'").fetchone() == (0,)
        assert db.execute("SELECT count(*) FROM gap WHERE source = 'a'").fetchone() == (2,)
        experiments.save_obligations({}, {})
        assert db.execute('SELECT count(*) FROM gap').fetchone() == (0,)


def test_contrapositive_and_no_unproved_transfers(toy):
    known = experiments.propagate(toy, [('beta', False)])
    assert ('alpha', False) in known
    assert ('gamma', False) not in known
    assert ('beta', False) not in experiments.propagate(toy, [('alpha', False)])


def test_exclusion_requires_every_literal():
    rule = experiments.Rule('test', ('alpha',), 'beta', 'test')
    with pytest.raises(ValueError, match='longer exclusion'):
        experiments.exclusion_rules([rule], [{'excluded': ['q']}], {'q': {('alpha', True)}})
