"""Study updates derive outcomes, preserve progress and reuse only matching work."""
from dataclasses import replace
import importlib.util
from itertools import product
import json
from pathlib import Path
import sys

import pytest
import yaml

from topology_by_example.content import load_content
from topology_by_example.construction_queries import load_study_inventory
from topology_by_example.open_problems import SolutionRecord

TOOLS = Path(__file__).parents[1] / 'tools'
sys.path.insert(0, str(TOOLS))
spec = importlib.util.spec_from_file_location('study_update', TOOLS / 'study_update.py')
module = importlib.util.module_from_spec(spec)
sys.modules[spec.name] = module
spec.loader.exec_module(module)

PROPS = ['alpha', 'beta', 'gamma']


@pytest.fixture
def toy():
    c = load_content(Path(__file__).parent / 'fixtures/content')
    c.spaces = {sid: c.spaces[sid] for sid in ('s001', 's011', 's110')}
    c.theorems = {tid: replace(t, status='lean') for tid, t in c.theorems.items()
                  if t.kind == 'transfer'}
    template = next(v for s in c.spaces.values() for v in s.values.values())
    for sid, bits in {'s001': '101', 's011': '011', 's110': '110'}.items():
        c.spaces[sid].values = {p: replace(template, space=sid, property=p,
            value='true' if b == '1' else 'false', status='lean') for p, b in zip(PROPS, bits)}
    return c


@pytest.fixture
def study(tmp_path):
    p = tmp_path / 'study.yaml'
    p.write_text(yaml.safe_dump({'id': 'toy-study', 'properties': PROPS}))
    return p


def inventory(out):
    return json.loads((out / 'inventory.json').read_text())


def witnessed(out):
    return {r['pattern'] for r in inventory(out)['rows'] if r['verified_witnesses']}


def run(study, out, toy, **kwargs):
    return module.update(study, out, content=toy, **kwargs)


@pytest.fixture
def proofs(monkeypatch):
    from topology_by_example import reconstruction

    facts = {
        'TBE-OP-0001': [('alpha', True), ('beta', True), ('gamma', True)],
        'TBE-OP-0002': [('beta', False)],
        'TBE-OP-0003': [('gamma', False)],
        'TBE-OP-0004': [('alpha', False), ('beta', False), ('gamma', True)],
    }
    records = {pid: SolutionRecord(pid, 'proved', '', '', 'Example.result') for pid in facts}
    records['TBE-OP-0004'] = replace(records['TBE-OP-0004'], side='disproved')
    monkeypatch.setattr(reconstruction, 'catalogue_rows', lambda _: (facts, records))
    return facts, records


def test_solution_seeds_survive_search_and_independent_replay(study, toy, tmp_path, proofs):
    recipe = 'sum(solution(tbe-op-0002), sum(s011, solution(tbe-op-0003)))'
    path, out = tmp_path / 'recipes.txt', tmp_path / 'run'
    path.write_text(f'solution(tbe-op-0001)\n{recipe}\nsolution(tbe-op-0004)\nsolution(tbe-op-0005)\n')
    first = run(study, out, toy, recipes_file=path, verify=True)
    assert witnessed(out) == {'101', '011', '110', '111', '000'}
    inv = inventory(out)
    assert recipe in inv['rows'][0]['verified_witnesses']
    assert inv['verified_named_patterns'] == 3
    assert {skip['recipe'] for skip in inv['skipped_recipes']} == {
        'solution(tbe-op-0004)', 'solution(tbe-op-0005)'}
    assert first['counts']['checked_patterns'] == 5
    assert not any(name.startswith('solution(') for name in toy.spaces)
    forged = inventory(out)
    forged['rows'][0]['verified_witnesses'] = ['solution(tbe-op-0001)']
    with pytest.raises(ValueError, match='wrong pattern'):
        module.verify_inventory(toy, forged)

    again = run(study, out, toy, recipes_file=path, verify=True)
    assert again['reused'] and again['counts']['checked_patterns'] == 5
    resumed = run(study, out, toy, search_steps=1, max_evaluations=100, verify=True)
    assert not resumed['restoration']['refreshed']
    assert resumed['counts']['checked_patterns'] == 8
    assert recipe in inventory(out)['rows'][0]['verified_witnesses']


