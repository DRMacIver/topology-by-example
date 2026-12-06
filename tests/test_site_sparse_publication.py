"""Incomplete studies expose checked conditional results without inventing open problems."""

import pytest
import json
import yaml

from test_sparse_studies import bundle, fixture
from topology_by_example.content import load_content
from topology_by_example import sparse_studies as sparse
from topology_by_example.site import SiteConfig, build_site
from topology_by_example.site.build import Site
from topology_by_example.site.jscheck import decide_in_node, node


def refresh_bundle(root, tmp_path, *, inventory=None):
    """Rebind a synthetic fixture after a mathematical-record mutation."""
    content = load_content(root)
    study = content.slices['toy']
    if inventory is None:
        sources, manifest = sparse.regenerate_bundle(content, study.sparse.manifest,
                                                     generate=bundle.generate)
    else:
        sources, manifest = bundle.generate(content, list(study.properties), inventory,
                                             module_prefix=study.sparse.manifest['module_prefix'])
    destination = (tmp_path / 'lean').joinpath(*manifest['module_prefix'].split('.'))
    bundle.write_bundle(sources, manifest, destination)
    (root / 'certificates/toy.json').write_text(json.dumps(manifest))


def add_conditional_refutation(root, *, status='lean'):
    lean = 'lean: Toy.conditionalBeta\n' if status == 'lean' else ''
    (root / 'theorems/conditional-beta.md').write_text(
        '---\nname: Conditional beta\nkind: implication\nhypotheses: [~alpha]\n'
        'conclusion: beta\naxioms: [~toy-axiom]\n'
        f'status: {status}\n{lean}---\nA conditional implication.\n')
    if status == 'lean':
        # 001 is settled independently; the researched 000 question remains.
        problem = root / 'problems/toy-problem.md'
        problem.write_text(problem.read_text().replace('[[~alpha, ~beta]]',
                                                       '[[~alpha, ~beta, ~gamma]]'))


def test_incomplete_sparse_publication_and_conditional_browser(tmp_path, monkeypatch):
    root, _, _, _ = fixture(tmp_path, monkeypatch, conditional=True, allow_unresolved=True)
    built = build_site(tmp_path / 'site', root, SiteConfig(strict=True), with_sources=False)
    site = built.site
    summary = site.study_summary('toy')
    assert summary['occurring'] == 1
    assert summary['conditional_only'] == 1
    assert summary['checked_resolved'] == 2
    assert summary['without_checked_resolution'] == summary['candidates'] - 2
    assert summary['realised'] == {'min': 1, 'max': summary['candidates']}
    assert not built.exclusions.unverified
    assert built.exclusions.rows_unresolved
    assert not built.exclusions.rows_unexplained
    model = site.decide_model('toy', '../')
    conditional = model['answers']['001']
    assert conditional['kind'] == 'conditional'
    assert 'occurs assuming' in conditional['html']
    assert 'Existence in ZFC is not established here' in conditional['html']
    assert 'no example' not in conditional['html']
    assert 'independent' not in conditional['html'].lower()
    assert model['answers']['000']['kind'] == 'open'  # the fixture has a researched question
    assert model['answers']['011']['kind'] == 'unresolved'
    assert model['answers']['110']['kind'] == 'witness'
    assert model['outside']['kind'] == 'refuted'
    page = (built.out / 'monographs/toy.html').read_text()
    assert 'Incomplete classification' in page
    assert 'Examples under additional assumptions' in page
    assert 'conditional-toy-001' in page
    assert 'o-toy-001' not in page
    assert 'open problem in the literature' in (built.out / 'about.html').read_text()
    if node() is not None:
        queries = {'toy': ['110', '001', '000', '011', '100']}
        answers = decide_in_node({'toy': model}, rows=queries)['toy']
        assert answers == {r: model['answers'].get(r, model['outside']) for r in queries['toy']}


def test_overlapping_conditional_recipes_are_displayed_and_counted_once(tmp_path, monkeypatch):
    root, _, _, _ = fixture(tmp_path, monkeypatch, conditional=True, allow_unresolved=True)
    # The parser allows multiple independently useful constructions of one pattern.
    path = root / 'slices/toy.md'
    text = path.read_text()
    text = text.replace('conditional_recipes:\n',
                        'conditional_recipes:\n  - {recipe: s001, axioms: [toy-axiom]}\n')
    path.write_text(text)
    built = build_site(tmp_path / 'site', root, SiteConfig(strict=True), with_sources=False)
    assert built.site.study_summary('toy')['conditional_only'] == 1
    assert len(built.site.sparse_conditional_rows('toy')) == 1
    assert len(built.site.studies['toy'].sparse_conditionals['001']) == 2


