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


def fixture(tmp_path, monkeypatch, *, all_witnesses=False, conditional=False):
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
    s.in_progress = True
    report = check_slice(c, s)
    assert report.ok, report.problems
    assert len(report.results) == 2
    summary = status_rollup(c, s, report)
    assert summary['rows']['total'] == 2 ** 28
    assert summary['rows']['refuted'] == 2 ** 28 - 2
    text = render_slices(c)
    assert len(text) < 20000
    assert text.count('SparseToy.Candidates.candidates ⟨') == 2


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
    html = (result.out / 'studies/toy.html').read_text()
    assert 'Membership in the candidate cover alone does not show' in html
    assert 'every other combination is realised by' not in html
    huge = dict(model, n=28, answers={'1' * 28: model['answers']['111']})
    assert len(decide_in_node({'huge': huge})['huge']) == 2


def test_unexplained_unknowns_fail_strict_publication(tmp_path, monkeypatch):
    root, _, _, _ = fixture(tmp_path, monkeypatch)
    with pytest.raises(SiteError, match='--strict'):
        build_site(tmp_path / 'strict', root, SiteConfig(strict=True), with_sources=False)
    result = build_site(tmp_path / 'draft', root, SiteConfig(drafts=True), with_sources=False)
    html = (result.out / 'studies/toy.html').read_text()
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