def test_changed_solution_invalidates_cached_coverage_and_opportunities(study, toy, tmp_path, proofs):
    import study_opportunities

    facts, records = proofs
    path, out = tmp_path / 'recipes.txt', tmp_path / 'run'
    path.write_text('solution(tbe-op-0001)\n')
    run(study, out, toy, recipes_file=path, verify=True)
    facts['TBE-OP-0001'].pop()
    with pytest.raises(ValueError, match='stale'):
        study_opportunities.report(out, content=toy)
    result = run(study, out, toy, recipes_file=path, verify=True)
    assert not result['reused'] and '111' not in witnessed(out)
    assert inventory(out)['incomplete_witnesses']['solution(tbe-op-0001)'] == ['gamma']
    report = study_opportunities.report(out, content=toy)
    assert any(f['statement']['recipe'] == 'solution(tbe-op-0001)' for f in report['facts'])
    # Half awards are absent from catalogue_rows, as are missing awards.
    del records['TBE-OP-0001']
    result = run(study, out, toy, recipes_file=path)
    assert not result['reused']
    assert 'solution(tbe-op-0001)' not in inventory(out)['witness_recipes']


def test_in_place_award_edit_bypasses_content_memo(study, toy, tmp_path, proofs, monkeypatch):
    from topology_by_example import reconstruction

    facts, records = proofs

    def memoized(content):
        return content.__dict__.setdefault('_old_catalogue', (facts, records.copy()))

    monkeypatch.setattr(reconstruction, 'catalogue_rows', memoized)
    memoized(toy)
    path, out = tmp_path / 'recipes.txt', tmp_path / 'run'
    path.write_text('solution(tbe-op-0001)\n')
    run(study, out, toy, recipes_file=path, verify=True)
    assert '111' in witnessed(out)
    records['TBE-OP-0001'] = replace(records['TBE-OP-0001'], side='disproved')
    run(study, out, toy, recipes_file=path, verify=True)
    assert '111' not in witnessed(out)


def test_search_checkpoint_keeps_proof_leaves_before_materialization(study, toy, tmp_path, proofs):
    def interrupt(event):
        if event['phase'] == 'searching':
            raise KeyboardInterrupt

    path, out = tmp_path / 'recipes.txt', tmp_path / 'run'
    path.write_text('solution(tbe-op-0001)\n')
    with pytest.raises(KeyboardInterrupt):
        run(study, out, toy, recipes_file=path, progress=interrupt)
    assert not (out / 'recipes.json').exists()
    resumed = run(study, out, toy, verify=True)
    assert not resumed['restoration']['refreshed']
    assert '111' in witnessed(out)


def test_cli_cache_reloads_proved_seeds_without_recipe_argument(toy, tmp_path, proofs, monkeypatch):
    from topology_by_example import construct

    monkeypatch.setattr(construct, 'load_content', lambda _: toy)
    output = tmp_path / 'result.json'
    args = ['--query', 'alpha,beta,gamma', '--output', str(output),
            '--cache', str(tmp_path / 'cache.json'), '--max-evaluations', '0']
    construct.main([*args, '--recipe', 'solution(tbe-op-0001)'])
    construct.main(args)
    result = json.loads(output.read_text())
    assert not result['cache']['refreshed']
    assert result['results'][0]['recipe'] == 'solution(tbe-op-0001)'


def test_bare_proof_uses_only_the_unguarded_reconstruction_rules(study, toy, tmp_path, proofs):
    from topology_by_example.content import Condition

    facts, _ = proofs
    facts['TBE-OP-0001'] = [('alpha', True), ('gamma', True)]
    del toy.spaces['s001']  # Its signs would contradict the guarded rule.
    toy.conditions['nonempty'] = Condition('nonempty', toy.properties['alpha'].forms,
        'Nonempty X', (('gamma', True),), 'Toy.proof')
    rule = load_content(toy.root).theorems['alpha-implies-beta']
    toy.theorems[rule.id] = replace(rule, conditions=((None, 'nonempty'),))
    path, out = tmp_path / 'recipes.txt', tmp_path / 'run'
    path.write_text('solution(tbe-op-0001)\nsum(solution(tbe-op-0001), s110)\n')
    run(study, out, toy, recipes_file=path, verify=True)
    inv = inventory(out)
    assert inv['incomplete_witnesses']['solution(tbe-op-0001)'] == ['beta']
    row = next(r for r in inv['rows'] if r['pattern'] == '110')
    assert 'sum(solution(tbe-op-0001), s110)' in row['verified_witnesses']
    assert '111' not in witnessed(out)


