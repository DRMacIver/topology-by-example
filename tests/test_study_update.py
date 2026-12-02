"""Study updates derive outcomes, preserve progress and reuse only matching work.

The compiler and proof renderer are simulated here; real canonical generation and
Lean checking are exercised by the coordinator's complete-study acceptance run.
"""
from dataclasses import replace
import hashlib
import importlib.util
from itertools import product
import json
from pathlib import Path
import sys

import pytest
import yaml

from topology_by_example.content import load_content
from topology_by_example.sparse_studies import input_digest, json_digest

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


@pytest.fixture
def renderers(monkeypatch):
    calls = {'generate': 0, 'verify': 0}

    def generate(content, properties, inventory, *, module_prefix, **kwargs):
        calls['generate'] += 1
        candidates = sorted(row['pattern'] for row in inventory['rows'])
        witnesses = [{'pattern': row['pattern'], 'recipe': row['verified_witnesses'][0],
                      'proof_index': i}
                     for i, row in enumerate(r for r in inventory['rows'] if r['verified_witnesses'])]
        payload = json.dumps([properties, candidates, witnesses], sort_keys=True)
        sources = {name: '-- simulated proof of ' + name + '\n-- ' + payload + '\n'
                   for name in ('CandidateCoverage.lean', 'AllWitnessRows.lean', 'StudyClassification.lean')}
        manifest = {'status': 'generated-unchecked', 'module_prefix': module_prefix,
            'properties': properties, 'input_sha256': input_digest(content),
            'candidate_patterns': candidates, 'witnesses': witnesses,
            'candidate_count': len(candidates), 'witness_count': len(witnesses),
            'unresolved_candidate_count': len(candidates) - len(witnesses),
            'source_sha256': {n: hashlib.sha256(s.encode()).hexdigest() for n, s in sources.items()}}
        return sources, manifest

    def verify(sources, manifest, output_dir, **kwargs):
        calls['verify'] += 1
        # A fake compiler is deliberately a test boundary, never a real proof.
        p = Path(output_dir) / 'verification.json'
        proof = json_digest({k: v for k, v in manifest.items() if k != 'input_sha256'})
        identity = {'manifest_sha256': json_digest(manifest), 'proof_sha256': proof}
        old = json.loads(p.read_text()) if p.exists() else {}
        result = {'status': 'lean-verified', 'identity': identity,
                  'reused': old.get('identity', {}).get('proof_sha256') == proof, 'checks': [{'returncode': 0}]}
        p.write_text(json.dumps(result))
        (Path(output_dir) / 'CurrentInterface.lean').write_text(kwargs['interface_source'])
        return result

    monkeypatch.setattr(module, 'generate', generate)
    monkeypatch.setattr(module, 'verify_bundle', verify)
    monkeypatch.setattr(module, 'render_interface', lambda c, m: '-- simulated interface\n')
    return calls


def inventory(out):
    return json.loads((out / 'inventory.json').read_text())


def witnessed(out):
    return {r['pattern'] for r in inventory(out)['rows'] if r['verified_witnesses']}


def run(study, out, toy, **kwargs):
    return module.update(study, out, content=toy, **kwargs)


def test_projection_is_complete_even_when_seed_inventory_omits_or_refutes_rows(
        study, toy, tmp_path, renderers):
    seeds = tmp_path / 'suggestions.json'
    seeds.write_text(json.dumps({'properties': PROPS,
        'rows': [{'pattern': '111', 'verified_witnesses': ['s001']}],
        'source_refuted_rows': ['000', '110']}))
    out = tmp_path / 'run'
    result = run(study, out, toy, inventory_path=seeds)
    assert {r['pattern'] for r in inventory(out)['rows']} == {
        ''.join(bits) for bits in product('01', repeat=3)}
    assert witnessed(out) == {'101', '011', '110'}
    assert renderers['verify'] == 0
    assert 'lean-verified' not in json.dumps(result)


def test_spec_recipes_are_replayed_and_resolved_relative_to_spec(
        study, toy, tmp_path, renderers):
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
        study, toy, tmp_path, renderers, monkeypatch):
    out = tmp_path / 'run'
    run(study, out, toy)
    before = (out / 'inventory.json').read_bytes()
    def unexpected(*args, **kwargs):
        pytest.fail('unchanged update repeated expensive work')
    monkeypatch.setattr(module, 'canonical_patterns', unexpected)
    monkeypatch.setattr(module, 'ConstructionSearch', unexpected)
    monkeypatch.setattr(module, 'generate', unexpected)
    run(study, out, toy)
    assert (out / 'inventory.json').read_bytes() == before
    assert renderers == {'generate': 1, 'verify': 0}