def test_missing_coverage_remains_a_strict_error(tmp_path, monkeypatch):
    from topology_by_example.site import SiteError
    root, _, _, _ = fixture(tmp_path, monkeypatch, allow_unresolved=True)
    path = root / 'slices/toy.md'
    import yaml
    _, front, body = path.read_text().split('---', 2)
    metadata = yaml.safe_load(front)
    metadata.pop('lean')
    path.write_text('---\n' + yaml.safe_dump(metadata) + '---' + body)
    with pytest.raises(SiteError, match='coverage'):
        build_site(tmp_path / 'site', root, SiteConfig(strict=True), with_sources=False)


def test_one_sided_conditional_refutation_is_a_known_result(tmp_path, monkeypatch):
    root, _, _, _ = fixture(tmp_path, monkeypatch, conditional=True, allow_unresolved=True)
    add_conditional_refutation(root)
    refresh_bundle(root, tmp_path)
    site = build_site(tmp_path / 'site', root, SiteConfig(strict=True), with_sources=False).site
    summary = site.study_summary('toy')
    assert summary['conditional_only'] == 0  # 001 now has both directions
    assert summary['conditional_refuted_only'] == 1  # 000 has only the refutation
    assert summary['independent'] == 1
    assert summary['checked_resolved'] == 3
    assert summary['without_checked_resolution'] == 3
    assert summary['realised'] == {'min': 1, 'max': 6}
    answer = site.decide_model('toy', '../')['answers']['000']
    assert answer['kind'] == 'conditional-refuted'
    assert 'impossible assuming' in answer['html']
    assert 'conditional-beta.html' in answer['html']
    assert 'no example or refutation' not in answer['html']
    assert 'Independent of ZFC' not in answer['html']
    assert [v.row for v in site.sparse_conditionally_refuted_rows('toy')] == ['000']
    assert '000' not in {v.row for v in site.sparse_unresolved_rows('toy')}


def test_independent_pattern_keeps_every_recipe_and_proof_key(tmp_path, monkeypatch):
    root, _, _, _ = fixture(tmp_path, monkeypatch, conditional=True, allow_unresolved=True)
    add_conditional_refutation(root)
    path = root / 'slices/toy.md'
    _, front, body = path.read_text().split('---', 2)
    metadata = yaml.safe_load(front)
    metadata['sparse']['conditional_recipes'].append(
        {'recipe': 'sum(s001, s001)', 'axioms': ['toy-axiom']})
    path.write_text('---\n' + yaml.safe_dump(metadata) + '---' + body)
    refresh_bundle(root, tmp_path)
    original = Site.see_lean
    def see_proof_key(self, kind, key, root, *args, **kwargs):
        if kind == 'slice-conditional-witness':
            return f'proof:{key}'
        return original(self, kind, key, root, *args, **kwargs)
    monkeypatch.setattr(Site, 'see_lean', see_proof_key)
    site = build_site(tmp_path / 'site', root, SiteConfig(strict=True), with_sources=False).site
    answer = site.decide_model('toy', '../')['answers']['001']
    assert answer['kind'] == 'independent'
    assert answer['html'].count('occurs assuming') == 2
    assert 'proof:toy/0' in answer['html'] and 'proof:toy/1' in answer['html']
    assert answer['html'].count('impossible assuming') == 1


def test_unformalised_conditional_refutation_grants_no_checked_resolution(tmp_path, monkeypatch):
    root, _, _, _ = fixture(tmp_path, monkeypatch, conditional=True, allow_unresolved=True)
    add_conditional_refutation(root, status='proved')
    refresh_bundle(root, tmp_path)
    site = build_site(tmp_path / 'site', root, SiteConfig(strict=True), with_sources=False).site
    assert site.study_summary('toy')['conditional_refuted_only'] == 0
    assert site.study_summary('toy')['checked_resolved'] == 2
    answer = site.decide_model('toy', '../')['answers']['000']
    assert answer['kind'] == 'open'
    assert 'impossible assuming' not in answer['html']