@pytest.mark.parametrize('kind', ['inventory', 'recipes'])
def test_unreadable_seeds_remove_the_checked_status_of_the_previous_run(study, toy, tmp_path, kind):
    out, path = tmp_path / 'run', tmp_path / 'seeds'
    option = {'inventory_path' if kind == 'inventory' else 'recipes_file': path}
    path.write_text(json.dumps({'properties': PROPS, 'rows': []}) if kind == 'inventory' else 's110\n')
    assert run(study, out, toy, verify=True, **option)['counts']['checked_patterns'] == 3
    path.write_text('{' if kind == 'inventory' else 'sum(s110')
    with pytest.raises(ValueError):
        run(study, out, toy, verify=True, **option)
    saved = json.loads((out / 'run.json').read_text())
    assert saved['status'] == 'failed' and saved['error']
    assert saved['counts']['checked_patterns'] == 0
    assert saved['verification'] == {'status': 'not-checked'}


def test_saved_queries_require_ambient_even_for_complete_patterns(toy, tmp_path):
    path = tmp_path / 'old.json'
    del toy.spaces['s001'].values['gamma']
    path.write_text(json.dumps({'properties': PROPS[:2], 'ambient': ['gamma'], 'rows': [
        {'pattern': '11', 'verified_witnesses': ['s110']},
        {'pattern': '10', 'verified_witnesses': ['s001']},
        {'pattern': '01', 'verified_witnesses': ['s011']},
    ]}))
    loaded = load_study_inventory(toy, path)
    assert loaded.witnesses == {'01': 's011'}
    assert loaded.queries == ('alpha,beta,gamma', 'alpha,~beta,gamma')
    assert loaded.stale_witnesses[0]['conflicts'] == ['gamma']
    assert loaded.stale_witnesses[1]['missing'] == ['gamma']


def test_inventory_solutions_use_current_signs_and_no_ambient_defaults(study, toy, tmp_path, proofs):
    path, out = tmp_path / 'old.json', tmp_path / 'run'
    path.write_text(json.dumps({'properties': PROPS[:2], 'rows': [
        {'pattern': '00', 'verified_witnesses': ['solution(tbe-op-0001)']},
        {'pattern': '10', 'verified_witnesses': ['solution(tbe-op-0002)']},
    ]}))
    loaded = load_study_inventory(toy, path)
    assert len(loaded.stale_witnesses) == 2
    assert not loaded.witnesses
    study.write_text(yaml.safe_dump({'id': 'toy-study', 'properties': PROPS[:2], 'ambient': ['gamma']}))
    run(study, out, toy, inventory_path=path, verify=True)
    assert witnessed(out) == {'10', '01', '11'}
    assert inventory(out)['incomplete_witnesses']['solution(tbe-op-0002)'] == ['alpha', 'gamma']


def test_ambient_gaps_are_required_facts_and_cannot_hide_obstructions(study, toy, tmp_path, proofs):
    import study_opportunities

    facts, _ = proofs
    facts['TBE-OP-0001'].pop()
    path, out = tmp_path / 'recipes.txt', tmp_path / 'run'
    path.write_text('solution(tbe-op-0001)\nsolution(tbe-op-0002)\n')
    study.write_text(yaml.safe_dump({'id': 'toy-study', 'properties': PROPS[:2], 'ambient': ['gamma']}))
    run(study, out, toy, recipes_file=path, verify=True)
    result = study_opportunities.report(out, content=toy, max_missing_facts=1,
                                        auxiliary_properties=['gamma'])
    assert witnessed(out) == {'10', '01'}
    assert {tuple(b['statement']['all_required_facts']) for b in result['bundles']} == {('gamma',)}
    assert result['one_fact_row_ids'] == ['toy-study:11']
    assert all(o['statement']['ambient'] == ['gamma'] for o in result['obstructions'])
    assert any(o['row_ids'] == ['toy-study:11'] for o in result['obstructions'])
    assert result['auxiliary_constraints']['by_property'][0]['forced_true_count'] == 2


def test_projection_is_complete_even_when_seed_inventory_omits_or_refutes_rows(
        study, toy, tmp_path):
    seeds = tmp_path / 'suggestions.json'
    seeds.write_text(json.dumps({'properties': PROPS,
        'rows': [{'pattern': '111', 'verified_witnesses': ['s001']}],
        'source_refuted_rows': ['000', '110']}))
    out = tmp_path / 'run'
    result = run(study, out, toy, inventory_path=seeds)
    assert {r['pattern'] for r in inventory(out)['rows']} == {
        ''.join(bits) for bits in product('01', repeat=3)}
    assert witnessed(out) == {'101', '011', '110'}
    assert result['status'] == 'replayed' and not result['counts']['checked_patterns']


