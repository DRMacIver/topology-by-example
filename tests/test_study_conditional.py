"""Conditional study contexts remain separate, cited and checked independently.

Synthetic compiler calls below are explicit test doubles. No fixture output is
mathematical verification evidence; the coordinator runs the real Lean acceptance.
"""
from dataclasses import replace
import importlib.util
from itertools import product
import json
from pathlib import Path
import subprocess
import sys

import pytest
import yaml

from topology_by_example.content import Axiom, ConsistencyRecord, Reference, load_content
from topology_by_example.sparse_studies import json_digest

TOOLS = Path(__file__).parents[1] / 'tools'
sys.path.insert(0, str(TOOLS))
spec = importlib.util.spec_from_file_location('study_conditional', TOOLS / 'study_conditional.py')
module = importlib.util.module_from_spec(spec)
sys.modules[spec.name] = module
spec.loader.exec_module(module)
PROPS = ['alpha', 'beta', 'gamma']


@pytest.fixture
def toy():
    content = load_content(Path(__file__).parent / 'fixtures/content')
    content.spaces = {sid: content.spaces[sid] for sid in ('s001', 's011', 's110')}
    content.theorems = {tid: replace(t, status='lean', lean='Toy.' + tid.replace('-', '_'))
                        for tid, t in content.theorems.items() if t.kind == 'transfer'}
    template = next(v for s in content.spaces.values() for v in s.values.values())
    for sid, bits in {'s001': '101', 's011': '011', 's110': '110'}.items():
        space = content.spaces[sid]
        space.lean = {'type': 'Toy.' + sid, 'module': 'Toy'}
        space.values = {p: replace(template, space=sid, property=p, value='true' if b == '1' else 'false',
                                  status='lean', lean='Toy.' + sid + '_' + p, lean_proof=None)
                        for p, b in zip(PROPS, bits)}
    for a in ('a', 'b'):
        content.axioms[a] = Axiom(a, a, a, 'Relative consistency of both signs, cited.', '', Path('/tmp/axiom'),
            lean='Toy.Axiom' + a.upper(), references=(
                Reference('toy', 'positive', note='consistency of ' + a),
                Reference('toy', 'negative', note='consistency of the negation of ' + a)))
    content.spaces['s011'].requires = ('a',)
    content.spaces['s110'].requires = ('b',)
    content.consistency = [ConsistencyRecord(('a', 'b'), (Reference('toy', 'joint'),), 'A recorded joint model.')]
    return content


@pytest.fixture
def study(tmp_path):
    path = tmp_path / 'study.yaml'
    path.write_text(yaml.safe_dump({'id': 'toy-study', 'properties': PROPS}))
    return path


@pytest.fixture
def lean(tmp_path):
    path = tmp_path / 'lean'
    path.mkdir()
    for name in ('lean-toolchain', 'lake-manifest.json', 'lakefile.toml'):
        (path / name).write_text('toy')
    return path


@pytest.fixture
def compiler(monkeypatch):
    calls = []
    def runner(command, **kwargs):
        calls.append(command)
        if '-o' in command:
            Path(command[command.index('-o') + 1]).write_bytes(b'simulated compiled witness')
        return subprocess.CompletedProcess(command, 0, '', '')
    real = module.verify_witnesses
    monkeypatch.setattr(module, 'verify_witnesses', lambda *a, **kw: real(*a, **kw, runner=runner))
    return calls


def run(study, output, toy, lean, **kwargs):
    return module.update(study, output, content=toy, lean_dir=lean, **kwargs)


def context_path(output, result, assumptions):
    cid = next(cid for cid, item in result['contexts'].items() if item['assumptions'] == assumptions)
    return output / cid


def test_tiny_candidate_projection_and_context_union_are_independent(study, tmp_path, toy, lean, compiler):
    output = tmp_path / 'run'
    result = run(study, output, toy, lean, assumptions=[('a',), ('b',), ('~a',)], verify=True)
    assert result['candidate_patterns'] == [''.join(bits) for bits in product('01', repeat=3)]
    assert result['zfc_replayed_patterns'] == ['101']
    assert result['zfc_checked_patterns'] == []
    assert result['checked_conditional_patterns'] == ['011', '110']
    assert result['checked_resolved_patterns'] == ['011', '110']
    assert result['counts']['without_checked_resolution'] == 6
    for context, expected in [(['a'], ['011']), (['b'], ['110']), (['~a'], [])]:
        directory = context_path(output, result, context)
        saved = module._read(directory / 'run.json')
        assert saved['checked_patterns'] == expected
        assert saved['search']['new_evaluations'] == 0
        assert module._read(directory / 'search.json')['assume'] == context
    assert result['independence'] == result['conditional_refutations'] == []
    assert sum('-o' in c for c in compiler) == 2


def test_generated_proofs_have_exact_hypotheses_and_queries(study, tmp_path, toy, lean):
    result = run(study, tmp_path / 'run', toy, lean, assumptions=[('a',)])
    directory = context_path(tmp_path / 'run', result, ['a'])
    source = (directory / module.SOURCE).read_text()
    manifest = module._read(directory / 'manifest.json')
    assert 'branchAxiom1 : Toy.AxiomA' in source
    assert 'branchAxiom2' not in source and 'Toy.AxiomB' not in source
    assert manifest['witnesses'][0]['assignment'] == [['alpha', False], ['beta', True], ['gamma', True]]
    assert manifest['witnesses'][0]['query_index'] == 3
    assert 'assert_standard_axioms existsWitness3' in source
    assert manifest['study_context']['consistency']['references']
    assert result['checked_conditional_patterns'] == []
    assert result['counts']['additional_discovered_patterns'] == 1


def test_overlapping_contexts_count_distinct_rows_once(study, tmp_path, toy, lean, compiler):
    result = run(study, tmp_path / 'run', toy, lean, assumptions=[('a',), ('a', 'b')], verify=True)
    assert result['counts']['additional_checked_patterns'] == 2
    assert sum(len(c['checked_patterns']) for c in result['contexts'].values()) == 3
    assert len(compiler) == 4  # dependency readiness and one witness batch per context


