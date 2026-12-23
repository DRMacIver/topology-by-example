"""Model reuse, exact cold replay, single-witness joins and proof screening."""
from contextlib import closing
from itertools import product
from pathlib import Path
import json
import subprocess
import sys

import pytest

sys.path.insert(0, str(Path(__file__).parents[1] / 'tools'))
from theory_pipeline import audit
from topology_by_example.content import load_content
from topology_by_example.discovery import IncrementalSAT, Store, changes, join, solve
from topology_by_example.harvesting import Certificate, Checker, cardinal_rules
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


def test_batch_failure_isolated_with_standard_axiom_check(monkeypatch, tmp_path):
    def fake(cmd, **kwargs):
        text = Path(cmd[-1]).read_text()
        assert 'assert_standard_axioms result' in text
        assert '-DwarningAsError=true' in cmd
        return subprocess.CompletedProcess(cmd, int('unproved' in text), '', 'diagnostic')
    monkeypatch.setattr(subprocess, 'run', fake)
    checker = Checker(tmp_path)
    checker.check([Certificate(k, (), k, 'result') for k in ('ok', 'unproved', 'alsoOk')], 'Test')
    assert sorted(checker.files) == ['alsoOk', 'ok']
    assert list(checker.errors) == ['unproved']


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


def test_cell_proposals_require_direction_and_checked_statement(monkeypatch, tmp_path):
    from types import SimpleNamespace
    from topology_by_example import harvesting
    from topology_by_example.content import space_row

    c = load_content(Path(__file__).parent / 'fixtures/content')
    c.spaces['s001'].values = {}
    c.spaces['s001'].lean = {'type': 'Toy.S', 'module': 'Toy'}
    cells = {str(i): ('s001', p) for i, p in enumerate(['beta', 'alpha', 'gamma', 'gamma'])}
    records = {str(i): SimpleNamespace(resolution=r, lean_declaration=f'Toy.d{i}')
               for i, r in enumerate(('disproved', 'proved', 'independent'))}
    monkeypatch.setattr(harvesting, 'catalogue_targets', lambda _: ({}, cells, records, []))
    idx = SimpleNamespace(declarations=[SimpleNamespace(name=r.lean_declaration, visibility='public',
                                                       module='Toy') for r in records.values()])
    checker = Checker(tmp_path)

    def check(batch, stem):
        assert [c.label for c in batch] == ['0', '1']
        assert '¬(ToyBeta Toy.S)' in batch[0].body
        checker.files['0'] = {'file': 'Cells.lean'}
        checker.errors['1'] = {'diagnostic': 'failed'}

    monkeypatch.setattr(checker, 'check', check)
    enriched, report = harvesting.harvest_cells(c, idx, checker)
    assert not c.spaces['s001'].values
    assert set(enriched.spaces['s001'].values) == {'beta'}
    assert not space_row(enriched, 's001').derivations['beta'].value
    assert report['omitted'] == {'2': 'independent'}
    assert report['open_cells'] == {'3': ('s001', 'gamma')}
    assert report['facts']['1']['certificate'] is None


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
    assert 'max_le' in large.proof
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
    assert 'Classical.byContradiction' in r.proof
    assert ('alpha', False) in propagate([r], [b])
    c.theorems.clear()
    _, body, _ = reconstruct(c, [a], [('beta', True)], extra=[r], universe=' u')
    assert '(X : Type u)' not in body
    assert 'Example.no ⟨X, inferInstance, h0, hx⟩' in body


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


def test_restricted_conjecture_requires_its_own_replay(monkeypatch, tmp_path):
    from theory_pipeline import check_conjectures

    content = load_content(Path(__file__).parent / 'fixtures' / 'content')
    lead = dict(forbid=['beta'], goals=['P', 'Q'], specialization=dict(forbid=['beta', 'alpha']))
    rows = {'P': [('beta', True), ('alpha', True)], 'Q': [('beta', True)]}
    checker = Checker(tmp_path)

    def accept(batch, stem):
        for cert in batch:
            checker.files[cert.label] = {'file': stem + '.lean'}

    monkeypatch.setattr(checker, 'check', accept)
    check_conjectures({'conjectures': [lead]}, content, rows, {'P': 'P', 'Q': 'Q'},
                      [], checker, {key: {} for key in rows})
    assert lead['applications_checked']
    extra = lead['specialization']
    assert not extra['applications_checked']
    assert extra['proofs']['P']['certificate']['file'] == 'Specializations.lean'
    assert 'No reconstruction' in extra['proofs']['Q']['error']


