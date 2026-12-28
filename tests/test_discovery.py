"""Model reuse, exact cold replay, single-witness joins and proof screening."""
from contextlib import closing
from hashlib import sha256
from itertools import product
from pathlib import Path
import json
import sqlite3
import sys

import pytest

sys.path.insert(0, str(Path(__file__).parents[1] / 'tools'))
from theory_pipeline import audit
from topology_by_example.content import load_content
from topology_by_example.discovery import IncrementalSAT, Store, changes, join, solve
from topology_by_example.harvesting import cardinal_rules
from topology_by_example.reconstruction import Rule


def test_saved_models_rechecked_and_unsat_reused_on_addition():
    variables = {'a': 1, 'b': 2}
    with closing(IncrementalSAT(variables, [])) as sat:
        assert sat.model([('a', True)]) is not None
        assert sat.model([('a', True), ('a', False)]) is None
        assert sat.model([('a', False)]) is not None
        warm = json.loads(json.dumps(sat.snapshot()))
    with closing(IncrementalSAT(variables, [(-1,)], warm)) as sat:
        assert sat.model([('a', True)]) is None
        assert sat.model([('a', True), ('a', False)]) is None
        assert sat.model([('a', False)]) is not None
        assert (sat.hits, sat.calls) == (2, 1)
        extended = sat.snapshot()
    with closing(IncrementalSAT(variables, [], extended)) as sat:
        assert sat.model([('a', True)]) is not None
        assert sat.hits == 0
    with closing(IncrementalSAT({'b': 1, 'a': 2}, [(-1,)], extended)) as sat:
        assert sat.model([('a', True)]) is not None
        assert sat.hits == 0


def test_closure_matches_cold_theory_across_insertions_and_retractions():
    content = load_content(Path(__file__).parent / 'fixtures/content')
    goals = {str(i): set(zip(content.properties, bits))
             for i, bits in enumerate(product([False, True], repeat=3))}
    sources = {'empty': set(), 'a': {('alpha', True)}, 'g': {('gamma', True)}}
    rule = Rule('signed', (('beta', True),), ('gamma', False), 'proof', ())
    prev = None
    results = []
    for rules in ([], [rule], [rule], []):
        state, prev, stats = solve(content, rules, goals, sources, prev)
        audit(content, rules, goals, sources, state)
        results.append(state)
        if len(results) == 3:
            assert stats['solves'] == 0
    assert results[0] == results[3]
    assert results[1] == results[2]
    assert changes(results[0], results[1])['added']['a'] == [('gamma', False)]
    assert changes(results[1], results[3])['lost']['a'] == [('gamma', False)]


def test_snapshot_refresh_and_tamper(tmp_path):
    a, b = ('a', True), ('b', True)
    matches, gaps = join({'first': {a}, 'second': {b}}, {'one': {a}, 'two': {a, b},
                                                       'three': {a, ('b', False)}}, ['a', 'b'])
    assert matches == {'one': ['first']}
    assert len(gaps) == 3
    with closing(Store(tmp_path / 'state.sqlite')) as store:
        store.save({'x': [1]}, gaps)
        assert store.get('x') == [1]
        assert store.db.execute('SELECT count(*) FROM gap').fetchone() == (3,)
        store.db.execute("UPDATE snapshot SET payload='[]'")
        assert store.get('x') is None
        store.save({'y': []}, [])
        assert store.get('x') is None
        assert store.db.execute('SELECT count(*) FROM gap').fetchone() == (0,)


def test_snapshot_outgrows_record_limit_and_replaces_legacy_text(tmp_path):
    path = tmp_path / 'state.sqlite'
    models = {f'{i},2,3,4,5': [1 << 394, None] for i in range(400)}
    assert len(json.dumps(models)) > 4096
    with closing(Store(path)) as store:
        store.db.execute('INSERT INTO snapshot VALUES(?,?,?)',
                         ('models', '[42]', sha256(b'[42]').hexdigest()))
        assert store.get('models') == [42]
        store.db.setlimit(sqlite3.SQLITE_LIMIT_LENGTH, 4096)
        store.save({'models': models}, [])
    with closing(Store(path)) as store:
        assert store.get('models') == models
        store.db.execute('UPDATE snapshot SET payload=?', (b'damaged',))
        assert store.get('models') is None