@pytest.mark.parametrize('assumptions, error', [
    ([('a', '~a')], 'contradictory'), ([('a', '~b')], 'joint relative consistency'),
    ([('missing',)], 'unknown axiom'), ([()], 'nonempty'), (['a'], 'sequence'),
])
def test_invalid_context_rejected_before_output(study, tmp_path, toy, lean, assumptions, error):
    with pytest.raises(ValueError, match=error):
        run(study, tmp_path / 'run', toy, lean, assumptions=assumptions)
    assert not (tmp_path / 'run').exists()


def test_default_contexts_use_only_recorded_sign_consistency(toy):
    toy.axioms['a'].references = toy.axioms['a'].references[:1]
    assert ('a',) in module.recorded_contexts(toy)
    assert ('~a',) not in module.recorded_contexts(toy)
    assert ('a', 'b') in module.recorded_contexts(toy)
    assert ('a', '~b') not in module.recorded_contexts(toy)


def test_conditional_sat_refutation_is_not_a_resolution(study, tmp_path, toy, lean, compiler):
    base = load_content(Path(__file__).parent / 'fixtures/content').theorems['alpha-implies-beta']
    toy.theorems['conditional'] = replace(base, id='conditional', hypotheses=(('beta', False),),
        conclusion=('alpha', True), axioms=('a',), status='lean')
    result = run(study, tmp_path / 'run', toy, lean, assumptions=[('a',)], verify=True)
    context = next(iter(result['contexts'].values()))
    assert context['refuted_unverified_patterns'] == ['000', '001']
    assert result['checked_conditional_patterns'] == ['011']
    assert result['counts']['conditional_refutations_checked'] == 0
    assert result['counts']['without_checked_resolution'] == 7
    assert result['refutation_export']['status'] == 'unsupported'
    rows = module._read(context_path(tmp_path / 'run', result, ['a']) / 'inventory.json')['refutations']
    assert rows[0]['assumptions'] == ['a'] and rows[0]['status'] == 'sat-refuted-unverified'
    assert rows[0]['assignment'] == [['alpha', False], ['beta', False], ['gamma', False]]


def test_exact_success_reused_without_expansion_or_generation(study, tmp_path, toy, lean, compiler, monkeypatch):
    output = tmp_path / 'run'
    first = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    def unexpected(*a, **kw):
        pytest.fail('unchanged context repeated search or generation')
    monkeypatch.setattr(module, 'ConstructionSearch', unexpected)
    monkeypatch.setattr(module, 'render_witnesses', unexpected)
    second = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    saved = module._read(context_path(output, second, ['a']) / 'run.json')
    assert saved['verification']['reused']
    assert sum('-o' in c for c in compiler) == 1
    assert first['checked_conditional_patterns'] == second['checked_conditional_patterns']


def test_no_verify_invocation_does_not_inherit_checked_status(study, tmp_path, toy, lean, compiler):
    output = tmp_path / 'run'
    run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    result = run(study, output, toy, lean, assumptions=[('a',)])
    assert result['checked_conditional_patterns'] == []
    assert result['counts']['additional_discovered_patterns'] == 1


def test_changed_facts_are_replayed_and_lost_witnesses_erase_evidence(study, tmp_path, toy, lean, compiler):
    output = tmp_path / 'run'
    old = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    directory = context_path(output, old, ['a'])
    toy.spaces['s011'].values.clear()
    new = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    assert new['checked_conditional_patterns'] == []
    assert not (directory / 'verification.json').exists()
    assert not (directory / module.SOURCE).exists()


def test_separate_context_cache_cannot_be_substituted(study, tmp_path, toy, lean):
    output = tmp_path / 'run'
    result = run(study, output, toy, lean, assumptions=[('a',), ('b',)])
    a, b = (context_path(output, result, [s]) for s in ('a', 'b'))
    (a / 'search.json').write_bytes((b / 'search.json').read_bytes())
    # Even a new recorded digest cannot make the cached assumption set admissible.
    saved = module._read(a / 'run.json')
    saved['artifacts']['search'] = module._artifact(a, 'search.json')
    module._save(a / 'run.json', saved)
    with pytest.raises(ValueError, match='mixed cached context|assumptions/operators differ'):
        run(study, output, toy, lean, assumptions=[('a',)], search_steps=1, max_evaluations=0)


@pytest.mark.parametrize('name', ['inventory.json', module.SOURCE, 'recipes.json', 'manifest.json', 'search.json'])
def test_tampered_artifact_rejected(study, tmp_path, toy, lean, name):
    output = tmp_path / 'run'
    result = run(study, output, toy, lean, assumptions=[('a',)])
    directory = context_path(output, result, ['a'])
    (directory / name).write_text('tampered')
    with pytest.raises(ValueError, match='tampered'):
        run(study, output, toy, lean, assumptions=[('a',)])


def test_bounded_search_resumes_and_preserves_recipe_provenance(study, tmp_path, toy, lean):
    output = tmp_path / 'run'
    first = run(study, output, toy, lean, assumptions=[('a', 'b')], search_steps=1, max_evaluations=1)
    second = run(study, output, toy, lean, assumptions=[('a', 'b')], search_steps=1, max_evaluations=200)
    directory = context_path(output, second, ['a', 'b'])
    saved = module._read(directory / 'run.json')
    assert saved['search']['evaluations'] > 1
    # Independent finite coordinatewise-AND closure of all three named rows.
    seeds = {(True, False, True), (False, True, True), (True, True, False)}
    closure = set(seeds)
    while True:
        enlarged = closure | {tuple(a and b for a, b in zip(x, y)) for x in closure for y in closure}
        if enlarged == closure:
            break
        closure = enlarged
    expected = {''.join('1' if v else '0' for v in row) for row in closure} - {'101'}
    assert set(saved['discovered_patterns']) == expected
    recipes = module._read(directory / 'recipes.json')['recipes']
    assert any(r['recipe'].startswith('sum(') and r['origins'] for r in recipes)
    assert first['counts']['additional_discovered_patterns'] <= second['counts']['additional_discovered_patterns']


