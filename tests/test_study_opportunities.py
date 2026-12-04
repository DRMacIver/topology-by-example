"""Independent finite fixtures for hypothetical study opportunity reporting."""
from dataclasses import replace
import fcntl
from itertools import combinations, product
import json
from pathlib import Path
import random
import subprocess
import sys

import pytest
import yaml

sys.path.insert(0, str(Path(__file__).parents[1] / 'tools'))
import study_opportunities as module
import study_update
from topology_by_example.content import Axiom, Condition, Reference, SpaceCondition, load_content
from topology_by_example.sparse_studies import SOURCE_NAMES, input_digest

PROPS = ['alpha', 'beta', 'gamma']
PATTERNS = [''.join(bits) for bits in product('01', repeat=3)]


def rank(partials, **kwargs):
    return module.rank_opportunities(PROPS, PATTERNS, ['000'], partials,
        study='toy', consistent=lambda facts: True, **kwargs)


def partial(name='partial', values=None, conditions=()):
    return dict(recipe=name, values=values if values is not None else {'alpha': True}, conditions=conditions)


def test_exact_bundles_do_not_count_one_fact_as_the_whole_proof():
    result = rank([partial()], frontier_size=0)
    assert result['counts']['bundle_tasks'] == 4
    assert result['counts']['potential_row_union'] == 4
    assert result['counts']['one_fact_row_union'] == 0
    assert result['counts']['new_checked_patterns'] == 0
    assert result['recipe_alternatives'][0]['maximum_realized_rows_for_this_recipe'] == 1
    for bundle in result['bundles']:
        assert bundle['missing_fact_count'] == len(bundle['fact_ids']) == 2
        assert bundle['requires_every_fact']
        assert bundle['status'] == 'hypothetical'
        assert bundle['row_count'] == 1
    assert all(f['sufficient_alone_row_count'] == 0 and f['row_count'] == 2 for f in result['facts'])


def test_union_coverage_deduplicates_overlapping_recipe_targets():
    result = rank([partial('one', {'alpha': True, 'beta': True}),
                   partial('two', {'alpha': True, 'beta': True})])
    assert result['counts']['bundle_tasks'] == 4
    assert result['counts']['one_fact_row_union'] == 2
    assert result['by_missing_fact_count'][0]['recipe_count'] == 2
    assert result['by_missing_fact_count'][0]['distinct_row_count'] == 2
    assert result['counts']['fact_tasks'] == 4  # Different subjects are different statements.


def test_conditional_resolution_changes_priority_without_claiming_zfc_witnesses():
    result = rank([partial('one', {'alpha': True, 'beta': True})],
                  conditional_patterns=['000', '110', '110'])
    assert result['counts']['witnessed_patterns'] == 1
    assert result['counts']['conditionally_resolved_patterns'] == 1
    assert result['counts']['priority_resolved_patterns'] == 2
    assert result['counts']['unresolved_patterns'] == 6
    assert result['potential_row_ids'] == ['toy:111']
    strata = {s['literal']: s for s in result['strata']}
    assert strata['alpha']['witnessed_count'] == 0
    assert strata['alpha']['conditionally_resolved_count'] == 1
    assert all('toy:110' not in x['row_ids'] for x in result['obstructions'])
    assert all(x['statement']['assumptions'] == [] for x in result['facts'])
    with pytest.raises(ValueError, match='outside'):
        rank([], conditional_patterns=['not-a-pattern'])


def test_facts_are_deduplicated_by_exact_subject_sign_and_assumptions():
    result = rank([partial(' sum( a,b) '), partial('sum(a, b)')], assumptions=['ch'])
    assert result['counts']['partial_recipes'] == 1
    assert result['counts']['fact_tasks'] == 4
    statements = [x['statement'] for x in result['facts']]
    assert {x['recipe'] for x in statements} == {'sum(a, b)'}
    assert all(x['assumptions'] == ['ch'] for x in statements)
    assert {x['value'] for x in statements} == {False, True}
    with pytest.raises(ValueError, match='inconsistent'):
        rank([partial(), partial(values={'alpha': False})])


