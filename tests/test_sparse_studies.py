"""Sparse studies bind exact data to proofs and never expand the Boolean cube."""
from copy import deepcopy
from dataclasses import replace
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import shutil

import pytest
import yaml

from topology_by_example.content import load_content, validate_content, expr_str
from topology_by_example.content_lean import render_slices
from topology_by_example import sparse_studies as sparse
from topology_by_example.slices import check_slice, decide, result_json, status_rollup, Witness
from topology_by_example.site import SiteConfig, SiteError, build_site
from topology_by_example.site.jscheck import decide_in_node, node

spec = importlib.util.spec_from_file_location("sparse_bundle_tests", Path(__file__).parents[1] / "tools/study_certificate_bundle.py")
bundle = importlib.util.module_from_spec(spec)
spec.loader.exec_module(bundle)


def fixture(tmp_path, monkeypatch, *, all_witnesses=False, conditional=False,
            allow_unresolved=None):
    root = tmp_path / "content"
    shutil.copytree(Path(__file__).parent / "fixtures/content", root)
    if conditional:
        from study_fixtures import conditional_study
        conditional_study(root)
    for f in root.rglob("*.md"):
        text = f.read_text().replace("lean: null", "lean: {type: Toy, module: Toy}")
        text = re.sub(r"^status: (proved|claimed)$", "status: lean\nlean: Toy.decl", text, flags=re.M)
        text = re.sub(r"status: (proved|claimed)\}", "status: lean, lean: Toy.decl}", text)
        f.write_text(text)
    c = load_content(root)
    s = c.slices["toy"]
    rows = []
    for r in range(8):
        res = decide(c, s, r)
        if isinstance(res, Witness) and (all_witnesses or r == 3):
            rows.append({"pattern": "".join(str((r >> i) & 1) for i in range(3)),
                         "verified_witnesses": [expr_str(res.expression)]})
    sources, manifest = bundle.generate(c, list(s.properties), {"properties": list(s.properties), "rows": rows},
                                        module_prefix="TopologyByExample.Slices.SparseToy")
    lean = tmp_path / "lean"
    monkeypatch.setattr(sparse, "LEAN_DIR", lean)
    dest = lean.joinpath(*manifest["module_prefix"].split("."))
    bundle.write_bundle(sources, manifest, dest)
    (root / "certificates").mkdir()
    (root / "certificates/toy.json").write_text(json.dumps(manifest))
    metadata = {"name": "Toy sparse study", "properties": list(s.properties),
                "sparse": {"certificate": "certificates/toy.json"}, "lean": manifest["lean"]}
    if conditional:
        metadata["sparse"]["conditional_recipes"] = [{"recipe": "s001", "axioms": ["toy-axiom"]}]
    if allow_unresolved is not None:
        metadata["sparse"]["allow_unresolved"] = allow_unresolved
    (root / "slices/toy.md").write_text("---\n" + yaml.safe_dump(metadata) + "---\nStudy of three properties.\n")
    return root, load_content(root), sources, manifest


def test_bound_data_and_bit_order(tmp_path, monkeypatch):
    _, c, _, manifest = fixture(tmp_path, monkeypatch)
    s = c.slices['toy']
    assert not validate_content(c)
    assert sparse.word('110') == 3
    assert decide(c, s, 3).kind == 'witness'
    assert decide(c, s, 1).kind == 'refuted'
    assert result_json(decide(c, s, 1))['certificate'] == 'toy'
    report = check_slice(c, s)
    assert len(report.results) == 6
    assert any('researched question' in p for p in report.problems)
    text = render_slices(c)
    assert '(3 : Nat).testBit j.val' in text
    assert 'studyRow (Toy)' in text
    assert 'Outcome.Correct' in text
    assert 'assert_standard_axioms TopologyByExample.Slices.SparseToy.Classification.topology_cover' in text
    assert 'Slices.Toy' not in text
    assert manifest['status'] == 'generated-unchecked'
    assert s.sparse.allow_unresolved is False


def test_stale_input_and_witness_carrier(tmp_path, monkeypatch):
    _, c, _, _ = fixture(tmp_path, monkeypatch)
    old = sparse.input_digest(c)
    c.spaces['s110'] = replace(c.spaces['s110'], body='Different exposition.')
    assert sparse.input_digest(c) == old
    c.spaces['s110'] = replace(c.spaces['s110'], lean={'type': 'DifferentCarrier'})
    assert sparse.input_digest(c) != old
    with pytest.raises(ValueError, match='stale canonical'):
        decide(c, c.slices['toy'], 3)
    assert any('stale canonical' in p for p in check_slice(c, c.slices['toy']).problems)