def test_failed_renderer_keeps_checkpoint_for_resume(study, tmp_path, toy, lean, monkeypatch):
    output = tmp_path / 'run'
    original = module.render_witnesses
    def interrupt(*a, **kw):
        raise KeyboardInterrupt
    monkeypatch.setattr(module, 'render_witnesses', interrupt)
    with pytest.raises(KeyboardInterrupt):
        run(study, output, toy, lean, assumptions=[('a',)], search_steps=1, max_evaluations=5)
    directory = next(output.glob('context-*'))
    evaluations = module._read(directory / 'search.json')['evaluations']
    assert evaluations > 0 and (directory / 'recipes.json').exists()
    monkeypatch.setattr(module, 'render_witnesses', original)
    result = run(study, output, toy, lean, assumptions=[('a',)])
    assert result['status'] == 'complete'
    assert module._read(directory / 'search.json')['evaluations'] == evaluations


def test_compiler_failure_clears_previous_success_and_does_not_resolve(study, tmp_path, toy, lean, compiler, monkeypatch):
    output = tmp_path / 'run'
    result = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    directory = context_path(output, result, ['a'])
    def failure(*a, **kw):
        raise ValueError('simulated unavailable dependency')
    monkeypatch.setattr(module, 'verify_witnesses', failure)
    with pytest.raises(ValueError, match='simulated'):
        run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    assert not (directory / 'verification.json').exists()
    assert module._read(directory / 'run.json')['checked_patterns'] == []
    assert module._read(output / 'run.json')['checked_conditional_patterns'] == []


def test_output_symlink_and_unmanaged_directory_rejected(study, tmp_path, toy, lean):
    output = tmp_path / 'run'
    output.mkdir()
    (output / 'personal.txt').write_text('keep')
    with pytest.raises(ValueError, match='unmanaged'):
        run(study, output, toy, lean, assumptions=[('a',)])
    assert (output / 'personal.txt').read_text() == 'keep'
    (output / 'personal.txt').unlink()
    (output / 'context-evil').symlink_to(tmp_path)
    with pytest.raises(ValueError, match='symlink'):
        run(study, output, toy, lean, assumptions=[('a',)])


def test_changed_study_and_smaller_limit_rejected(study, tmp_path, toy, lean):
    output = tmp_path / 'run'
    run(study, output, toy, lean, assumptions=[('a',)])
    with pytest.raises(ValueError, match='limit|projected models'):
        run(study, output, toy, lean, assumptions=[('a',)], limit=2)
    study.write_text(yaml.safe_dump({'id': 'toy-study', 'properties': PROPS[::-1]}))
    with pytest.raises(ValueError, match='ordered properties'):
        run(study, output, toy, lean, assumptions=[('a',)])


def test_equivalent_contexts_share_one_batch_and_record_requested_sets(study, tmp_path, toy, lean, compiler):
    base = load_content(Path(__file__).parent / 'fixtures/content').theorems['alpha-implies-beta']
    toy.theorems['a-implies-b'] = replace(base, id='a-implies-b', kind='general',
        axioms=(), hypotheses=(), conclusion=None, axiom_implication=('a', 'b'), lean='Toy.a_implies_b')
    result = run(study, tmp_path / 'run', toy, lean, assumptions=[('a', 'b'), ('a',)], verify=True)
    assert len(result['contexts']) == 1
    assert next(iter(result['contexts'].values()))['assumptions'] == ['a']
    assert result['checked_conditional_patterns'] == ['011', '110']
    assert result['context_sources'][0]['requested_contexts'] == [('a',), ('a', 'b')]
    assert sum('-o' in c for c in compiler) == 1


def test_negative_context_proof_preserves_the_negation(study, tmp_path, toy, lean):
    from topology_by_example.content import Case
    value = toy.spaces['s001'].values['gamma']
    toy.spaces['s001'].values['gamma'] = replace(value, value='independent',
        cases=(Case(('~a',), False, 'lean', 'Toy.negative_case'),))
    result = run(study, tmp_path / 'run', toy, lean, assumptions=[('~a',)])
    directory = context_path(tmp_path / 'run', result, ['~a'])
    source = (directory / module.SOURCE).read_text()
    assert 'branchAxiom1 : ¬(Toy.AxiomA)' in source
    assert module._read(directory / 'manifest.json')['assumptions'] == ['~a']
    assert next(iter(result['contexts'].values()))['discovered_patterns'] == ['100']


def test_conditional_carrier_hypothesis_is_not_free(study, tmp_path, toy, lean):
    toy.spaces['s011'].lean['type'] = 'Toy.Conditional required_pos_a'
    result = run(study, tmp_path / 'run', toy, lean, assumptions=[('a',)])
    source = (context_path(tmp_path / 'run', result, ['a']) / module.SOURCE).read_text()
    assert 'required_pos_a' not in source
    assert 'Toy.Conditional branchAxiom1' in source


def test_cached_compiled_bytes_are_required_for_reuse(study, tmp_path, toy, lean, compiler):
    output = tmp_path / 'run'
    first = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    directory = context_path(output, first, ['a'])
    (directory / 'ConditionalWitnesses.olean').write_bytes(b'tampered compiled artifact')
    second = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    assert second['checked_conditional_patterns'] == ['011']
    assert sum('-o' in c for c in compiler) == 2
    assert not module._read(directory / 'run.json')['verification']['reused']