def test_consistency_receives_hidden_properties_and_established_conditions_and_memoizes():
    calls = []
    def consistent(facts):
        calls.append(facts)
        assert ('hidden', True) in facts and ('?nonempty', True) in facts
        return ('gamma', True) not in facts
    result = module.rank_opportunities(PROPS, PATTERNS, ['000'],
        [partial('one', {'alpha': True, 'beta': True, 'hidden': True}, ['nonempty']),
         partial('two', {'alpha': True, 'beta': True, 'hidden': True}, ['nonempty'])],
        study='toy', consistent=consistent)
    assert len(calls) == 2
    assert result['counts']['rejected_recipe_target_pairs'] == 2
    assert result['counts']['potential_row_union'] == 1
    assert result['potential_row_ids'] == ['toy:110']


def test_absent_consistency_callback_is_explicitly_unchecked():
    result = module.rank_opportunities(PROPS, PATTERNS, [], [partial()], study='toy')
    assert result['evidence']['consistency_filter'] == 'not-checked'
    assert all(b['consistency'] == 'not-checked' for b in result['bundles'])
    assert result['counts']['consistency_calls'] == 0


def test_partial_witnesses_suppress_false_frontier_and_bounds_do_not_drop_them():
    result = rank([partial(values={'alpha': True, 'beta': True})], max_missing_facts=0)
    assert result['counts']['bundle_tasks'] == 0
    assert result['counts']['recipes_over_missing_fact_bound'] == 1
    combos = [x['statement']['forbidden_combination'] for x in result['obstructions']]
    assert ['alpha'] not in combos and ['beta'] not in combos
    assert ['gamma'] in combos


def exhaustive_frontier(props, patterns, witnesses, max_size):
    assignments = [dict(zip(props, [b == '1' for b in p])) for p in patterns]
    def supports(row, combo):
        return all(row.get(p) == v for p, v in combo)
    def witnessed(combo):
        return any(supports(row, combo) for row in witnesses)
    result = set()
    for size in range(1, max_size + 1):
        for coords in combinations(props, size):
            for bits in product((False, True), repeat=size):
                combo = tuple(zip(coords, bits))
                if (any(supports(row, combo) for row in assignments) and not witnessed(combo)
                        and all(witnessed(combo[:i] + combo[i + 1:]) for i in range(size))):
                    result.add(tuple(p if v else '~' + p for p, v in combo))
    return result


def test_frontier_matches_independent_exhaustive_small_fixtures():
    for full in ([], ['000'], ['000', '111'], PATTERNS):
        part = [partial(values={'alpha': True, 'beta': False})]
        result = module.rank_opportunities(PROPS, PATTERNS, full, part, study='toy', top=1000)
        rows = [dict(zip(PROPS, [b == '1' for b in p])) for p in full] + [part[0]['values']]
        expected = exhaustive_frontier(PROPS, PATTERNS, rows, 3)
        assert {tuple(x['statement']['forbidden_combination']) for x in result['obstructions']} == expected
        for item in result['obstructions']:
            combo = [(x.removeprefix('~'), not x.startswith('~')) for x in item['statement']['forbidden_combination']]
            expected_ids = {'toy:' + p for p in PATTERNS if p not in full
                and all((p[PROPS.index(prop)] == '1') == value for prop, value in combo)}
            assert set(item['row_ids']) == expected_ids
            assert item['obstruction_clause'] == [('~' if value else '') + prop for prop, value in combo]


def test_query_filters_targets_but_frontier_minimality_stays_global():
    result = rank([partial(values={'alpha': True})], query=(('beta', True),))
    assert result['query'] == ['beta']
    assert result['selected_row_ids'] == ['toy:010', 'toy:011', 'toy:110', 'toy:111']
    assert all(r[5] == '1' for item in result['bundles'] for r in item['row_ids'])
    strata = {x['literal']: x for x in result['strata']}
    assert strata['alpha']['candidate_count'] == 4
    assert strata['~alpha']['witnessed_count'] == 1
    assert strata['alpha']['selected_unresolved_count'] == 2
    assert strata['~beta']['selected_unresolved_count'] == 0