def test_forged_status_and_source_mutation(tmp_path, monkeypatch):
    _, c, _, _ = fixture(tmp_path, monkeypatch)
    s = c.slices['toy']
    s.sparse.manifest['status'] = 'lean-verified'
    s.lean = None
    assert decide(c, s, 1).kind == 'unresolved'
    assert not check_slice(c, s).ok
    s.lean = dict(s.sparse.manifest['lean'])
    path = tmp_path / 'lean/TopologyByExample/Slices/SparseToy/CandidateCoverage.lean'
    path.write_text(path.read_text() + '\n-- changed\n')
    with pytest.raises(ValueError, match='source missing or stale'):
        decide(c, s, 1)


def test_malformed_order_recipe_and_path(tmp_path, monkeypatch):
    root, c, _, m = fixture(tmp_path, monkeypatch)
    with pytest.raises(ValueError, match='property order'):
        sparse.validate_manifest(m, tuple(reversed(m['properties'])))
    with pytest.raises(ValueError, match='escapes'):
        sparse.load_sparse(root, {'certificate': '../outside.json'}, m['properties'])
    s = c.slices['toy']
    s.sparse.manifest['witnesses'][0]['recipe'] = 'top'
    with pytest.raises(ValueError, match='pattern does not match'):
        decide(c, s, 3)


def test_conditional_witness_does_not_assert_independence(tmp_path, monkeypatch):
    _, c, _, _ = fixture(tmp_path, monkeypatch, conditional=True)
    s = c.slices['toy']
    assert sparse.conditional_witnesses(c, s)[4][0].requires == ('toy-axiom',)
    assert decide(c, s, 4).kind == 'open'
    text = render_slices(c)
    assert 'conditionalWitness0' in text and 'branchAxiom1' in text


def test_conditional_carrier_requirements_are_bound_in_an_isolated_context(tmp_path, monkeypatch):
    from topology_by_example.content_lean import required_axiom_name

    _, c, _, _ = fixture(tmp_path, monkeypatch, conditional=True)
    name = required_axiom_name('toy-axiom')
    carrier = f'ToyCarrier {name}'
    c.spaces['s001'] = replace(c.spaces['s001'], requires=('toy-axiom',),
                              lean={'type': carrier, 'module': 'Toy'})
    s = c.slices['toy']
    s.sparse.conditional_recipes *= 2
    text = '\n'.join(sparse.render_check(c, s))
    assert name not in text
    assert 'ToyCarrier branchAxiom1' in text
    assert 'theorem conditionalWitness0 (branchAxiom1' in text
    assert 'theorem conditionalWitness1 (branchAxiom1' in text
    assert c.spaces['s001'].lean['type'] == carrier


def test_large_sparse_model_never_calls_dense_solver(tmp_path, monkeypatch):
    _, c, _, _ = fixture(tmp_path, monkeypatch)
    from topology_by_example import slices
    def forbidden(*args, **kwargs):
        pytest.fail('dense solver was called for a sparse study')
    for name in ('base_rows', 'meet_irreducibles', 'missing_rows'):
        if hasattr(slices, name):
            monkeypatch.setattr(slices, name, forbidden)
    s = c.slices['toy']
    # Repeated synthetically equivalent properties give 28 distinct coordinates.
    for i in range(25):
        p = 'extra-' + str(i)
        c.properties[p] = replace(c.properties['gamma'], id=p)
        for sid, sp in c.spaces.items():
            if 'gamma' in sp.values:
                sp.values[p] = replace(sp.values['gamma'], property=p)
    c._rows.clear()
    s.properties += tuple('extra-' + str(i) for i in range(25))
    m = s.sparse.manifest
    m['properties'] = list(s.properties)
    m['candidate_patterns'] = ['110' + '0' * 25, '111' + '1' * 25]
    m['candidate_count'], m['unresolved_candidate_count'] = 2, 1
    m['witnesses'][0]['pattern'] = '110' + '0' * 25
    m['input_sha256'] = sparse.input_digest(c)
    s.sparse.allow_unresolved = True
    report = check_slice(c, s)
    assert report.ok, report.problems
    assert len(report.results) == 2
    summary = status_rollup(c, s, report)
    assert summary['rows']['total'] == 2 ** 28
    assert summary['rows']['refuted'] == 2 ** 28 - 2
    text = render_slices(c)
    assert len(text) < 20000
    assert text.count('SparseToy.Candidates.candidates ⟨') == 2