def test_error_parsed_pruning_skips_binary_bisection(monkeypatch, tmp_path):
    from topology_by_example.harvesting import render_with_spans

    certs = [Certificate(f'c{i}', (), f'theorem result : True := trivial -- {i}', 'result')
             for i in range(5)]
    bad_labels = {'c1', 'c3'}
    calls = []

    def fake(cmd, **kwargs):
        path = Path(cmd[-1])
        text = path.read_text()
        calls.append(path.name)
        _, spans, _ = render_with_spans(certs)
        errors = []
        for idx, line in enumerate(text.splitlines(), 1):
            for lbl in bad_labels:
                if f'-- {lbl[1:]}' in line:
                    errors.append(f'{path}:{idx}:1: error: boom {lbl}')
        return subprocess.CompletedProcess(cmd, int(bool(errors)), '', '\n'.join(errors))

    monkeypatch.setattr(subprocess, 'run', fake)
    checker = Checker(tmp_path)
    checker.check(certs, 'Prune')
    assert sorted(checker.files) == ['c0', 'c2', 'c4']
    assert sorted(checker.errors) == ['c1', 'c3']
    # Initial batch + 1 good batch + 2 single-suspect rechecks (not 9 bisection steps)
    assert len(calls) == 4


def test_parallel_sharding_deterministic(monkeypatch, tmp_path):
    from topology_by_example import harvesting

    certs = [Certificate(f'p{i:02d}', (f'Mod{i % 3}',), f'theorem result : True := trivial -- {i}', 'result')
             for i in range(40)]
    bad_set = {f'-- {i}' for i in (5, 19, 33)}

    def fake_run_lean(self, path: Path):
        text = path.read_text()
        errs = [f'{path}:{idx}:1: error: fail' for idx, l in enumerate(text.splitlines(), 1)
                if any(tag in l for tag in bad_set)]
        return subprocess.CompletedProcess([str(path)], int(bool(errs)), '', '\n'.join(errs))

    monkeypatch.setattr(harvesting.Checker, 'run_lean', fake_run_lean)
    monkeypatch.setattr(harvesting.Checker, '_effective_jobs', lambda self: 4)
    checker = Checker(tmp_path, jobs=4)
    checker.check(certs, 'Shard')
    assert sorted(checker.errors) == ['p05', 'p19', 'p33']
    assert len(checker.files) == 37


def test_pass_cache_hit_and_invalidation(monkeypatch, tmp_path):
    from topology_by_example import harvesting

    lib = tmp_path / 'lib'
    olean = lib / 'FakeMod.olean'
    olean.parent.mkdir(parents=True)
    olean.write_bytes(b'v1')
    assert_decl = lib / 'TopologyByExample/Crosswalk/AssertDecl.olean'
    assert_decl.parent.mkdir(parents=True)
    assert_decl.write_bytes(b'ad')
    monkeypatch.setattr(harvesting, 'LEAN_LIB_DIR', lib)

    cert = Certificate('cached', ('FakeMod',), 'theorem result : True := trivial', 'result')
    calls = []

    def fake_orig(cmd, **kwargs):
        calls.append(cmd[-1])
        return subprocess.CompletedProcess(cmd, 0, '', '')

    monkeypatch.setattr(harvesting, '_ORIG_SUBPROCESS_RUN', fake_orig)
    monkeypatch.setattr(harvesting.subprocess, 'run', fake_orig)
    monkeypatch.setattr(harvesting.Checker, '_resolve_lean_env',
                        lambda self: ('lean', {'LEAN_PATH': ''}))

    c1 = Checker(tmp_path / 'out', jobs=1)
    c1.check([cert], 'CacheTest')
    assert len(calls) == 1
    assert 'cached' in c1.files

    # Second Checker hits cache without running Lean.
    c2 = Checker(tmp_path / 'out', jobs=1)
    c2.check([cert], 'CacheTest2')
    assert len(calls) == 1
    assert 'cached' in c2.files

    # Changing .olean content/size invalidates the pass cache.
    olean.write_bytes(b'v2-bigger')
    c3 = Checker(tmp_path / 'out', jobs=1)
    c3.check([cert], 'CacheTest3')
    assert len(calls) == 2
    assert 'cached' in c3.files