def test_status_without_compiled_evidence_is_never_reused(study, tmp_path, toy, lean, compiler):
    output = tmp_path / 'run'
    result = run(study, output, toy, lean, assumptions=[('a',)])
    directory = context_path(output, result, ['a'])
    module._atomic(directory / 'verification.json', {'status': 'lean-verified'})
    result = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    assert result['checked_conditional_patterns'] == ['011']
    assert sum('-o' in c for c in compiler) == 1


def test_readiness_failure_invalidates_old_evidence_even_for_identical_source(study, tmp_path, toy, lean, monkeypatch):
    output = tmp_path / 'run'
    result = run(study, output, toy, lean, assumptions=[('a',)])
    directory = context_path(output, result, ['a'])
    source = (directory / module.SOURCE).read_text()
    manifest = module._read(directory / 'manifest.json')
    commands = []
    def succeeds(command, **kwargs):
        commands.append(command)
        if '-o' in command:
            Path(command[command.index('-o') + 1]).write_bytes(b'test olean')
        return subprocess.CompletedProcess(command, 0, '', '')
    module.verify_witnesses(source, manifest, directory, lean_dir=lean, runner=succeeds)
    def unavailable(command, **kwargs):
        assert '--no-build' in command
        return subprocess.CompletedProcess(command, 1, '', 'missing dependency')
    with pytest.raises(ValueError, match='stale or unavailable'):
        module.verify_witnesses(source, manifest, directory, lean_dir=lean, runner=unavailable)
    assert not (directory / 'verification.json').exists()
    assert sum('-o' in c for c in commands) == 1


def test_changed_pin_prevents_exact_evidence_reuse(study, tmp_path, toy, lean, compiler):
    output = tmp_path / 'run'
    first = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    (lean / 'lean-toolchain').write_text('different toy pin')
    second = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    assert second['checked_conditional_patterns'] == first['checked_conditional_patterns']
    assert sum('-o' in c for c in compiler) == 2


def test_canonical_operator_change_refreshes_only_this_context(study, tmp_path, toy, lean):
    output = tmp_path / 'run'
    first = run(study, output, toy, lean, assumptions=[('a',)], search_steps=1, max_evaluations=2)
    directory = context_path(output, first, ['a'])
    toy.operators.clear()
    second = run(study, output, toy, lean, assumptions=[('a',)])
    saved = module._read(directory / 'run.json')
    assert saved['restoration']['refreshed']
    assert module._read(directory / 'search.json')['operators'] == []
    assert saved['search']['new_evaluations'] == 0
    assert second['checked_conditional_patterns'] == []


def test_unrecorded_joint_can_be_covered_by_a_stronger_cited_single_literal(toy):
    base = load_content(Path(__file__).parent / 'fixtures/content').theorems['alpha-implies-beta']
    toy.consistency = []
    toy.theorems['a-implies-b'] = replace(base, id='a-implies-b', kind='general',
        axioms=(), hypotheses=(), conclusion=None, axiom_implication=('a', 'b'), lean='Toy.a_implies_b')
    result = module.consistency_evidence(toy, ('a', 'b'))
    assert result['assumptions'] == ['a']
    assert result['consistency']['base'] == ['a']


def test_zero_selected_contexts_still_reports_honest_baseline(study, tmp_path, toy, lean):
    result = run(study, tmp_path / 'run', toy, lean, assumptions=[])
    assert result['counts']['candidate_patterns'] == 8
    assert result['counts']['zfc_replayed_patterns'] == 1
    assert result['counts']['checked_resolved_patterns'] == 0
    assert all(row['status'] == 'unresolved' for row in result['outcomes'])


@pytest.fixture
def zfc_baseline(monkeypatch):
    """A real updater/verifier path with only generation and subprocess simulated."""
    import hashlib
    import study_update
    import study_certificate_bundle
    from topology_by_example.sparse_studies import input_digest

    def generate(content, properties, inventory, *, module_prefix, **kwargs):
        candidates = [row['pattern'] for row in inventory['rows']]
        witnesses = [{'pattern': row['pattern'], 'recipe': row['verified_witnesses'][0], 'proof_index': i}
            for i, row in enumerate(r for r in inventory['rows'] if r['verified_witnesses'])]
        sources = {name: 'import Mathlib\n-- synthetic bundle source\n' for name in module.SOURCE_NAMES}
        from topology_by_example.sparse_studies import FORMAT
        prefix = module_prefix
        manifest = {'format': FORMAT, 'status': 'generated-unchecked', 'module_prefix': module_prefix,
            'lean': {'module': prefix+'.StudyClassification', 'coverage': prefix+'.Classification.topology_cover',
                     'correctness': prefix+'.Classification.classify_correct', 'bounds': prefix+'.Classification.bounds'},
            'declarations': {'row': prefix+'.Witnesses.studyRow', 'realised': prefix+'.Witnesses.realisedRows',
                             'candidates': prefix+'.Candidates.candidates', 'witness_rows': prefix+'.Witnesses.witnessRows',
                             'classify': prefix+'.Classification.classify'},
            'properties': properties, 'input_sha256': input_digest(content), 'candidate_patterns': candidates,
            'witnesses': witnesses, 'candidate_count': len(candidates), 'witness_count': len(witnesses),
            'unresolved_candidate_count': len(candidates) - len(witnesses),
            'source_sha256': {n: hashlib.sha256(s.encode()).hexdigest() for n, s in sources.items()}}
        return sources, manifest

    def runner(command, **kwargs):
        if '-o' in command:
            Path(command[command.index('-o') + 1]).write_bytes(b'simulated ZFC olean')
        return subprocess.CompletedProcess(command, 0, '', '')

    monkeypatch.setattr(module, 'SOURCE_NAMES', study_certificate_bundle.SOURCE_NAMES, raising=False)
    monkeypatch.setattr(study_update, 'generate', generate)
    import study_interface_check
    monkeypatch.setattr(study_update, 'render_interface', lambda c, m: '-- synthetic interface\n')
    monkeypatch.setattr(study_interface_check, 'render', lambda c, m: '-- synthetic interface\n')
    monkeypatch.setattr(study_certificate_bundle, '_lean_path', lambda lean, runner: '/warm/library')
    def snapshots(sources, manifest, interface, lean, lean_path, runner):
        snapshot = {'sha256': study_certificate_bundle.environment_digest(lean)}
        return snapshot, snapshot
    monkeypatch.setattr(study_certificate_bundle, '_snapshots', snapshots)
    real = study_certificate_bundle.verify_bundle
    monkeypatch.setattr(study_update, 'verify_bundle', lambda *a, **kw: real(*a, **kw, runner=runner))
    return study_update