def test_explicit_incomplete_publication_keeps_unresolved_outcomes(tmp_path, monkeypatch):
    _, c, _, _ = fixture(tmp_path, monkeypatch, allow_unresolved=True)
    s = c.slices['toy']
    assert s.sparse.allow_unresolved is True
    assert s.in_progress is False
    assert not validate_content(c)
    report = check_slice(c, s)
    assert report.ok, report.problems
    assert len(report.results) == 6
    assert report.results[0].kind == 'unresolved'
    assert decide(c, s, 0).kind == 'unresolved'
    summary = status_rollup(c, s, report)
    assert summary['resolution_counts_checked'] is True
    assert summary['rows']['unresolved'] == 5
    assert summary['rows']['checked_resolved'] == 1
    assert summary['rows']['without_checked_resolution'] == 5
    assert summary['realised'] == {'min': 1, 'max': 6}
    s.sparse.allow_unresolved = False
    assert not check_slice(c, s).ok


@pytest.mark.parametrize('value', [None, 0, 1, '', 'true', 'false', [], {}])
def test_allow_unresolved_requires_a_boolean(tmp_path, monkeypatch, value):
    root, _, _, manifest = fixture(tmp_path, monkeypatch)
    with pytest.raises(ValueError, match='allow_unresolved must be a boolean'):
        sparse.load_sparse(root, {'certificate': 'certificates/toy.json',
                                  'allow_unresolved': value}, manifest['properties'])


def test_explicit_false_preserves_strict_default(tmp_path, monkeypatch):
    _, c, _, _ = fixture(tmp_path, monkeypatch, allow_unresolved=False)
    assert c.slices['toy'].sparse.allow_unresolved is False
    assert not check_slice(c, c.slices['toy']).ok


@pytest.mark.parametrize('mutation,diagnostic', [
    ('coverage', 'coverage is not yet formalised'),
    ('source', 'source missing or stale'),
    ('carrier', 'stale canonical'),
    ('sign', 'pattern does not match'),
    ('recipe', 'unknown space'),
    ('interface', 'interface differs'),
])
def test_incomplete_opt_in_preserves_proof_guards(tmp_path, monkeypatch, mutation, diagnostic):
    _, c, _, _ = fixture(tmp_path, monkeypatch, allow_unresolved=True)
    s = c.slices['toy']
    if mutation == 'coverage':
        s.lean = None
        s.sparse.manifest['status'] = 'lean-verified'
    elif mutation == 'source':
        path = tmp_path / 'lean/TopologyByExample/Slices/SparseToy/AllWitnessRows.lean'
        path.write_text(path.read_text() + '\n-- stale\n')
    elif mutation == 'carrier':
        c.spaces['s110'] = replace(c.spaces['s110'], lean={'type': 'Changed'})
    elif mutation == 'sign':
        s.sparse.manifest['witnesses'][0]['recipe'] = 'top'
    elif mutation == 'recipe':
        s.sparse.manifest['witnesses'][0]['recipe'] = 'missing-space'
    else:
        s.lean = dict(s.lean, coverage='Wrong.coverage')
    report = check_slice(c, s)
    assert not report.ok
    assert any(diagnostic in p for p in report.problems), report.problems
    summary = status_rollup(c, s, report)
    assert summary['resolution_counts_checked'] is False
    assert summary['rows']['checked_resolved'] == 0
    assert summary['rows']['conditional_only'] == 0
    assert summary['rows']['without_checked_resolution'] == 6


def test_incomplete_opt_in_preserves_property_order_and_open_problem_checks(tmp_path, monkeypatch):
    root, c, _, manifest = fixture(tmp_path, monkeypatch, allow_unresolved=True)
    with pytest.raises(ValueError, match='property order'):
        sparse.load_sparse(root, {'certificate': 'certificates/toy.json', 'allow_unresolved': True},
                           tuple(reversed(manifest['properties'])))
    from study_fixtures import problem
    problem(root, '[[~alpha, beta, gamma]]')
    c = load_content(root)
    assert any('open, but the space s011 has it' in p
               for p in check_slice(c, c.slices['toy']).problems)