def test_cardinal_transitivity_and_retention_of_guards():
    rules = list(cardinal_rules("""
theorem left (X : Type u) [TopologicalSpace X] : density X ≤ intermediate X := by
theorem right (X : Type u) [TopologicalSpace X] : intermediate X ≤ weight X := by
theorem guarded (X : Type u) [TopologicalSpace X] [T2Space X] : weight X ≤ card X := by
theorem count [T2Space X] (hw : weight X ≤ (ℵ₀ : Cardinal.{u})) : card X ≤ (𝔠 : Cardinal.{u}) := by
"""))
    assert {r.source for r in rules} == {'right / left', 'guarded', 'guarded / right / left', 'count'}
    chain = next(r for r in rules if r.source == 'guarded / right / left')
    assert chain.premises == (('countable', True), ('t2', True))
    assert chain.conclusion == ('separable', True)
    guarded = next(r for r in rules if r.source == 'guarded')
    assert guarded.premises == (('countable', True), ('t2', True))
    assert guarded.conclusion == ('second-countable', True)
    assert rules[-1].premises == (('t2', True), ('second-countable', True))


def test_guarded_paths_keep_incomparable_hypotheses_and_terminate_on_cycles():
    source = """
theorem first (X : Type u) [TopologicalSpace X] [T1Space X] : middle X ≤ card X := by
theorem alternate (X : Type u) [TopologicalSpace X] [RegularSpace X] : middle X ≤ card X := by
theorem cycle (X : Type u) [TopologicalSpace X] : card X ≤ middle X := by
theorem endPath (X : Type u) [TopologicalSpace X] : extent X ≤ middle X := by
theorem ignore (X : Type u) [TopologicalSpace X] [Unknown X] : extent X ≤ card X := by
"""
    rules = list(cardinal_rules(source))
    assert {r.premises for r in rules} == {
        (('countable', True), ('t1', True)), (('countable', True), ('regular', True))}
    assert all(r.conclusion == ('countable-extent', True) for r in rules)
    source += 'theorem direct (X : Type u) [TopologicalSpace X] : extent X ≤ card X := by\n'
    direct, = cardinal_rules(source)
    assert direct.source == 'direct'


def test_maxima_and_powers_respect_cutoffs_and_unknown_binders():
    source = """
theorem combine (X : Type u) [TopologicalSpace X] : weight X ≤ max (card X) (character X) := by
theorem bound (X : Type u) [TopologicalSpace X] [T0Space X] : card X ≤ (2 : Cardinal.{u}) ^ weight X := by
theorem twice (X : Type u) [TopologicalSpace X] [T2Space X] :
    card X ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ density X) := by
theorem bad (X : Type u) [TopologicalSpace X] (x : X) : card X ≤ (2 : Cardinal.{u}) ^ weight X := by
"""
    rules = list(cardinal_rules(source))
    assert len(rules) == 5
    large = next(r for r in rules if r.conclusion == ('weight-at-most-c', True))
    assert large.premises == (('cardinality-at-most-c', True), ('first-countable', True))
    assert large.source == 'combine'
    assert {r.premises for r in rules if r.conclusion == ('cardinality-at-most-2-to-c', True)} == {
        (('t0', True), ('weight-at-most-c', True)), (('t2', True), ('separable', True))}


def test_disproof_with_negative_last_literal_keeps_small_universe():
    from topology_by_example.harvesting import exclusion_rule
    from topology_by_example.reconstruction import propagate, reconstruct

    c = load_content(Path(__file__).parent / 'fixtures/content')
    for p in c.properties.values():
        p.lean = p.id.capitalize() + ' X'
    a, b = ('alpha', True), ('beta', False)
    r = exclusion_rule('row', [a, b], 'Example.no', 'Example')
    assert r.forbidden == (a, b)
    assert r.conclusion == ('beta', True) and r.small_only
    assert ('alpha', False) in propagate([r], [b])
    c.theorems.clear()
    trace = reconstruct(c, [a], [('beta', True)], extra=[r])
    assert trace.steps == ((('beta', True), r),)
    assert r.reference == 'Example.no'


def test_link_statement_direction_must_agree_with_catalogue():
    from types import SimpleNamespace
    from topology_by_example.problem_links import MODULE, consequences, link_proofs, read_links

    a, b = 'TBE-OP-0001', 'TBE-OP-0002'
    names = {a: 'P', b: 'Q'}
    d = SimpleNamespace(name=MODULE + '.implies0001_0002',
                        statement='public theorem implies0001_0002 : P → Q')
    report = read_links(names, [d])
    assert link_proofs(report)['~' + b, '~' + a] == d.name
    assert consequences(report, {a: 'independent'})['new_consequences'] == {}
    with pytest.raises(ValueError):
        read_links({a: 'Q', b: 'P'}, [d])