def test_spec_recipes_are_replayed_and_resolved_relative_to_spec(
        study, toy, tmp_path):
    saved = study.parent / 'saved.txt'
    saved.write_text('sum(sum(s001, s011), s110)\n')
    study.write_text(yaml.safe_dump({'id': 'toy-study', 'properties': PROPS, 'witness_file': 'saved.txt'}))
    out = tmp_path / 'run'
    run(study, out, toy)
    assert witnessed(out) == {'101', '011', '110', '000'}
    toy.theorems['sum-gamma'] = replace(toy.theorems['sum-gamma'], status='claimed')
    run(study, out, toy)
    assert witnessed(out) == {'101', '011', '110'}


def test_unchanged_update_skips_projection_search_and_generation(
        study, toy, tmp_path, monkeypatch):
    out = tmp_path / 'run'
    run(study, out, toy)
    before = (out / 'inventory.json').read_bytes()
    def unexpected(*args, **kwargs):
        pytest.fail('unchanged update repeated expensive work')
    monkeypatch.setattr(module, 'canonical_patterns', unexpected)
    monkeypatch.setattr(module, 'ConstructionSearch', unexpected)
    run(study, out, toy)
    assert (out / 'inventory.json').read_bytes() == before


def test_explicit_bounded_search_continues_saved_agenda(
        study, toy, tmp_path):
    out = tmp_path / 'run'
    run(study, out, toy, search_steps=1, max_evaluations=1, seconds=10)
    first = json.loads((out / 'search.json').read_text())['evaluations']
    run(study, out, toy, search_steps=1, max_evaluations=100, seconds=10)
    second = json.loads((out / 'search.json').read_text())['evaluations']
    assert second > first
    # Independent finite AND-closure of the three seed assignments.
    assert witnessed(out) == {'101', '011', '110', '001', '100', '010', '000'}
    assert '111' not in witnessed(out)


def test_new_recipe_file_invalidates_unchanged_shortcut(study, toy, tmp_path):
    out, recipes = tmp_path / 'run', tmp_path / 'extra.txt'
    recipes.write_text('s001\n')
    run(study, out, toy, recipes_file=recipes)
    recipes.write_text('sum(sum(s001, s011), s110)\n')
    run(study, out, toy, recipes_file=recipes)
    assert '000' in witnessed(out)


def test_new_canonical_operator_preserves_recipes_but_restarts_agenda(
        study, toy, tmp_path):
    out = tmp_path / 'run'
    run(study, out, toy, search_steps=1, max_evaluations=100, seconds=10)
    before = witnessed(out)
    toy.operators['another-sum'] = replace(toy.operators['sum'], id='another-sum')
    result = run(study, out, toy)
    assert witnessed(out) == before
    checkpoint = json.loads((out / 'search.json').read_text())
    assert checkpoint['operators'] == ['another-sum', 'sum']
    assert checkpoint['evaluations'] == 0
    assert result['restoration']['refreshed']


def test_input_output_overlap_is_rejected_without_overwriting_input(
        study, toy, tmp_path):
    before = study.read_bytes()
    with pytest.raises(ValueError):
        run(study, study.parent, toy)
    assert study.read_bytes() == before


def test_losing_all_witnesses_cannot_reuse_an_old_verified_bundle(
        study, toy, tmp_path):
    out = tmp_path / 'run'
    run(study, out, toy, verify=True)
    for space in toy.spaces.values():
        space.values.clear()
    changed = run(study, out, toy, verify=True)
    repeated = run(study, out, toy, verify=True)
    assert witnessed(out) == set()
    assert changed['counts']['checked_patterns'] == repeated['counts']['checked_patterns'] == 0
    assert repeated['status'] == 'checked'
    assert not (out / 'bundle/verification.json').exists()


@pytest.mark.parametrize('artifact', ['inventory.json', 'candidates.json'])
def test_changed_artifact_is_not_accepted_by_unchanged_fast_path(
        study, toy, tmp_path, artifact):
    out = tmp_path / 'run'
    run(study, out, toy)
    path = out / artifact
    path.write_text('[]' if artifact.endswith('.json') else '-- tampered proof\n')
    run(study, out, toy)
    assert witnessed(out) == {'101', '011', '110'}