def test_deterministic_bounded_output_and_exact_task_selection():
    parts = [partial('one'), partial('two', {'beta': False})]
    full = rank(parts, top=1000)
    bounded = rank(reversed(parts), top=1)
    assert bounded['counts'] == full['counts']
    assert bounded['facts'] == full['facts'][:1]
    assert bounded['bundles'] == full['bundles'][:1]
    assert bounded['omitted']['bundles'] == len(full['bundles']) - 1
    for kind in ['facts', 'bundles', 'obstructions']:
        for item in full[kind][:2]:
            selected = rank(parts, task=item['id'], top=0)
            assert selected['selected_task'] == item
            assert selected['facts'] == selected['bundles'] == selected['obstructions'] == []
    with pytest.raises(ValueError, match='not found'):
        rank(parts, task='nonexistent')


def test_bundle_targets_match_independent_finite_model_oracle():
    """Compare bitset ranking with concrete models, including hidden constraints."""
    rng = random.Random(291)
    props = ['alpha', 'beta', 'gamma', 'delta']
    names = [*props, 'hidden', '?nonempty']
    models = [dict(zip(names, bits)) for bits in product((False, True), repeat=len(names))
              if not (bits[4] and bits[0] and not bits[1])
              and not (bits[5] and bits[2] and not bits[3])]
    patterns = sorted({''.join(str(int(m[p])) for p in props) for m in models})
    def consistent(facts):
        return any(all(model[p] == value for p, value in facts) for model in models)
    for _ in range(30):
        witnessed = set(rng.sample(patterns, rng.randrange(5)))
        parts = []
        for index in range(6):
            model = rng.choice(models)
            known = rng.sample(props, rng.randrange(4))
            values = {p: model[p] for p in known}
            if rng.choice([False, True]):
                values['hidden'] = model['hidden']
            conditions = ['nonempty'] if model['?nonempty'] and rng.choice([False, True]) else []
            parts.append(partial('recipe' + str(index), values, conditions))
        bound = rng.randrange(1, 4)
        query = ((rng.choice(props), rng.choice([False, True])),)
        expected = set()
        for part in parts:
            if sum(p not in part['values'] for p in props) > bound:
                continue
            for pattern in patterns:
                target = dict(zip(props, [bit == '1' for bit in pattern]))
                if pattern in witnessed or any(target[p] != value for p, value in query):
                    continue
                if any(all(model[p] == value for p, value in part['values'].items())
                       and all(model['?' + cid] for cid in part['conditions'])
                       and all(model[p] == value for p, value in target.items()) for model in models):
                    expected.add((part['recipe'], 'toy:' + pattern))
        result = module.rank_opportunities(props, patterns, witnessed, parts, study='toy',
            consistent=consistent, frontier_size=0, max_missing_facts=bound, top=1000, query=query)
        actual = {(b['statement']['recipe'], b['row_ids'][0]) for b in result['bundles']}
        assert actual == expected
        assert set(result['potential_row_ids']) == {row for _, row in expected}
        assert result['counts']['potential_row_union'] == len({row for _, row in expected})


@pytest.mark.parametrize('kwargs', [dict(frontier_size=5), dict(max_missing_facts=9), dict(top=-1)])
def test_explicit_computational_bounds(kwargs):
    with pytest.raises(ValueError):
        rank([partial()], **kwargs)