def test_checked_zfc_evidence_is_consumed_without_recompilation(study, tmp_path, toy, lean, compiler, zfc_baseline):
    baseline = tmp_path / 'baseline'
    zfc_baseline.update(study, baseline, content=toy, lean_dir=lean, verify=True)
    before = (baseline / 'run.json').read_bytes()
    result = run(study, tmp_path / 'run', toy, lean, assumptions=[('a',)], zfc_run=baseline, verify=True)
    assert result['zfc_checked_patterns'] == ['101']
    assert result['checked_resolved_patterns'] == ['011', '101']
    assert next(row for row in result['outcomes'] if row['pattern'] == '101')['status'] == 'zfc-witness'
    assert (baseline / 'run.json').read_bytes() == before
    assert sum('-o' in c for c in compiler) == 1


def test_stale_zfc_evidence_is_rejected_instead_of_counted(study, tmp_path, toy, lean, zfc_baseline):
    baseline = tmp_path / 'baseline'
    zfc_baseline.update(study, baseline, content=toy, lean_dir=lean, verify=True)
    toy.spaces['s001'].values['alpha'] = replace(toy.spaces['s001'].values['alpha'], value='false')
    with pytest.raises(ValueError, match='stale'):
        run(study, tmp_path / 'run', toy, lean, assumptions=[('a',)], zfc_run=baseline)


def test_tampered_zfc_compilation_is_rejected(study, tmp_path, toy, lean, zfc_baseline):
    baseline = tmp_path / 'baseline'
    zfc_baseline.update(study, baseline, content=toy, lean_dir=lean, verify=True)
    artifact = next((baseline / 'bundle/compiled').rglob('*.olean'))
    artifact.write_bytes(b'tampered')
    with pytest.raises(ValueError, match='stale or tampered'):
        run(study, tmp_path / 'run', toy, lean, assumptions=[('a',)], zfc_run=baseline)


def test_cached_counts_cannot_claim_unproved_rows(study, tmp_path, toy, lean, compiler):
    output = tmp_path / 'run'
    result = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    directory = context_path(output, result, ['a'])
    saved = module._read(directory / 'run.json')
    saved['generated_patterns'].append('111')
    module._save(directory / 'run.json', saved)
    with pytest.raises(ValueError, match='counts disagree'):
        run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    assert module._read(directory / 'run.json')['checked_patterns'] == []
    assert not (directory / 'verification.json').exists()


def test_cached_manifest_queries_must_match_reported_patterns(study, tmp_path, toy, lean):
    output = tmp_path / 'run'
    result = run(study, output, toy, lean, assumptions=[('a',)])
    directory = context_path(output, result, ['a'])
    manifest = module._read(directory / 'manifest.json')
    manifest['witnesses'][0]['assignment'][0][1] = True
    module._atomic(directory / 'manifest.json', manifest)
    saved = module._read(directory / 'run.json')
    saved['artifacts']['manifest'] = module._artifact(directory, 'manifest.json')
    module._save(directory / 'run.json', saved)
    with pytest.raises(ValueError, match='proof query differs'):
        run(study, output, toy, lean, assumptions=[('a',)], verify=True)


def test_narrow_rerun_retains_current_checked_alternative_without_compiling_it(
        study, tmp_path, toy, lean, compiler):
    output = tmp_path / 'run'
    first = run(study, output, toy, lean, assumptions=[('a',), ('b',)], verify=True)
    b_id = next(cid for cid, item in first['contexts'].items() if item['assumptions'] == ['b'])
    b_bytes = (output / b_id / 'run.json').read_bytes()
    second = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    assert second['checked_conditional_patterns'] == ['011', '110']
    assert second['selected_checked_conditional_patterns'] == ['011']
    assert second['retained_checked_conditional_patterns'] == ['110']
    assert second['counts']['additional_checked_patterns'] == 2
    retained = second['contexts'][b_id]
    assert retained['selected'] is False and retained['evidence_state'] == 'current-checked'
    assert retained['checked_patterns'] == ['110']
    assert (output / b_id / 'run.json').read_bytes() == b_bytes
    assert sum('-o' in c for c in compiler) == 2
    assert len(compiler) == 5  # initial two checks, selected a readiness only on rerun
    third = run(study, output, toy, lean, assumptions=[], verify=False)
    assert third['checked_conditional_patterns'] == ['011', '110']
    assert third['selected_checked_conditional_patterns'] == []
    assert len(compiler) == 5


def test_unselected_unchecked_discovery_does_not_gain_checked_credit(
        study, tmp_path, toy, lean, compiler):
    output = tmp_path / 'run'
    first = run(study, output, toy, lean, assumptions=[('a',), ('b',)])
    second = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    retained = next(item for item in second['contexts'].values() if item['assumptions'] == ['b'])
    assert retained['evidence_state'] == 'current-unchecked'
    assert retained['discovered_patterns'] == ['110'] and retained['checked_patterns'] == []
    assert second['checked_conditional_patterns'] == ['011']
    assert sum('-o' in c for c in compiler) == 1