def test_unmanaged_bundle_directory_is_preserved(study, toy, tmp_path):
    out = tmp_path / 'run'
    (out / 'bundle').mkdir(parents=True)
    old = out / 'bundle/manifest.json'
    old.write_text('personal data')
    with pytest.raises(ValueError, match='unmanaged'):
        run(study, out, toy)
    assert old.read_text() == 'personal data'


def test_smaller_model_limit_still_applies_on_cached_run(study, toy, tmp_path):
    out = tmp_path / 'run'
    run(study, out, toy)
    with pytest.raises(ValueError, match='limit'):
        run(study, out, toy, limit=2)


def test_context_changes_require_new_output_directory(study, toy, tmp_path):
    out = tmp_path / 'run'
    run(study, out, toy)
    before = (out / 'inventory.json').read_bytes()
    study.write_text(yaml.safe_dump({'id': 'toy-study', 'properties': list(reversed(PROPS))}))
    with pytest.raises(ValueError, match='context|properties'):
        run(study, out, toy)
    assert (out / 'inventory.json').read_bytes() == before


@pytest.mark.parametrize('key', ['assume', 'assumptions', 'axioms'])
def test_conditional_spec_is_rejected_without_silently_dropping_premises(
        study, toy, tmp_path, key):
    study.write_text(yaml.safe_dump({'id': 'toy-study', 'properties': PROPS, key: ['ch']}))
    with pytest.raises(ValueError, match='unconditional'):
        run(study, tmp_path / 'run', toy)


def test_output_lock_refuses_competing_writer(study, toy, tmp_path):
    import fcntl
    out = tmp_path / 'run'
    out.mkdir()
    with (out / '.lock').open('a') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        with pytest.raises(ValueError, match='in use'):
            run(study, out, toy)
    assert not (out / 'run.json').exists()
    run(study, out, toy)
    assert witnessed(out) == {'101', '011', '110'}



def test_verification_replays_every_row_without_source(study, tmp_path, toy):
    out = tmp_path / "run"
    result = run(study, out, toy, verify=True)
    assert result["status"] == "checked"
    assert result["counts"]["checked_patterns"] == len(witnessed(out))
    assert not list(out.rglob("*.lean"))
    forged = inventory(out)
    forged["rows"][0]["verified_witnesses"] = ["s001"]
    with pytest.raises(ValueError, match="wrong pattern"):
        module.verify_inventory(toy, forged)


def test_ambient_requires_positive_evidence_even_outside_projected_bits(study, toy, tmp_path):
    out = tmp_path / 'run'
    study.write_text(yaml.safe_dump({'id': 'toy-study', 'properties': PROPS[:2], 'ambient': ['gamma']}))
    run(study, out, toy, verify=True)
    assert witnessed(out) == {'10', '01'}
    forged = inventory(out)
    next(r for r in forged['rows'] if r['pattern'] == '11')['verified_witnesses'] = ['s110']
    with pytest.raises(ValueError, match='ambient'):
        module.verify_inventory(toy, forged)
    del toy.spaces['s001'].values['gamma']
    run(study, out, toy, verify=True)
    assert witnessed(out) == {'01'}
    assert inventory(out)['incomplete_witnesses']['s001'] == ['gamma']


def test_ambient_restricts_projection_and_cache_context(study, toy, tmp_path):
    out = tmp_path / 'run'
    spec = {'id': 'toy-study', 'properties': PROPS, 'ambient': ['alpha']}
    study.write_text(yaml.safe_dump(spec))
    run(study, out, toy, verify=True, limit=4, search_steps=1, max_evaluations=100)
    assert {r['pattern'] for r in inventory(out)['rows']} == {'100', '101', '110', '111'}
    assert witnessed(out) == {'100', '101', '110'}
    study.write_text(yaml.safe_dump({**spec, 'ambient': ['beta']}))
    with pytest.raises(ValueError, match='context'):
        run(study, out, toy)


@pytest.mark.parametrize('ambient', ['alpha', ['missing'], ['alpha', 'alpha'], [1]])
def test_invalid_ambient_is_rejected(study, toy, tmp_path, ambient):
    study.write_text(yaml.safe_dump({'id': 'toy-study', 'properties': PROPS, 'ambient': ambient}))
    with pytest.raises(ValueError, match='ambient'):
        run(study, tmp_path / 'run', toy)