@pytest.fixture
def saved_run(tmp_path, monkeypatch):
    c = load_content(Path(__file__).parent / 'fixtures/content')
    c.spaces = {name: c.spaces[name] for name in ['s001', 's011', 's110']}
    c.theorems = {}
    template = next(iter(c.spaces['s001'].values.values()))
    rows = {'s001': {'alpha': False, 'beta': False, 'gamma': False},
            's011': {'alpha': True, 'gamma': False},
            's110': {'alpha': False, 'beta': True, 'gamma': True}}
    for name, values in rows.items():
        c.spaces[name].values = {p: replace(template, space=name, property=p, value=str(v).lower(), status='lean')
                                for p, v in values.items()}
    def generate(content, properties, inventory, *, module_prefix, **kwargs):
        witnesses = [dict(pattern=r['pattern'], recipe=r['verified_witnesses'][0], proof_index=i)
                     for i, r in enumerate(r for r in inventory['rows'] if r['verified_witnesses'])]
        sources = {name: '-- synthetic source\n' for name in SOURCE_NAMES}
        from topology_by_example.sparse_studies import FORMAT
        prefix = module_prefix
        return sources, dict(format=FORMAT, status='generated-unchecked', input_sha256=input_digest(content),
            candidate_count=len(inventory['rows']), unresolved_candidate_count=len(inventory['rows'])-len(witnesses),
            lean={'module': prefix+'.StudyClassification', 'coverage': prefix+'.Classification.topology_cover',
                  'correctness': prefix+'.Classification.classify_correct', 'bounds': prefix+'.Classification.bounds'},
            declarations={'row': prefix+'.Witnesses.studyRow', 'realised': prefix+'.Witnesses.realisedRows',
                          'candidates': prefix+'.Candidates.candidates', 'witness_rows': prefix+'.Witnesses.witnessRows',
                          'classify': prefix+'.Classification.classify'},
            properties=properties, module_prefix=module_prefix, witnesses=witnesses, witness_count=len(witnesses),
            candidate_patterns=[r['pattern'] for r in inventory['rows']],
            source_sha256={name: __import__('hashlib').sha256(source.encode()).hexdigest() for name, source in sources.items()})
    monkeypatch.setattr(study_update, 'generate', generate)
    import study_certificate_bundle as bundle
    import study_interface_check
    monkeypatch.setattr(study_interface_check, 'render', lambda c, m: '-- synthetic interface\n')
    monkeypatch.setattr(bundle, '_lean_path', lambda lean, runner: '/warm/library')
    def snapshots(sources, manifest, interface, lean, lean_path, runner):
        snapshot = {'sha256': bundle.environment_digest(lean)}
        return snapshot, snapshot
    monkeypatch.setattr(bundle, '_snapshots', snapshots)
    spec = tmp_path / 'spec.yaml'
    spec.write_text(yaml.safe_dump(dict(id='toy', properties=PROPS)))
    lean = tmp_path / 'lean'
    lean.mkdir()
    for name in ['lean-toolchain', 'lake-manifest.json', 'lakefile.toml']:
        (lean / name).write_text(name)
    out = tmp_path / 'run'
    study_update.update(spec, out, content=c, lean_dir=lean)
    return out, c, lean, spec


def test_report_replays_partials_once_and_never_expands_or_compiles(saved_run, monkeypatch):
    out, c, lean, spec = saved_run
    def forbidden(*args, **kwargs):
        pytest.fail('report performed forbidden search/generation/compilation')
    monkeypatch.setattr(study_update, 'ConstructionSearch', forbidden)
    monkeypatch.setattr(study_update, 'canonical_patterns', forbidden)
    monkeypatch.setattr(study_update, 'generate', forbidden)
    monkeypatch.setattr(study_update, 'verify_bundle', forbidden)
    calls = []
    real = module.evaluate
    def counted(*args, **kwargs):
        calls.append(args[1])
        return real(*args, **kwargs)
    monkeypatch.setattr(module, 'evaluate', counted)
    result = module.report(out, content=c, lean_dir=lean)
    assert calls == ['s011']
    assert result['counts']['one_fact_row_union'] == 2
    assert result['provenance']['recorded_checked_patterns'] == 0
    assert result['counts']['new_checked_patterns'] == 0
    assert result['facts'][0]['reproduce_argv'][-2:] == ['--task', result['facts'][0]['id']]
    task = result['facts'][0]['id']
    selected = module.report(out, content=c, lean_dir=lean, top=0, task=task)
    assert selected['selected_task']['id'] == task