@pytest.mark.parametrize('damage', ['inputs', 'source', 'compiled'])
def test_unselected_stale_or_tampered_evidence_stays_visible_without_checked_credit(
        study, tmp_path, toy, lean, compiler, damage):
    output = tmp_path / 'run'
    first = run(study, output, toy, lean, assumptions=[('a',), ('b',)], verify=True)
    b_id = next(cid for cid, item in first['contexts'].items() if item['assumptions'] == ['b'])
    if damage == 'inputs':
        toy.spaces['s110'].values['alpha'] = replace(toy.spaces['s110'].values['alpha'], value='false')
    else:
        path = output / b_id / (module.SOURCE if damage == 'source' else 'ConditionalWitnesses.olean')
        path.write_text('damaged artifact')
    second = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    retained = second['contexts'][b_id]
    assert retained['selected'] is False
    assert retained['evidence_state'] in {'stale', 'invalid'}
    assert retained['checked_patterns'] == [] and retained['historical_patterns']['checked'] == ['110']
    assert retained['reason']
    assert second['checked_conditional_patterns'] == ['011']
    assert next(row for row in second['outcomes'] if row['pattern'] == '110')['status'] == 'unresolved'
    third = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    assert third['contexts'][b_id]['historical_patterns']['checked'] == ['110']


def add_axiom_implication(toy, antecedent, consequent):
    base = load_content(Path(__file__).parent / 'fixtures/content').theorems['alpha-implies-beta']
    name = antecedent + '-implies-' + consequent
    toy.theorems[name] = replace(base, id=name, kind='general', axioms=(), hypotheses=(), conclusion=None,
        axiom_implication=(antecedent, consequent), lean='Toy.' + name.replace('-', '_'))


def test_changed_axiom_closure_versions_context_and_preserves_old_evidence(
        study, tmp_path, toy, lean, compiler):
    output = tmp_path / 'run'
    first = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    old_id = next(iter(first['contexts']))
    old_bytes = (output / old_id / 'run.json').read_bytes()
    add_axiom_implication(toy, 'a', 'b')
    second = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    assert len(second['contexts']) == 2
    assert second['contexts'][old_id]['evidence_state'] == 'stale'
    assert second['contexts'][old_id]['checked_patterns'] == []
    assert (output / old_id / 'run.json').read_bytes() == old_bytes
    current_id = next(cid for cid, item in second['contexts'].items() if item['selected'])
    assert current_id != old_id
    assert second['contexts'][current_id]['closure'] == ['a', 'b']
    assert second['checked_conditional_patterns'] == ['011', '110']
    assert module._read(output / current_id / 'search.json')['assume'] == ['a', 'b']
    assert sum('-o' in c for c in compiler) == 2


def test_equivalent_context_inputs_normalize_identically_across_invocations(
        study, tmp_path, toy, lean, compiler):
    add_axiom_implication(toy, 'a', 'b')
    add_axiom_implication(toy, 'b', 'a')
    output = tmp_path / 'run'
    first = run(study, output, toy, lean, assumptions=[('b',)], verify=True)
    second = run(study, output, toy, lean, assumptions=[('a', 'b')], verify=True)
    third = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    assert first['selected_contexts'] == second['selected_contexts'] == third['selected_contexts']
    assert len(third['contexts']) == 1
    assert next(iter(third['contexts'].values()))['assumptions'] == ['a']
    assert third['context_sources'][0]['requested_contexts'] == [('a',), ('a', 'b'), ('b',)]
    assert sum('-o' in c for c in compiler) == 1


def test_consistency_citation_edit_refreshes_same_semantic_context(
        study, tmp_path, toy, lean, compiler):
    output = tmp_path / 'run'
    first = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    toy.axioms['a'].references = tuple(replace(r, locator='corrected locator') for r in toy.axioms['a'].references)
    second = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    assert first['selected_contexts'] == second['selected_contexts']
    assert second['checked_conditional_patterns'] == ['011']
    context_id = second['selected_contexts'][0]
    saved = module._read(output / context_id / 'run.json')
    assert saved['context']['consistency']['references'][0]['locator'] == 'corrected locator'
    assert sum('-o' in c for c in compiler) == 2


def test_failed_selected_context_preserves_untouched_pending_context_and_union(
        study, tmp_path, toy, lean, compiler, monkeypatch):
    output = tmp_path / 'run'
    first = run(study, output, toy, lean, assumptions=[('a',), ('b',)], verify=True)
    b_id = next(cid for cid, item in first['contexts'].items() if item['assumptions'] == ['b'])
    b_bytes = (output / b_id / 'run.json').read_bytes()
    verifier = module.verify_witnesses
    def failure(*a, **kw):
        raise ValueError('simulated first-context failure')
    monkeypatch.setattr(module, 'verify_witnesses', failure)
    with pytest.raises(ValueError, match='first-context failure'):
        run(study, output, toy, lean, assumptions=[('a',), ('b',)], verify=True)
    failed = module._read(output / 'run.json')
    assert failed['status'] == 'failed'
    assert failed['contexts'][b_id]['pending'] is True
    assert failed['contexts'][b_id]['evidence_state'] == 'current-checked'
    assert failed['checked_conditional_patterns'] == ['110']
    assert failed['counts']['additional_checked_patterns'] == 1
    assert (output / b_id / 'run.json').read_bytes() == b_bytes
    monkeypatch.setattr(module, 'verify_witnesses', verifier)
    recovered = run(study, output, toy, lean, assumptions=[('a',)], verify=True)
    assert recovered['contexts'][b_id]['selected'] is False
    assert recovered['contexts'][b_id]['pending'] is False
    assert recovered['contexts'][b_id]['evidence_state'] == 'current-checked'
    assert recovered['checked_conditional_patterns'] == ['011', '110']
    assert recovered['retained_checked_conditional_patterns'] == ['110']
    assert (output / b_id / 'run.json').read_bytes() == b_bytes


def baseline_table(toy, recipes):
    view = module.lean_only_content(toy)
    for recipe in recipes:
        module.evaluate(view, module.parse_recipe(recipe), ())
    return module._baseline_rows(view, recipes)