def test_verification_requested_after_generation_and_reuses_matching_artifacts(
        study, toy, tmp_path, renderers):
    out = tmp_path / 'run'
    run(study, out, toy)
    first = run(study, out, toy, verify=True)
    assert 'lean-verified' in json.dumps(first)
    second = run(study, out, toy, verify=True)
    assert 'lean-verified' in json.dumps(second)
    assert renderers == {'generate': 1, 'verify': 2}


def test_explicit_bounded_search_continues_saved_agenda(
        study, toy, tmp_path, renderers):
    out = tmp_path / 'run'
    run(study, out, toy, search_steps=1, max_evaluations=1, seconds=10)
    first = json.loads((out / 'search.json').read_text())['evaluations']
    run(study, out, toy, search_steps=1, max_evaluations=100, seconds=10)
    second = json.loads((out / 'search.json').read_text())['evaluations']
    assert second > first
    # Independent finite AND-closure of the three seed assignments.
    assert witnessed(out) == {'101', '011', '110', '001', '100', '010', '000'}
    assert '111' not in witnessed(out)


def test_new_recipe_file_invalidates_unchanged_shortcut(study, toy, tmp_path, renderers):
    out, recipes = tmp_path / 'run', tmp_path / 'extra.txt'
    recipes.write_text('s001\n')
    run(study, out, toy, recipes_file=recipes)
    recipes.write_text('sum(sum(s001, s011), s110)\n')
    run(study, out, toy, recipes_file=recipes)
    assert '000' in witnessed(out)
    assert renderers['generate'] == 2


def test_redundant_recipe_preserves_identical_checked_proofs(study, toy, tmp_path, renderers):
    out, recipes = tmp_path / 'run', tmp_path / 'extra.txt'
    recipes.write_text('s001\n')
    first = run(study, out, toy, recipes_file=recipes, verify=True)
    assert not first['verification']['reused']
    # A second recipe for an existing row changes the seed set, but the shorter
    # original witness is still selected and the generated proofs are identical.
    before = (out / 'bundle/manifest.json').read_bytes()
    recipes.write_text('s001\nsum(s001, s001)\n')
    second = run(study, out, toy, recipes_file=recipes, verify=True)
    assert (out / 'bundle/manifest.json').read_bytes() == before
    assert 'sum(s001, s001)' in inventory(out)['witness_recipes']
    assert second['verification']['reused']
    assert renderers == {'generate': 2, 'verify': 2}


def test_new_canonical_operator_preserves_recipes_but_restarts_agenda(
        study, toy, tmp_path, renderers):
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


def test_failed_generation_keeps_search_progress_for_recovery(
        study, toy, tmp_path, renderers, monkeypatch):
    out = tmp_path / 'run'
    renderer = module.generate
    def interrupted(*args, **kwargs):
        raise KeyboardInterrupt
    monkeypatch.setattr(module, 'generate', interrupted)
    with pytest.raises(KeyboardInterrupt):
        run(study, out, toy, search_steps=1, max_evaluations=100, seconds=10)
    assert (out / 'search.json').is_file()
    assert not (out / 'bundle/verification.json').exists()
    monkeypatch.setattr(module, 'generate', renderer)
    run(study, out, toy)
    assert witnessed(out) == {'101', '011', '110', '001', '100', '010', '000'}


def test_input_output_overlap_is_rejected_without_overwriting_input(
        study, toy, tmp_path, renderers):
    before = study.read_bytes()
    with pytest.raises(ValueError):
        run(study, study.parent, toy)
    assert study.read_bytes() == before


def test_losing_all_witnesses_cannot_reuse_an_old_verified_bundle(
        study, toy, tmp_path, renderers):
    out = tmp_path / 'run'
    run(study, out, toy, verify=True)
    assert renderers['verify'] == 1
    for space in toy.spaces.values():
        space.values.clear()
    changed = run(study, out, toy, verify=True)
    repeated = run(study, out, toy, verify=True)
    assert witnessed(out) == set()
    assert changed['counts']['checked_patterns'] == repeated['counts']['checked_patterns'] == 0
    assert repeated['status'] == 'discovered-unexported'
    assert renderers['verify'] == 1
    assert not (out / 'bundle/verification.json').exists()