@pytest.mark.parametrize('artifact', ['inventory.json', 'candidates.json', 'recipes.json', 'search.json', 'bundle/AllWitnessRows.lean'])
def test_tampered_artifacts_are_rejected_before_replay(saved_run, artifact, monkeypatch):
    out, c, lean, spec = saved_run
    (out / artifact).write_text('tampered')
    monkeypatch.setattr(module, 'evaluate', lambda *args: pytest.fail('replayed tampered input'))
    with pytest.raises(ValueError, match='tampered'):
        module.report(out, content=c, lean_dir=lean)


def test_run_checksum_current_input_and_phase_are_checked(saved_run):
    out, c, lean, spec = saved_run
    original = (out / 'run.json').read_text()
    record = json.loads(original); record['counts']['discovered_patterns'] = 100
    (out / 'run.json').write_text(json.dumps(record))
    with pytest.raises(ValueError, match='checksum'):
        module.report(out, content=c, lean_dir=lean)
    (out / 'run.json').write_text(original)
    spec.write_text(spec.read_text() + '\n# changed input\n')
    with pytest.raises(ValueError, match='stale'):
        module.report(out, content=c, lean_dir=lean)


def test_incomplete_run_rejected(saved_run):
    out, c, lean, spec = saved_run
    record = study_update._load_run(out); record['phase'] = 'verifying'
    study_update._save_run(out, record)
    with pytest.raises(ValueError, match='completed'):
        module.report(out, content=c, lean_dir=lean)


def test_changed_in_memory_math_and_lean_environment_rejected(saved_run):
    out, c, lean, spec = saved_run
    c.spaces['s011'].values.pop('alpha')
    with pytest.raises(ValueError, match='stale'):
        module.report(out, content=c, lean_dir=lean)


def test_reader_does_not_race_a_writer(saved_run):
    out, c, lean, spec = saved_run
    with (out / '.lock').open('r') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        with pytest.raises(ValueError, match='in progress'):
            module.report(out, content=c, lean_dir=lean)


def test_output_cannot_replace_run_inputs_or_follow_symlink(saved_run, tmp_path):
    out, c, lean, spec = saved_run
    result = module.report(out, content=c, lean_dir=lean)
    for path in [out / 'inventory.json', spec, lean / 'new.json']:
        with pytest.raises(ValueError, match='overlaps'):
            module._write_report(path, result, lean)
    link = tmp_path / 'link.json'; link.symlink_to(spec)
    with pytest.raises(ValueError, match='symlink'):
        module._write_report(link, result, lean)
    path = tmp_path / 'report.json'
    module._write_report(path, result, lean)
    assert json.loads(path.read_text())['format'] == module.FORMAT


def test_hidden_fact_sat_filter_uses_recorded_canonical_theory(saved_run):
    out, c, lean, spec = saved_run
    template = next(iter(c.spaces['s011'].values.values()))
    c.properties['hidden'] = replace(c.properties['alpha'], id='hidden', name='Hidden', role='secondary')
    c.spaces['s011'].values['hidden'] = replace(template, property='hidden', value='true')
    base = load_content(Path(__file__).parent / 'fixtures/content').theorems['alpha-implies-beta']
    # hidden and beta would imply gamma, which is already known false here.
    # The ordinary unit propagator should already infer ~beta; use a three-way
    # missing context instead, so no single unknown value is derived initially.
    c.spaces['s011'].values.pop('gamma')
    c.theorems['hidden-rule'] = replace(base, id='hidden-rule', hypotheses=(('hidden', True), ('beta', True)),
                                       conclusion=('gamma', True), status='lean')
    study_update.update(spec, out, content=c, lean_dir=lean)
    result = module.report(out, content=c, lean_dir=lean)
    assert result['counts']['rejected_recipe_target_pairs'] == 1
    assert 'toy:110' not in result['potential_row_ids']
    assert 'toy:111' in result['potential_row_ids']


