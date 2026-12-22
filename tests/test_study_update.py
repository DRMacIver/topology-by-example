"""Study updates derive outcomes, preserve progress and reuse only matching work.

The compiler and proof renderer are simulated here; real canonical generation and
Lean checking are exercised by the coordinator's complete-study acceptance run.
"""
from dataclasses import replace
import importlib.util
from itertools import product
import json
from pathlib import Path
import sys

import pytest
import yaml

from topology_by_example.content import load_content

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