def assert_cold_equal(toy, search, recipes):
    cold = module.ConstructionSearch(toy, assume=search.assume)
    try:
        for recipe in recipes:
            expression = module.parse_recipe(recipe)
            primed = module.evaluate(search.content, expression, search.assume)
            direct = module.evaluate(cold.content, expression, cold.assume)
            assert primed.derivations == direct.derivations
            assert primed.contradictions == direct.contradictions
    finally:
        cold.close()


def test_priming_preserves_full_derivations_unknowns_and_private_row_containers(toy):
    toy.spaces['s001'].values.pop('beta')
    recipes = ['sum(s001, s001)']
    baseline = baseline_table(toy, recipes)
    search = module.ConstructionSearch(toy, assume=('a',))
    try:
        report = module._prime_rows(search, baseline)
        assert report['primed_rows'] == 1 and report['status'] == 'primed'
        assert_cold_equal(toy, search, recipes)
        expression = module.parse_recipe(recipes[0])
        source = module.evaluate(baseline['content'], expression, ())
        target = module.evaluate(search.content, expression, search.assume)
        assert target is not source and target.derivations is not source.derivations
        assert target.contradictions is not source.contradictions
        assert 'beta' not in target.derivations
        target.derivations.clear()
        target.contradictions.append('test mutation')
        assert source.derivations and source.contradictions == []
    finally:
        search.close()


@pytest.mark.parametrize('assume, expected', [(('a',), True), (('~a',), False)])
def test_priming_replays_guarded_facts_through_transitive_named_constructions(toy, assume, expected):
    from topology_by_example.content import Case
    original = toy.spaces['s001']
    original.values['gamma'] = replace(original.values['gamma'], value='independent',
        cases=(Case(('a',), True, 'lean', 'Toy.positive'), Case(('~a',), False, 'lean', 'Toy.negative')))
    toy.spaces['wrapped'] = replace(original, id='wrapped', operator='sum', args=('s001', 's001'), values={}, requires=())
    recipes = ['sum(wrapped, s001)']
    baseline = baseline_table(toy, recipes)
    search = module.ConstructionSearch(toy, assume=assume)
    try:
        report = module._prime_rows(search, baseline)
        assert report['primed_rows'] == 0 and 's001' in report['changed_named_spaces']
        assert_cold_equal(toy, search, recipes)
        assert module.evaluate(search.content, module.parse_recipe(recipes[0]), search.assume).get('gamma') is expected
    finally:
        search.close()


def test_same_boolean_with_different_case_provenance_is_not_primed(toy):
    from topology_by_example.content import Case
    original = toy.spaces['s001'].values['gamma']
    toy.spaces['s001'].values['gamma'] = replace(original, value='independent',
        cases=(Case(('a',), True, 'lean', 'Toy.under_a'),))
    base = load_content(Path(__file__).parent / 'fixtures/content').theorems['alpha-implies-beta']
    toy.theorems['alpha-gamma'] = replace(base, id='alpha-gamma', conclusion=('gamma', True))
    baseline = baseline_table(toy, ['sum(s001, s001)'])
    search = module.ConstructionSearch(toy, assume=('a',))
    try:
        report = module._prime_rows(search, baseline)
        assert report['primed_rows'] == 0
        assert module.evaluate(baseline['content'], 's001').get('gamma') is True
        row = module.evaluate(search.content, 's001', search.assume)
        assert row.get('gamma') is True and row.derivations['gamma'].case == ('a',)
        assert_cold_equal(toy, search, ['sum(s001, s001)'])
    finally:
        search.close()


@pytest.mark.parametrize('kind', ['implication', 'transfer', 'characterisation'])
def test_newly_enabled_guarded_rule_disables_priming(toy, kind):
    if kind == 'transfer':
        name = next(t.id for t in toy.theorems.values() if t.kind == 'transfer')
        toy.theorems[name] = replace(toy.theorems[name], axioms=('a',))
    else:
        base = load_content(Path(__file__).parent / 'fixtures/content').theorems['alpha-implies-beta']
        toy.theorems['guarded'] = replace(base, id='guarded', kind=kind, axioms=('a',),
            hypotheses=(('alpha', True),), conclusion=('gamma', True), spaces=('s001',) if kind == 'characterisation' else ())
    baseline = baseline_table(toy, ['sum(s001, s001)'])
    search = module.ConstructionSearch(toy, assume=('a',))
    try:
        report = module._prime_rows(search, baseline)
        assert report['status'] == 'disabled' and report['reason'] == 'newly enabled guarded rules'
        assert report['primed_rows'] == 0
        assert_cold_equal(toy, search, ['sum(s001, s001)'])
    finally:
        search.close()


def add_family(toy):
    from topology_by_example.content import Family, FamilyCondition, FamilyValue
    f = Family('family', 'Family', (), 'X', {'inhabited': FamilyCondition('inhabited', 'inhabited', 'True')},
               None, '', Path('/tmp/family'))
    f.values['alpha'] = FamilyValue('family', 'alpha', 'alpha', None, True, (), 'lean', 'Toy.alpha', None, (), '', Path('/tmp/alpha'))
    f.values['inhabited'] = FamilyValue('family', 'inhabited', None, 'nonempty', True, ('inhabited',), 'lean',
                                       'Toy.inhabited', None, (), '', Path('/tmp/inhabited'))
    toy.families[f.id] = f
    toy.spaces['s001'].family = f.id
    toy.spaces['s001'].hypothesis = ('inhabited',)
    toy.spaces['s001'].values.pop('alpha')
    return f


def test_family_facts_and_conditions_keep_their_full_derivations(toy):
    add_family(toy)
    recipes = ['sum(s001, s001)']
    baseline = baseline_table(toy, recipes)
    search = module.ConstructionSearch(toy, assume=('a',))
    try:
        assert module.established_conditions(search.content, 's001')['nonempty'] == 'lean'
        assert module.evaluate(search.content, 's001', search.assume).derivations['alpha'].family == 'family/alpha'
        assert module._prime_rows(search, baseline)['primed_rows'] == 1
        assert_cold_equal(toy, search, recipes)
    finally:
        search.close()