def test_established_condition_is_included_in_sat_filter(saved_run):
    out, c, lean, spec = saved_run
    base = load_content(Path(__file__).parent / 'fixtures/content').theorems['alpha-implies-beta']
    c.conditions['nonempty'] = Condition('nonempty', {}, 'Nonempty X')
    c.spaces['s011'].conditions['nonempty'] = SpaceCondition('nonempty', 'lean', 'Toy.nonempty')
    c.spaces['s011'].values.pop('gamma')
    c.theorems['guarded-rule'] = replace(base, id='guarded-rule', hypotheses=(('beta', True),),
        conclusion=('gamma', True), conditions=((None, 'nonempty'),), status='lean')
    study_update.update(spec, out, content=c, lean_dir=lean)
    result = module.report(out, content=c, lean_dir=lean)
    assert result['counts']['rejected_recipe_target_pairs'] == 1
    assert 'toy:110' not in result['potential_row_ids']


def mark_synthetic_checked(out, lean):
    """Explicit compiler/dependency doubles; no fixture claims mathematical evidence."""
    import study_certificate_bundle as bundle
    run = study_update._load_run(out)
    manifest = study_update._read(out / 'bundle/manifest.json')
    sources = {n: (out / 'bundle' / n).read_text() for n in SOURCE_NAMES}
    def compiler(command, **kwargs):
        if '-o' in command:
            Path(command[command.index('-o') + 1]).write_bytes(b'synthetic compiler output, not a proof')
        return subprocess.CompletedProcess(command, 0, '', '')
    evidence = bundle.verify_bundle(sources, manifest, out / 'bundle', lean_dir=lean,
                                    interface_source='-- synthetic interface\n', runner=compiler)
    run['status'] = 'lean-verified'
    run['verification'] = evidence
    run['counts']['checked_patterns'] = run['counts']['discovered_patterns']
    run['artifacts']['verification'] = study_update._artifact(out, 'bundle/verification.json')
    run['artifacts']['interface'] = study_update._artifact(out, 'bundle/CurrentInterface.lean')
    study_update._save_run(out, run)
    return evidence['olean_sha256']


def test_checked_run_requires_exact_compiled_artifacts_without_compiling(saved_run):
    out, c, lean, spec = saved_run
    compiled = mark_synthetic_checked(out, lean)
    assert module.report(out, content=c, lean_dir=lean)['provenance']['recorded_checked_patterns'] == 2
    (out / 'bundle' / next(iter(compiled))).write_text('tampered')
    with pytest.raises(ValueError, match='artifacts.*tampered'):
        module.report(out, content=c, lean_dir=lean)


@pytest.fixture
def conditional_run(saved_run, tmp_path, monkeypatch):
    import study_conditional
    out, c, lean, spec = saved_run
    c.axioms['a'] = Axiom('a', 'A', 'A', 'Cited relative consistency.', '', Path('/tmp/a'),
        lean='Toy.A', references=(Reference('toy', 'proof', note='consistency'),))
    for sid, space in c.spaces.items():
        space.lean = {'type': 'Toy.' + sid, 'module': 'Toy'}
        space.values = {p: replace(v, lean='Toy.' + sid + '_' + p, lean_proof=None)
                        for p, v in space.values.items()}
    c.spaces['s011'].requires = ('a',)
    template = c.spaces['s011'].values['alpha']
    c.spaces['s011'].values['beta'] = replace(template, property='beta', value='true', lean='Toy.beta')
    study_update.update(spec, out, content=c, lean_dir=lean)
    mark_synthetic_checked(out, lean)
    def compiler(command, **kwargs):
        if '-o' in command:
            Path(command[command.index('-o') + 1]).write_bytes(b'explicit synthetic compiler output')
        return subprocess.CompletedProcess(command, 0, '', '')
    verify = study_conditional.verify_witnesses
    monkeypatch.setattr(study_conditional, 'verify_witnesses',
                        lambda *a, **kw: verify(*a, **kw, runner=compiler))
    dest = tmp_path / 'conditional'
    extra_recipes = tmp_path / 'conditional-only-recipes.txt'
    extra_recipes.write_text('s011\n')
    study_conditional.update(spec, dest, content=c, lean_dir=lean, assumptions=[('a',)],
                             zfc_run=out, recipes_file=extra_recipes, verify=True)
    return out, c, lean, spec, dest