def test_changed_fact_invalidates_checked_status_and_failed_verification_stays_failed(
        study, toy, tmp_path, renderers, monkeypatch):
    out = tmp_path / 'run'
    run(study, out, toy, verify=True)
    toy.spaces['s001'].values['alpha'] = replace(toy.spaces['s001'].values['alpha'], value='false')
    def failed(*args, **kwargs):
        raise ValueError('simulated Lean proof failure')
    monkeypatch.setattr(module, 'verify_bundle', failed)
    with pytest.raises(ValueError, match='simulated Lean'):
        run(study, out, toy, verify=True)
    record = json.loads((out / 'run.json').read_text())
    assert record['status'] == 'failed'
    assert record['counts']['checked_patterns'] == 0
    assert record['verification']['status'] != 'lean-verified'
    assert not (out / 'bundle/verification.json').exists()


@pytest.mark.parametrize('artifact', ['inventory.json', 'candidates.json', 'bundle/AllWitnessRows.lean'])
def test_changed_artifact_is_not_accepted_by_unchanged_fast_path(
        study, toy, tmp_path, renderers, artifact):
    out = tmp_path / 'run'
    run(study, out, toy)
    path = out / artifact
    path.write_text('[]' if artifact.endswith('.json') else '-- tampered proof\n')
    run(study, out, toy)
    assert witnessed(out) == {'101', '011', '110'}
    assert (out / 'bundle/AllWitnessRows.lean').read_text().startswith('-- simulated proof')
    assert renderers['verify'] == 0


def test_unmanaged_bundle_directory_is_preserved(study, toy, tmp_path, renderers):
    out = tmp_path / 'run'
    (out / 'bundle').mkdir(parents=True)
    old = out / 'bundle/manifest.json'
    old.write_text('personal data')
    with pytest.raises(ValueError, match='unmanaged'):
        run(study, out, toy)
    assert old.read_text() == 'personal data'


def test_smaller_model_limit_still_applies_on_cached_run(study, toy, tmp_path, renderers):
    out = tmp_path / 'run'
    run(study, out, toy)
    with pytest.raises(ValueError, match='limit'):
        run(study, out, toy, limit=2)
    assert renderers['generate'] == 1


def test_context_changes_require_new_output_directory(study, toy, tmp_path, renderers):
    out = tmp_path / 'run'
    run(study, out, toy)
    before = (out / 'inventory.json').read_bytes()
    study.write_text(yaml.safe_dump({'id': 'toy-study', 'properties': list(reversed(PROPS))}))
    with pytest.raises(ValueError, match='context|properties'):
        run(study, out, toy)
    assert (out / 'inventory.json').read_bytes() == before


@pytest.mark.parametrize('key', ['assume', 'assumptions', 'axioms'])
def test_conditional_spec_is_rejected_without_silently_dropping_premises(
        study, toy, tmp_path, renderers, key):
    study.write_text(yaml.safe_dump({'id': 'toy-study', 'properties': PROPS, key: ['ch']}))
    with pytest.raises(ValueError, match='unconditional'):
        run(study, tmp_path / 'run', toy)
    assert renderers == {'generate': 0, 'verify': 0}


def test_output_lock_refuses_competing_writer(study, toy, tmp_path, renderers):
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


def test_unrelated_conditional_addition_replays_current_content_reuses_proof(
        study, toy, tmp_path, renderers):
    out = tmp_path / 'run'
    first = run(study, out, toy, verify=True)
    from topology_by_example.content import Axiom, Reference
    toy.axioms['a'] = Axiom('a', 'A', 'A', 'Cited consistency.', '', Path('/tmp/a'),
        lean='Toy.A', references=(Reference('toy', 'consistency'),))
    toy.spaces['conditional'] = replace(toy.spaces['s001'], id='conditional', requires=('a',))
    second = run(study, out, toy, verify=True)
    assert first['input_sha256'] != second['input_sha256']
    assert first['canonical_input_sha256'] != second['canonical_input_sha256']
    assert first['generation']['manifest_sha256'] != second['generation']['manifest_sha256']
    assert second['verification']['reused']
    assert second['status'] == 'lean-verified'
    assert second['counts']['checked_patterns'] == first['counts']['checked_patterns']
    assert renderers == {'generate': 2, 'verify': 2}