@pytest.mark.parametrize('change', ['family-condition', 'family-provenance', 'condition-proof', 'source-mutation'])
def test_changed_conditions_or_provenance_refuse_stale_baseline_priming(toy, change):
    from topology_by_example.content import SpaceCondition
    family = add_family(toy)
    toy.spaces['s001'].conditions['nonempty'] = SpaceCondition('nonempty', 'lean', 'Toy.first')
    baseline = baseline_table(toy, ['sum(s001, s001)'])
    if change == 'family-condition':
        family.values['inhabited'] = replace(family.values['inhabited'], status='claimed')
        toy.spaces['s001'].conditions.clear()
    elif change == 'family-provenance':
        family.values['alpha'] = replace(family.values['alpha'], id='other-alpha')
    elif change == 'condition-proof':
        toy.spaces['s001'].conditions['nonempty'] = SpaceCondition('nonempty', 'lean', 'Toy.changed')
    else:
        baseline['content'].spaces['s001'].conditions.clear()
    search = module.ConstructionSearch(toy, assume=('a',))
    try:
        report = module._prime_rows(search, baseline)
        assert report['status'] == 'disabled' and report['primed_rows'] == 0
        assert 'fingerprint differ' in report['reason']
    finally:
        search.close()


def test_priority_uses_explicit_shared_budget_and_both_binary_orientations(study, tmp_path, toy, lean):
    output = tmp_path / 'run'
    result = run(study, output, toy, lean, assumptions=[('a',)], search_steps=1, max_evaluations=8)
    directory = context_path(output, result, ['a'])
    saved = module._read(directory / 'run.json')
    assert 0 < saved['search']['priority_evaluations'] <= 4
    assert 0 < saved['search']['fair_evaluations']
    assert saved['search']['new_evaluations'] <= 8
    assert saved['search']['evaluations'] == saved['search']['priority_evaluations'] + saved['search']['fair_evaluations']
    state = module._read(directory / 'priority.json')
    assert state['cursor'] == state['evaluations'] + state['skipped_known']
    assert state['ingredients'] == ['s011']
    assert result['checked_conditional_patterns'] == []
    search = module.ConstructionSearch(toy, assume=('a',))
    try:
        jobs, _ = module._priority_jobs(search, PROPS, {'101'})
        assert 'sum(s011, s001)' in jobs and 'sum(s001, s011)' in jobs
    finally:
        search.close()


@pytest.mark.parametrize('options', [dict(max_evaluations=1), dict(seconds=0), dict(max_states=2)])
def test_priority_respects_tiny_evaluation_time_and_state_caps(study, tmp_path, toy, lean, options):
    result = run(study, tmp_path / 'run', toy, lean, assumptions=[('a',)], search_steps=1, **options)
    saved = module._read(context_path(tmp_path / 'run', result, ['a']) / 'run.json')
    assert saved['search']['priority_evaluations'] == 0
    if options == {'max_evaluations': 1}:
        assert saved['search']['fair_evaluations'] == 1
    else:
        assert saved['search']['new_evaluations'] == 0


def test_default_zero_expansion_creates_no_priority_agenda(study, tmp_path, toy, lean):
    result = run(study, tmp_path / 'run', toy, lean, assumptions=[('a',)])
    directory = context_path(tmp_path / 'run', result, ['a'])
    assert not (directory / 'priority.json').exists()
    assert module._read(directory / 'run.json')['search']['new_evaluations'] == 0


def test_interrupted_priority_resumes_recipes_and_cursor_without_skipping(study, tmp_path, toy, lean, monkeypatch):
    original = module._advance_priority
    output = tmp_path / 'run'
    def interrupted(*a, **kw):
        original(*a, **kw)
        raise KeyboardInterrupt
    monkeypatch.setattr(module, '_advance_priority', interrupted)
    with pytest.raises(KeyboardInterrupt):
        run(study, output, toy, lean, assumptions=[('a',)], search_steps=1, max_evaluations=4)
    directory = next(output.glob('context-*'))
    previous = module._read(directory / 'priority.json')
    assert previous['evaluations'] == 2 and len(previous['recipes']) == 2
    monkeypatch.setattr(module, '_advance_priority', original)
    result = run(study, output, toy, lean, assumptions=[('a',)], search_steps=1, max_evaluations=4)
    current = module._read(directory / 'priority.json')
    assert current['cursor'] >= previous['cursor']
    assert set(previous['recipes']) <= set(current['recipes'])
    provenance = module._read(directory / 'recipes.json')['recipes']
    assert all(any(r['recipe'] == recipe and any(o.startswith('conditional-priority:') for o in r['origins'])
                   for r in provenance) for recipe in previous['recipes'])
    assert result['checked_conditional_patterns'] == []


def test_priority_cursor_is_bound_to_ordered_jobs_and_study_inputs(tmp_path, toy):
    directory = tmp_path / 'priority'
    directory.mkdir()
    search = module.ConstructionSearch(toy, assume=('a',))
    try:
        jobs, state = module._priority_state(search, PROPS, {'101'}, directory)
        requests = {s: set() for s in ('s001', 's011')}
        module._advance_priority(search, requests, jobs, state, max_evaluations=1, max_states=20, seconds=10)
        module._save(directory / 'priority.json', state)
        _, resumed = module._priority_state(search, PROPS, {'101'}, directory)
        assert resumed['cursor'] == state['cursor'] > 0
        _, reordered = module._priority_state(search, PROPS[::-1], {'101'}, directory)
        assert reordered['cursor'] == 0 and reordered['key'] != state['key']
        state['cursor'] = len(jobs) + 1
        module._save(directory / 'priority.json', state)
        with pytest.raises(ValueError, match='invalid priority checkpoint'):
            module._priority_state(search, PROPS, {'101'}, directory)
    finally:
        search.close()