def test_report_validates_conditional_evidence_read_only_and_keeps_provenance(conditional_run, monkeypatch):
    import study_conditional
    out, c, lean, spec, dest = conditional_run
    def forbidden(*a, **kw):
        pytest.fail('conditional reporting invoked mutation or compilation')
    monkeypatch.setattr(study_conditional, 'update', forbidden)
    monkeypatch.setattr(study_conditional, 'verify_witnesses', forbidden)
    before = {p: p.read_bytes() for p in dest.rglob('*') if p.is_file()}
    result = module.report(out, content=c, lean_dir=lean, conditional_run=dest)
    assert result['counts']['witnessed_patterns'] == 2
    assert result['counts']['conditionally_resolved_patterns'] == 1
    assert result['counts']['priority_resolved_patterns'] == 3
    assert result['conditional_evidence']['checked_patterns'] == ['110']
    assert next(iter(result['conditional_evidence']['contexts'].values()))['assumptions'] == ['a']
    assert before == {p: p.read_bytes() for p in dest.rglob('*') if p.is_file()}
    for item in result['obstructions']:
        assert '--conditional-run' in item['reproduce_argv']
    with pytest.raises(ValueError, match='overlaps'):
        module._write_report(dest / 'inventory.json', result, lean)
    extra_recipes = dest.parent / 'conditional-only-recipes.txt'
    with pytest.raises(ValueError, match='overlaps'):
        module._write_report(extra_recipes, result, lean)
    assert extra_recipes.read_text() == 's011\n'


@pytest.mark.parametrize('damage', ['compiled', 'source', 'status'])
def test_conditional_damage_never_removes_a_target_from_priority(conditional_run, damage):
    import study_conditional
    out, c, lean, spec, dest = conditional_run
    directory = next(dest.glob('context-*'))
    if damage == 'compiled':
        (directory / 'ConditionalWitnesses.olean').write_bytes(b'tampered')
    elif damage == 'source':
        (directory / 'ConditionalWitnesses.lean').write_text('tampered')
    else:
        # A parent status/count alone never supplies the missing compiled proof.
        (directory / 'verification.json').unlink()
    result = module.report(out, content=c, lean_dir=lean, conditional_run=dest)
    assert result['counts']['conditionally_resolved_patterns'] == 0
    assert 'toy:110' in result['selected_row_ids']


def test_conditional_baseline_staleness_and_writer_are_rejected(conditional_run):
    import study_conditional
    out, c, lean, spec, dest = conditional_run
    with (dest / '.lock').open('r') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        with pytest.raises(ValueError, match='in progress'):
            module.report(out, content=c, lean_dir=lean, conditional_run=dest)
    saved = study_conditional._load(dest / 'run.json', study_conditional.FORMAT)
    saved['zfc_evidence']['sha256'] = 'wrong'
    study_conditional._save(dest / 'run.json', saved)
    with pytest.raises(ValueError, match='stale ZFC'):
        module.report(out, content=c, lean_dir=lean, conditional_run=dest)