def test_complete_sparse_recipe_accepts_partial_ingredients_but_dense_study_does_not(tmp_path, monkeypatch):
    from topology_by_example.site import SiteError
    root, _, _, _ = fixture(tmp_path, monkeypatch, allow_unresolved=True)
    (root / 'spaces/s011/gamma.md').unlink()
    refresh_bundle(root, tmp_path, inventory={
        'properties': ['alpha', 'beta', 'gamma'],
        'rows': [{'pattern': '010', 'verified_witnesses': ['sum(s011, s110)']}],
    })
    built = build_site(tmp_path / 'site', root, SiteConfig(strict=True), with_sources=False)
    assert built.site.decide_model('toy', '../')['answers']['010']['kind'] == 'witness'
    assert ('s011', 'gamma') in built.exclusions.cells_unknown
    assert not built.exclusions.unverified_cells
    (root / 'slices/dense.md').write_text(
        '---\nname: Dense toy study\nproperties: [alpha, beta, gamma]\n'
        'base_spaces: [top, s011, s110, s001]\ntop_space: top\n---\nDense toy study.\n')
    with pytest.raises(SiteError, match='s011/gamma'):
        build_site(tmp_path / 'dense-site', root, SiteConfig(strict=True), with_sources=False)


def test_ambient_sparse_study_with_secondary_property(tmp_path, monkeypatch):
    """Ambient hypotheses scope candidate coverage, reject non-ambient witnesses, and permit secondary properties."""
    import sys
    from pathlib import Path
    sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
    import study_interface_check

    root, _, _, _ = fixture(tmp_path, monkeypatch, allow_unresolved=True)
    from study_fixtures import secondary
    # Add a secondary property 'delta' known on s110 (beta=true) and unknown on s011 (beta=true)
    secondary(root, 'delta', 'Toy.Delta X')
    (root / 'spaces/s110/delta.md').write_text(
        '---\nvalue: true\nstatus: lean\nlean: Toy.s110_delta\n---\nDelta holds.\n'
    )
    (root / 'spaces/top/delta.md').write_text(
        '---\nvalue: true\nstatus: lean\nlean: Toy.top_delta\n---\nDelta holds.\n'
    )
    refresh_bundle(root, tmp_path)
    content = load_content(root)

    # Witness failing ambient beta (s001 has beta=false) must be rejected.
    with pytest.raises(ValueError, match="ambient hypothesis 'beta'"):
        bundle.generate(
            content, ['alpha', 'delta'],
            {'properties': ['alpha', 'delta'], 'rows': [{'pattern': '01', 'verified_witnesses': ['s001']}]},
            module_prefix='TopologyByExample.Slices.AmbientToy',
            ambient=['beta'],
        )

    # Valid ambient study with secondary property delta.
    sources, manifest = bundle.generate(
        content, ['alpha', 'delta'],
        {'properties': ['alpha', 'delta'], 'rows': [{'pattern': '11', 'verified_witnesses': ['s110']}]},
        module_prefix='TopologyByExample.Slices.AmbientToy',
        ambient=['beta'],
    )
    assert manifest['ambient'] == ['beta']
    assert 'h_amb_0' in sources['CandidateCoverage.lean']
    assert 'def ambient' in sources['AllWitnessRows.lean']
    assert '@ambient X t' in sources['AllWitnessRows.lean']
    assert 'h_amb_0' in sources['StudyClassification.lean']

    # Fresh-context interface check renders cleanly with ambient predicates.
    iface = study_interface_check.render(content, manifest, current_imports=[])
    assert 'def ambient' in iface and 'h_amb_0' in iface

    # Write bundle + slice and build strict site.
    dest = tmp_path / 'lean' / 'TopologyByExample' / 'Slices' / 'AmbientToy'
    bundle.write_bundle(sources, manifest, dest)
    (root / 'certificates/amb.json').write_text(json.dumps(manifest))
    (root / 'slices/amb.md').write_text(
        '---\nname: Ambient toy study\nambient: [beta]\nproperties: [alpha, delta]\n'
        'sparse:\n  certificate: certificates/amb.json\n  allow_unresolved: true\n'
        f"lean:\n  module: {manifest['lean']['module']}\n  correctness: {manifest['lean']['correctness']}\n"
        f"  coverage: {manifest['lean']['coverage']}\n  bounds: {manifest['lean']['bounds']}\n"
        '---\nAmbient study body.\n'
    )
    content2 = load_content(root)
    rep = sparse.check_sparse(content2, content2.slices['amb'])
    assert rep.ok, rep.problems
    check_lean = '\n'.join(sparse.render_check(content2, content2.slices['amb']))
    assert 'AmbientToy.Witnesses.ambient' in check_lean and 'h_amb_0' in check_lean

    built = build_site(tmp_path / 'site', root, SiteConfig(strict=True), with_sources=False)
    page = (built.out / 'monographs/amb.html').read_text()
    assert 'Ambient hypotheses:' in page and 'Beta' in page