def test_conditional_counts_without_problem_do_not_assert_independence(tmp_path, monkeypatch):
    _, c, _, _ = fixture(tmp_path, monkeypatch, conditional=True, allow_unresolved=True)
    s = c.slices['toy']
    c.open_problems.clear()
    # Duplicate recipes in one context and an example already unconditional add no patterns.
    entry = sparse.ConditionalRecipe('s001', ('toy-axiom',))
    s.sparse.conditional_recipes = (entry, entry,
                                   sparse.ConditionalRecipe('s110', ('toy-axiom',)))
    report = check_slice(c, s)
    assert report.ok, report.problems
    assert report.results[4].kind == 'unresolved'
    summary = status_rollup(c, s, report)
    assert summary['rows']['unresolved'] == 5
    assert summary['rows']['conditional_only'] == 1
    assert summary['rows']['checked_resolved'] == 2
    assert summary['rows']['without_checked_resolution'] == 4
    assert summary['rows']['independent'] == 0
    assert summary['realised'] == {'min': 1, 'max': 6}
    assert summary['conditional_contexts'] == [
        {'axioms': ['toy-axiom'], 'witness_patterns': 2, 'conditional_only': 1}]


def test_conditional_union_counts_overlapping_contexts_once(tmp_path, monkeypatch):
    _, c, _, _ = fixture(tmp_path, monkeypatch, conditional=True, allow_unresolved=True)
    s = c.slices['toy']
    c.open_problems.clear()
    # The already unconditional s011 works under either individually cited context.
    s.sparse.conditional_recipes = (
        sparse.ConditionalRecipe('s011', ('toy-axiom',)),
        sparse.ConditionalRecipe('s011', ('~toy-axiom',)),
    )
    report = check_slice(c, s)
    assert report.ok, report.problems
    summary = status_rollup(c, s, report)
    assert summary['rows']['conditional_only'] == 1
    assert summary['rows']['checked_resolved'] == 2
    assert len(summary['conditional_contexts']) == 2
    assert all(x['conditional_only'] == 1 for x in summary['conditional_contexts'])


@pytest.mark.parametrize('axioms', [(), ('missing-axiom',), ('toy-axiom', '~toy-axiom')])
def test_incomplete_opt_in_preserves_conditional_context_guards(tmp_path, monkeypatch, axioms):
    _, c, _, _ = fixture(tmp_path, monkeypatch, conditional=True, allow_unresolved=True)
    s = c.slices['toy']
    c.open_problems.clear()
    s.sparse.conditional_recipes = (sparse.ConditionalRecipe('s001', axioms),)
    report = check_slice(c, s)
    assert not report.ok
    assert any('conditional sparse witness' in p for p in report.problems)
    summary = status_rollup(c, s, report)
    assert summary['resolution_counts_checked'] is False
    assert summary['conditional_contexts'] == []


def test_uncited_conditional_context_still_fails(tmp_path, monkeypatch):
    _, c, _, _ = fixture(tmp_path, monkeypatch, conditional=True, allow_unresolved=True)
    s = c.slices['toy']
    c.open_problems.clear()
    c.axioms['toy-axiom'] = replace(c.axioms['toy-axiom'], references=())
    s.sparse.manifest['input_sha256'] = sparse.input_digest(c)
    report = check_slice(c, s)
    assert not report.ok
    assert any('joint consistency' in p for p in report.problems)


def test_unformalised_conditional_assumption_has_no_checked_count(tmp_path, monkeypatch):
    _, c, _, _ = fixture(tmp_path, monkeypatch, conditional=True, allow_unresolved=True)
    s = c.slices['toy']
    c.open_problems.clear()
    c.axioms['toy-axiom'] = replace(c.axioms['toy-axiom'], lean=None)
    s.sparse.manifest['input_sha256'] = sparse.input_digest(c)
    report = check_slice(c, s)
    assert not report.ok
    assert any('axiom has no Lean statement' in p for p in report.problems)
    summary = status_rollup(c, s, report)
    assert summary['resolution_counts_checked'] is False
    assert summary['conditional_contexts'] == []