def test_lower_status_hidden_facts_are_not_promoted(saved_run):
    out, c, lean, spec = saved_run
    template = next(iter(c.spaces['s011'].values.values()))
    c.properties['hidden'] = replace(c.properties['alpha'], id='hidden', name='Hidden', role='secondary')
    c.spaces['s011'].values['hidden'] = replace(template, property='hidden', value='true', status='claimed')
    c.spaces['s011'].values.pop('gamma')
    base = load_content(Path(__file__).parent / 'fixtures/content').theorems['alpha-implies-beta']
    c.theorems['hidden-rule'] = replace(base, id='hidden-rule', hypotheses=(('hidden', True), ('beta', True)),
                                       conclusion=('gamma', True), status='lean')
    study_update.update(spec, out, content=c, lean_dir=lean)
    result = module.report(out, content=c, lean_dir=lean)
    assert 'toy:110' in result['potential_row_ids']
    assert result['counts']['rejected_recipe_target_pairs'] == 0


def test_lean_pin_changes_invalidate_run(saved_run):
    out, c, lean, spec = saved_run
    (lean / 'lean-toolchain').write_text('a different pin')
    with pytest.raises(ValueError, match='stale'):
        module.report(out, content=c, lean_dir=lean)


def test_forced_auxiliary_properties_pure_helper():
    # Toy theory: alpha => aux_a, aux_b => ~beta, and aux_c is unconstrained.
    def consistent(facts):
        d = dict(facts)
        if d.get('alpha') is True and d.get('aux_a') is False:
            return False
        if d.get('beta') is True and d.get('aux_b') is True:
            return False
        return True

    summary = module.forced_auxiliary_properties(
        consistent, PROPS, ['010', '100', '110'], ['aux_a', 'aux_b', 'aux_c'], study='toy',
    )
    assert summary['row_count'] == 3
    assert summary['by_row'] == {
        'toy:010': ['~aux_b'],
        'toy:100': ['aux_a'],
        'toy:110': ['aux_a', '~aux_b'],
    }
    by_prop = {entry['property']: entry for entry in summary['by_property']}
    assert by_prop['aux_a']['forced_true_count'] == 2
    assert by_prop['aux_a']['forced_false_count'] == 0
    assert by_prop['aux_a']['free_count'] == 1
    assert by_prop['aux_b']['forced_true_count'] == 0
    assert by_prop['aux_b']['forced_false_count'] == 2
    assert by_prop['aux_c']['forced_count'] == 0
    assert [e['property'] for e in summary['by_property']] == ['aux_a', 'aux_b', 'aux_c']

    with pytest.raises(ValueError, match='outside study properties'):
        module.forced_auxiliary_properties(consistent, PROPS, ['100'], ['alpha'], study='toy')


def test_report_auxiliary_summary_from_recorded_implications(saved_run):
    out, c, lean, spec = saved_run
    c.properties['hidden'] = replace(c.properties['alpha'], id='hidden', name='Hidden', role='secondary')
    base = load_content(Path(__file__).parent / 'fixtures/content').theorems['alpha-implies-beta']
    # hidden and beta => gamma, so any row with beta=True and gamma=False forces ~hidden.
    c.theorems['hidden-rule'] = replace(base, id='hidden-rule', hypotheses=(('hidden', True), ('beta', True)),
                                       conclusion=('gamma', True), status='lean')
    study_update.update(spec, out, content=c, lean_dir=lean)

    plain = module.report(out, content=c, lean_dir=lean)
    assert 'auxiliary_constraints' not in plain

    with_aux = module.report(out, content=c, lean_dir=lean, include_auxiliary=True)
    aux = with_aux['auxiliary_constraints']
    assert aux['auxiliary_properties'] == ['hidden']
    assert aux['by_row']['toy:010'] == ['~hidden']
    assert aux['by_row']['toy:110'] == ['~hidden']
    assert aux['by_row']['toy:100'] == []
    assert aux['by_property'][0]['property'] == 'hidden'
    assert aux['by_property'][0]['forced_false_count'] == 2

    with pytest.raises(ValueError, match='unknown auxiliary'):
        module.report(out, content=c, lean_dir=lean, auxiliary_properties=['missing'])