def test_unformalised_draft_has_no_checked_counts(tmp_path, monkeypatch):
    _, c, _, _ = fixture(tmp_path, monkeypatch, allow_unresolved=True)
    s = c.slices['toy']
    s.lean = None
    s.in_progress = True
    report = check_slice(c, s)
    assert report.ok, report.problems
    summary = status_rollup(c, s, report)
    assert summary['resolution_counts_checked'] is False
    assert summary['rows']['checked_resolved'] == 0
    assert summary['rows']['without_checked_resolution'] == 6


def test_independent_patterns_are_not_also_counted_as_conditional_only(tmp_path, monkeypatch):
    _, c, _, _ = fixture(tmp_path, monkeypatch, conditional=True, allow_unresolved=True)
    s = c.slices['toy']
    c.open_problems.clear()
    t = c.theorems['delta-implies-not-beta']
    c.theorems['refute'] = replace(t, id='refute', axioms=('~toy-axiom',),
                                   hypotheses=(), conclusion=('beta', True))
    s.sparse.manifest['input_sha256'] = sparse.input_digest(c)
    report = check_slice(c, s)
    assert report.ok, report.problems
    summary = status_rollup(c, s, report)
    assert summary['rows']['independent'] == 1
    assert summary['rows']['conditional_only'] == 0
    assert summary['rows']['conditional_refuted_only'] == 1
    assert summary['rows']['checked_resolved'] == 3
    assert summary['rows']['without_checked_resolution'] == 3


def test_conditional_refutation_counts_are_deduplicated_and_formal(tmp_path, monkeypatch):
    _, c, _, _ = fixture(tmp_path, monkeypatch, conditional=True, allow_unresolved=True)
    s = c.slices['toy']
    c.open_problems.clear()
    s.sparse.conditional_recipes = ()
    t = c.theorems['delta-implies-not-beta']
    refutation = replace(t, id='refute', axioms=('~toy-axiom',),
                         hypotheses=(('alpha', False),), conclusion=('beta', True))
    c.theorems['refute'] = refutation
    c.theorems['refute-again'] = replace(refutation, id='refute-again')
    s.sparse.manifest['input_sha256'] = sparse.input_digest(c)
    report = check_slice(c, s)
    assert report.ok, report.problems
    summary = status_rollup(c, s, report)
    assert summary['rows']['conditional_only'] == 0
    assert summary['rows']['conditional_refuted_only'] == 2
    assert summary['rows']['checked_resolved'] == 3
    assert summary['rows']['independent'] == 0
    assert summary['rows']['unresolved'] == 5
    assert summary['realised'] == {'min': 1, 'max': 6}
    assert summary['conditional_contexts'] == [{
        'axioms': ['~toy-axiom'], 'witness_patterns': 0, 'conditional_only': 0,
        'refuted_patterns': 2, 'conditional_refuted_only': 2}]
    # A status tag alone cannot grant a checked conditional result.
    c.theorems['refute'] = replace(refutation, lean=None)
    c.theorems['refute-again'] = replace(refutation, id='refute-again', status='proved')
    assert sparse.conditional_refutations(c, s) == {}
    c.theorems['refute'] = refutation
    c.axioms['toy-axiom'] = replace(c.axioms['toy-axiom'], lean=None)
    assert sparse.conditional_refutations(c, s) == {}


@pytest.mark.parametrize('context', ['uncited', 'contradictory', 'uncited-joint'])
def test_conditional_refutation_needs_explicit_consistent_context(tmp_path, monkeypatch, context):
    _, c, _, _ = fixture(tmp_path, monkeypatch, conditional=True, allow_unresolved=True)
    s = c.slices['toy']
    s.sparse.conditional_recipes = ()
    c.open_problems.clear()
    axioms = ('~toy-axiom',)
    if context == 'uncited':
        c.axioms['toy-axiom'] = replace(c.axioms['toy-axiom'], references=())
    elif context == 'contradictory':
        axioms = ('toy-axiom', '~toy-axiom')
    else:
        c.axioms['second'] = replace(c.axioms['toy-axiom'], id='second')
        axioms = ('toy-axiom', 'second')
    c.theorems['refute'] = replace(c.theorems['delta-implies-not-beta'], id='refute',
                                   hypotheses=(('alpha', False),), conclusion=('beta', True),
                                   axioms=axioms)
    s.sparse.manifest['input_sha256'] = sparse.input_digest(c)
    assert sparse.conditional_refutations(c, s) == {}
    summary = status_rollup(c, s, check_slice(c, s))
    assert summary['rows']['conditional_refuted_only'] == 0
    assert summary['rows']['checked_resolved'] == 1
    assert summary['rows']['without_checked_resolution'] == 5
    assert summary['conditional_contexts'] == []


def test_complete_recipe_can_use_an_incomplete_ingredient(tmp_path, monkeypatch):
    _, c, _, _ = fixture(tmp_path, monkeypatch, allow_unresolved=True)
    del c.spaces['s011'].values['gamma']
    c._rows.clear()
    from topology_by_example.content import evaluate
    assert 'gamma' not in evaluate(c, 's011').derivations
    # s110 fails gamma, so its sum with an ingredient of unknown gamma still fails gamma.
    code, expression = sparse.recipe_pattern(c, c.slices['toy'].properties, 'sum(s011, s110)')
    assert code == sparse.word('010')
    assert expr_str(expression) == 'sum(s011, s110)'


@pytest.mark.parametrize('stable_imports', [False, True])
def test_selected_inventory_round_trip_preserves_sources_and_proof_order(
        tmp_path, monkeypatch, stable_imports):
    _, c, _, original = fixture(tmp_path, monkeypatch, all_witnesses=True)
    inventory = sparse.selected_inventory(original)
    inventory['rows'].reverse()
    sources, manifest = bundle.generate(c, inventory['properties'], inventory,
                                       module_prefix=original['module_prefix'],
                                       stable_imports=stable_imports)
    assert [w['proof_index'] for w in manifest['witnesses']] != list(range(6))
    if stable_imports:
        plan = deepcopy(manifest['import_plan'])
        for module in plan['modules'].values():
            module['imports'].reverse()
        sources, manifest = bundle.generate(c, inventory['properties'], inventory,
                                           module_prefix=original['module_prefix'], import_plan=plan)
    snapshot = deepcopy(manifest)
    regenerated_sources, regenerated_manifest = sparse.regenerate_bundle(c, manifest, generate=bundle.generate)
    assert regenerated_sources == sources
    assert regenerated_manifest == manifest
    assert manifest == snapshot
    assert sparse.selected_inventory(manifest) == inventory
    selected = sparse.selected_inventory(manifest)
    selected['properties'].reverse()
    selected['rows'][0]['verified_witnesses'].append('tampering')
    assert manifest == snapshot


def test_selected_inventory_adapter_rechecks_current_recipe_claims(tmp_path, monkeypatch):
    _, c, _, manifest = fixture(tmp_path, monkeypatch)
    manifest['witnesses'][0]['recipe'] = 'top'
    with pytest.raises(ValueError, match='inventory value is not verified'):
        sparse.regenerate_bundle(c, manifest, generate=bundle.generate)


@pytest.mark.parametrize('change', ['index', 'properties', 'plan'])
def test_selected_inventory_adapter_rejects_malformed_inputs(tmp_path, monkeypatch, change):
    _, c, _, manifest = fixture(tmp_path, monkeypatch)
    if change == 'index':
        manifest['witnesses'][0]['proof_index'] = 7
    elif change == 'properties':
        manifest['properties'] = None
    else:
        manifest['import_plan'] = None
    with pytest.raises(ValueError):
        sparse.regenerate_bundle(c, manifest, generate=bundle.generate)


@pytest.mark.skipif(node() is None, reason='Node is unavailable')
def test_sparse_site_and_browser(tmp_path, monkeypatch):
    root, c, _, _ = fixture(tmp_path, monkeypatch, all_witnesses=True)
    result = build_site(tmp_path / 'site', root, SiteConfig(strict=True), with_sources=False)
    model = result.site.decide_model('toy', '../')
    assert model['mode'] == 'sparse'
    assert len(model['answers']) == 6
    browser = decide_in_node({'toy': model})['toy']
    for code, answer in browser.items():
        assert answer['kind'] == decide(c, c.slices['toy'], sparse.word(code)).kind
    html = (result.out / 'monographs/toy.html').read_text()
    assert 'Membership in the candidate cover alone does not show' in html
    assert 'every other combination is realised by' not in html
    huge = dict(model, n=28, answers={'1' * 28: model['answers']['111']})
    assert len(decide_in_node({'huge': huge})['huge']) == 2


def test_unexplained_unknowns_fail_strict_publication(tmp_path, monkeypatch):
    root, _, _, _ = fixture(tmp_path, monkeypatch)
    with pytest.raises(SiteError, match='--strict'):
        build_site(tmp_path / 'strict', root, SiteConfig(strict=True), with_sources=False)
    result = build_site(tmp_path / 'draft', root, SiteConfig(drafts=True), with_sources=False)
    html = (result.out / 'monographs/toy.html').read_text()
    assert 'Its status in the literature has not been established' in html
    assert result.site.decide_model('toy', '../')['answers']['000']['kind'] == 'unresolved'


def test_cli_sparse_table_and_status_are_bounded(tmp_path, monkeypatch, capsys):
    from topology_by_example.slices import main
    root, _, _, _ = fixture(tmp_path, monkeypatch, all_witnesses=True)
    assert main(['--content', str(root), 'table', '--slice', 'toy', '--format', 'json']) == 0
    table = json.loads(capsys.readouterr().out)
    assert table['mode'] == 'sparse' and len(table['rows']) == 6
    assert table['outside_cover'] == 2 and table['total_assignments'] == 8
    assert main(['--content', str(root), 'status', '--slice', 'toy']) == 0
    status = json.loads(capsys.readouterr().out)
    assert status['rows']['refuted'] == 2 and status['rows']['witness'] == 6
    assert main(['--content', str(root), 'decide', '--slice', 'toy', '--row', '100', '--format', 'json']) == 0
    assert json.loads(capsys.readouterr().out)['certificate'] == 'toy'


def test_independence_requires_both_consistent_branches(tmp_path, monkeypatch):
    _, c, _, _ = fixture(tmp_path, monkeypatch, conditional=True)
    s = c.slices['toy']
    t = c.theorems['delta-implies-not-beta']
    c.theorems['refute'] = replace(t, id='refute', axioms=('~toy-axiom',), hypotheses=(), conclusion=('beta', True))
    s.sparse.manifest['input_sha256'] = sparse.input_digest(c)
    result = decide(c, s, 4)
    assert result.kind == 'independent'
    assert result.witness.requires == ('toy-axiom',)
    assert result.refutation.axioms == ('~toy-axiom',)
    # The checker also detects problem records that this conditional conclusion settles.
    assert any('settled' in p for p in check_slice(c, s).problems)


def test_open_label_cannot_hide_existing_unlisted_canonical_witness(tmp_path, monkeypatch):
    root, _, _, _ = fixture(tmp_path, monkeypatch)
    from study_fixtures import problem
    problem(root, '[[~alpha, beta, gamma]]')
    c = load_content(root)
    report = check_slice(c, c.slices['toy'])
    assert any('open, but the space s011 has it' in p for p in report.problems)
    with pytest.raises(SiteError, match='--strict'):
        build_site(tmp_path / 'stale-open', root, SiteConfig(strict=True), with_sources=False)


def test_sparse_source_projection_respects_signed_coordinates_and_cap(tmp_path, monkeypatch):
    _, c, _, _ = fixture(tmp_path, monkeypatch)
    from topology_by_example.content import References
    from topology_by_example.pibase import load_pibase
    for pid, pb in [('alpha', 'P000003'), ('beta', 'P000002'), ('gamma', 'P000001')]:
        c.properties[pid].cross_ids['pi-base'] = pb
    refs = References(pibase=load_pibase(Path(__file__).parent / 'fixtures/pibase'))
    s = c.slices['toy']
    assert sparse.source_crosscheck(c, s, refs) == []
    with pytest.raises(ValueError, match='projection limit exceeded'):
        sparse.source_crosscheck(c, s, refs, limit=2)
    c.properties['alpha'].cross_ids['pi-base'] = '~P000003'
    diff = sparse.source_crosscheck(c, s, refs)
    assert diff[0]['kind'] == 'consistent-rows'


def test_solution_witness_roundtrip_and_site(tmp_path, monkeypatch):
    from topology_by_example import reconstruction
    from gen_study_bundles import add_solution
    from study_interface_check import render as render_guard
    from study_witness_certificate import render_sharded_parts

    root, c, _, old = fixture(tmp_path, monkeypatch, allow_unresolved=True)
    s = c.slices["toy"]
    inventory = sparse.selected_inventory(old)
    facts = [('alpha', False), ('beta', False), ('gamma', True)]
    from types import SimpleNamespace

    record = SimpleNamespace(resolution='proved', lean_declaration='Example.result')
    monkeypatch.setattr(reconstruction, 'catalogue_rows',
                        lambda c: ({'TBE-OP-0001': facts}, {'TBE-OP-0001': record}))
    monkeypatch.setattr(reconstruction, 'solution_module', lambda d: 'Example')
    add_solution(c, s, inventory, "TBE-OP-0001", "001")
    add_solution(c, s, inventory, "TBE-OP-0001", "001")
    assert len(inventory["rows"]) == 2
    with pytest.raises(ValueError, match='full study pattern'):
        add_solution(c, s, inventory, "TBE-OP-0001", "000")
    with pytest.raises(ValueError, match='full study pattern'):
        sparse.check_solution(c, 'TBE-OP-0001', ['gamma'], '1', ('beta',))
    sources, m = bundle.generate(c, list(s.properties), inventory, module_prefix=old['module_prefix'])
    assert sparse.selected_inventory(m) == inventory
    assert 'theorem realises1 : ∃ X : Type' in sources['AllWitnessRows.lean']
    assert 'Example.result' in sources['AllWitnessRows.lean']
    assert 'Witnesses.existsRow1' in render_guard(c, m, current_imports=[])
    sharded, _ = render_sharded_parts(c, inventory, shard_count=2)
    assert sum('Example.result' in source.body for source in sharded.values()) == 1
    assert sparse.regenerate_bundle(c, m, generate=bundle.generate) == (sources, m)
    dest = sparse.LEAN_DIR.joinpath(*m["module_prefix"].split("."))
    bundle.write_bundle(sources, m, dest)
    (root / "certificates/toy.json").write_text(json.dumps(m))
    c = load_content(root)
    s = c.slices['toy']
    assert sparse.sparse_spaces(c, s) == ['s110']
    assert result_json(decide(c, s, 4))['expression'] == {'solution': 'TBE-OP-0001'}
    assert 'Witnesses.realises1' in '\n'.join(sparse.render_check(c, s))
    result = build_site(tmp_path / 'site', root, SiteConfig(strict=True), with_sources=False)
    model = result.site.decide_model('toy', '../')
    assert model['answers']['001']['kind'] == 'witness'
    assert 'TBE-OP-0001' in (result.out / 'monographs/toy.html').read_text()
    facts.pop()
    with pytest.raises(ValueError, match='full study pattern'):
        decide(c, s, 4)


@pytest.mark.parametrize('recipe', ['solution(foo)', 'solution(tbe-op-1)', 'solution(TBE-OP-0001)'])
def test_malformed_solution_recipe(recipe):
    with pytest.raises(ValueError, match='invalid solution recipe'):
        sparse.solution_id(recipe)


def test_on_demand_manifest_generation_from_witnesses_json(tmp_path, monkeypatch):
    root, _, _, old_manifest = fixture(tmp_path, monkeypatch)
    manifest_dir = root / 'certificates' / 'toy'
    manifest_dir.mkdir(parents=True)
    (root / 'certificates/toy.json').unlink()
    wits = sorted(old_manifest['witnesses'], key=lambda w: w['proof_index'])
    sparse.write_witnesses_config(manifest_dir / 'witnesses.json', {
        'format': sparse.WITNESSES_FORMAT,
        'module_prefix': old_manifest['module_prefix'],
        'small_copies': True,
        'stable_imports': False,
        'witnesses': [{'pattern': w['pattern'], 'recipe': w['recipe']} for w in wits],
    })
    slice_path = root / 'slices/toy.md'
    slice_path.write_text(slice_path.read_text().replace('certificates/toy.json', 'certificates/toy/manifest.json'))
    manifest_path = manifest_dir / 'manifest.json'
    assert not manifest_path.exists()

    c = load_content(root)
    assert manifest_path.is_file()
    assert c.slices['toy'].sparse.manifest == old_manifest
    assert sparse.proof_problems(c, c.slices['toy']) == []

    # Stale manifest on disk is automatically refreshed on the next load_content().
    stale = dict(old_manifest, input_sha256='0' * 64)
    manifest_path.write_text(json.dumps(stale))
    c2 = load_content(root)
    assert c2.slices['toy'].sparse.manifest['input_sha256'] == old_manifest['input_sha256']
