"""Sparse studies bind exact data to proofs and never expand the Boolean cube."""
from dataclasses import replace
import json
from pathlib import Path
import re
import shutil

import pytest
import yaml

from topology_by_example.content import load_content, validate_content, expr_str
from topology_by_example import sparse_studies as sparse
from topology_by_example.slices import check_slice, decide, result_json, status_rollup, Witness
from topology_by_example.site import SiteConfig, SiteError, build_site
from topology_by_example.site.jscheck import decide_in_node

def select(path, rows):
    config = {"format": sparse.WITNESSES_FORMAT, "witnesses": [
        {"pattern": r["pattern"], "recipe": r["verified_witnesses"][0]} for r in rows]}
    sparse.write_witnesses_config(path, config)


_FIXTURE_CACHE: dict[tuple[bool, bool, bool | None], Path] = {}
_FIXTURE_CACHE_DIR = None
_FIXTURE_CACHE_PID: int | None = None


def _copy_dir(src: Path, dest: Path) -> None:
    from topology_by_example import _query

    copy_tree = getattr(_query, "copy_tree", None)
    if copy_tree is not None:
        copy_tree(str(src), str(dest))
    else:
        shutil.copytree(src, dest)


def _cached_fixture_dir(all_witnesses: bool, conditional: bool, allow_unresolved) -> Path:
    import os

    global _FIXTURE_CACHE_DIR, _FIXTURE_CACHE_PID
    key = (all_witnesses, conditional, allow_unresolved)
    cached = _FIXTURE_CACHE.get(key)
    if cached is not None and cached.is_dir():
        return cached
    pid = os.getpid()
    if _FIXTURE_CACHE_DIR is None or _FIXTURE_CACHE_PID != pid:
        import atexit
        import tempfile

        _FIXTURE_CACHE_DIR = tempfile.TemporaryDirectory(prefix=f"tbx-sparse-fixtures-{pid}-")
        _FIXTURE_CACHE_PID = pid
        atexit.register(_FIXTURE_CACHE_DIR.cleanup)
    template = Path(_FIXTURE_CACHE_DIR.name) / f"case_{pid}_{len(_FIXTURE_CACHE)}"
    _copy_dir(Path(__file__).parent / "fixtures/content", template)
    if conditional:
        from study_fixtures import conditional_study
        conditional_study(template)
    for f in template.rglob("*.md"):
        text = f.read_text().replace("lean: null", "lean: {type: Toy, module: Toy}")
        text = re.sub(r"^status: (proved|claimed)$", "status: lean\nlean: Toy.decl", text, flags=re.M)
        text = re.sub(r"status: (proved|claimed)\}", "status: lean, lean: Toy.decl}", text)
        f.write_text(text)
    c = load_content(template)
    s = c.slices["toy"]
    rows = []
    for r in range(8):
        res = decide(c, s, r)
        if isinstance(res, Witness) and (all_witnesses or r == 3):
            rows.append({"pattern": "".join(str((r >> i) & 1) for i in range(3)),
                         "verified_witnesses": [expr_str(res.expression)]})
    select(template / "certificates/toy.json", rows)
    metadata = {"name": "Toy sparse study", "properties": list(s.properties),
                "sparse": {"witnesses": "certificates/toy.json"}}
    if conditional:
        metadata["sparse"]["conditional_recipes"] = [{"recipe": "s001", "axioms": ["toy-axiom"]}]
    if allow_unresolved is not None:
        metadata["sparse"]["allow_unresolved"] = allow_unresolved
    (template / "slices/toy.md").write_text("---\n" + yaml.safe_dump(metadata) + "---\nStudy of three properties.\n")
    _FIXTURE_CACHE[key] = template
    return template


def fixture(tmp_path, monkeypatch, *, all_witnesses=False, conditional=False,
            allow_unresolved=None):
    root = tmp_path / "content"
    _copy_dir(_cached_fixture_dir(all_witnesses, conditional, allow_unresolved), root)
    c = load_content(root)
    return root, c, None, c.slices["toy"].sparse.manifest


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
    assert manifest["external_sat"] and "lean" not in manifest
    assert not list(tmp_path.rglob("*.lean"))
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


def test_forged_status_and_missing_projection_fail(tmp_path, monkeypatch):
    _, c, _, m = fixture(tmp_path, monkeypatch)
    m["status"] = "lean-verified"
    with pytest.raises(ValueError, match="external SAT"):
        decide(c, c.slices["toy"], 1)
    del m["status"]
    m["candidate_patterns"].pop(0)
    m["candidate_count"] -= 1
    m["unresolved_candidate_count"] -= 1
    with pytest.raises(ValueError, match="missing SAT projection"):
        decide(c, c.slices["toy"], 1)


def test_malformed_order_recipe_and_path(tmp_path, monkeypatch):
    root, c, _, m = fixture(tmp_path, monkeypatch)
    with pytest.raises(ValueError, match='property order'):
        sparse.validate_manifest(m, tuple(reversed(m['properties'])))
    with pytest.raises(ValueError, match='escapes'):
        sparse.load_sparse(root, {'witnesses': '../outside.json'}, m['properties'])
    s = c.slices['toy']
    s.sparse.manifest['witnesses'][0]['recipe'] = 'top'
    with pytest.raises(ValueError, match='selections differ'):
        decide(c, s, 3)


def test_conditional_witness_does_not_assert_independence(tmp_path, monkeypatch):
    _, c, _, _ = fixture(tmp_path, monkeypatch, conditional=True)
    s = c.slices['toy']
    assert sparse.conditional_witnesses(c, s)[4][0].requires == ('toy-axiom',)
    assert decide(c, s, 4).kind == 'open'


def test_conditional_carrier_requirements_are_bound_in_an_isolated_context(tmp_path, monkeypatch):
    from topology_by_example.content_lean import required_axiom_name

    _, c, _, _ = fixture(tmp_path, monkeypatch, conditional=True)
    name = required_axiom_name('toy-axiom')
    carrier = f'ToyCarrier {name}'
    c.spaces['s001'] = replace(c.spaces['s001'], requires=('toy-axiom',),
                              lean={'type': carrier, 'module': 'Toy'})
    s = c.slices['toy']
    s.sparse.conditional_recipes *= 2
    assert sum(map(len, sparse.conditional_witnesses(c, s).values())) == 2
    with pytest.raises(ValueError):
        sparse.recipe_pattern(c, s.properties, "s001")
    assert c.spaces['s001'].lean['type'] == carrier


def test_large_sparse_model_never_calls_dense_solver(tmp_path, monkeypatch):
    _, c, _, _ = fixture(tmp_path, monkeypatch)
    from topology_by_example import slices
    def forbidden(*args, **kwargs):
        pytest.fail('dense solver was called for a sparse study')
    for name in ('base_rows', 'meet_irreducibles'):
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
    # This toy table deliberately omits models. It must fail exact coverage
    # without enumerating the Boolean cube.
    assert not check_slice(c, s).ok
    assert len(check_slice(c, s).results) == 2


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


def test_allow_unresolved_requires_a_boolean(tmp_path, monkeypatch):
    root, _, _, manifest = fixture(tmp_path, monkeypatch)
    for value in (None, 0, 1, '', 'true', 'false', [], {}):
        with pytest.raises(ValueError, match='allow_unresolved must be a boolean'):
            sparse.load_sparse(root, {'witnesses': 'certificates/toy.json',
                                      'allow_unresolved': value}, manifest['properties'])


@pytest.mark.parametrize('mutation,diagnostic', [
    ('coverage', 'external SAT'),
    ('carrier', 'stale canonical'),
    ('sign', 'pattern does not match'),
    ('recipe', 'unknown space'),
])
def test_incomplete_opt_in_preserves_proof_guards(tmp_path, monkeypatch, mutation, diagnostic):
    _, c, _, _ = fixture(tmp_path, monkeypatch, allow_unresolved=True)
    s = c.slices['toy']
    if mutation == 'coverage':
        s.lean = None
        s.sparse.manifest['status'] = 'lean-verified'
    elif mutation == 'carrier':
        c.spaces['s110'] = replace(c.spaces['s110'], lean={'type': 'Changed'})
    elif mutation == 'sign':
        s.sparse.manifest['witnesses'][0]['recipe'] = 'top'
    elif mutation == 'recipe':
        s.sparse.manifest['witnesses'][0]['recipe'] = 'missing-space'
    report = check_slice(c, s)
    assert not report.ok
    assert any(diagnostic in p for p in report.problems), report.problems
    summary = status_rollup(c, s, report)
    assert summary['resolution_counts_checked'] is False
    assert summary['rows']['checked_resolved'] == 0
    assert summary['rows']['conditional_only'] == 0
    assert summary['rows']['without_checked_resolution'] == 6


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


def test_conditional_refutation_specialises_only_true_ambient_literals(tmp_path, monkeypatch):
    from topology_by_example.slices import study_clause

    _, c, _, _ = fixture(tmp_path, monkeypatch, conditional=True, allow_unresolved=True)
    s = c.slices['toy']
    t = c.theorems['delta-implies-not-beta']
    assert not sparse.conditional_refutations(c, s)
    s.ambient = ('delta',)
    # Under delta the theorem forbids beta. The two converse polarities are
    # vacuous, and a side condition still requires its own evidence.
    c.theorems['negative'] = replace(t, id='negative', hypotheses=(('delta', False),))
    c.theorems['automatic'] = replace(t, id='automatic', hypotheses=(('gamma', True),),
                                     conclusion=('delta', True))
    c.theorems['guarded'] = replace(t, id='guarded', conditions=((None, 'nonempty'),))
    clause = study_clause(c, s, t.id)
    assert clause.literals == {('beta', True)} and clause.order == ('beta',)
    refutations = sparse.conditional_refutations(c, s)
    assert set(refutations) == {sparse.word(bits) for bits in ('010', '011', '110', '111')}
    assert all([r.theorem for r in proofs] == [t.id] for proofs in refutations.values())
    c.theorems[t.id] = replace(t, lean=None)
    assert not sparse.conditional_refutations(c, s)
    # A negated ambient conclusion forbids its hypotheses. With no other
    # coordinates this rules out the entire ambient class under the axiom.
    c.theorems['none'] = replace(t, id='none', hypotheses=(), conclusion=('delta', False))
    assert set(sparse.conditional_refutations(c, s)) == set(s.sparse.candidates)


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


def test_selected_inventory_round_trip_and_fresh_load(tmp_path, monkeypatch):
    root, c, _, original = fixture(tmp_path, monkeypatch, all_witnesses=True)
    inventory = sparse.selected_inventory(original)
    select(root / "certificates/toy.json", inventory["rows"])
    assert load_content(root).slices["toy"].sparse.manifest == original
    select(root / "certificates/toy.json", inventory["rows"][:-1])
    assert load_content(root).slices["toy"].sparse.manifest["witness_count"] == len(inventory["rows"]) - 1
    assert sparse.proof_problems(c, c.slices["toy"])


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


@pytest.mark.parametrize("ambient", [True, False, None])
def test_open_question_requires_evidence_for_the_ambient_class(tmp_path, monkeypatch, ambient):
    from study_fixtures import problem, secondary, write

    root, _, _, _ = fixture(tmp_path, monkeypatch)
    secondary(root)
    problem(root, '[[~alpha, beta, gamma]]')
    study = root / "slices/toy.md"
    study.write_text(study.read_text().replace("sparse:", "ambient: [delta]\nsparse:"))
    for name, value in [("s110", True), ("s011", ambient)]:
        if value is not None:
            write(root / "spaces" / name / "delta.md",
                  f"---\nvalue: {str(value).lower()}\nstatus: lean\nlean: Toy.decl\n---\nA proof.\n")
    c = load_content(root)
    report = check_slice(c, c.slices["toy"])
    assert any("open, but the space s011 has it" in p for p in report.problems) == (ambient is True)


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
    monkeypatch.syspath_prepend(str(Path(__file__).resolve().parents[1] / "tools"))
    from topology_by_example import reconstruction
    monkeypatch.syspath_prepend(str(Path(__file__).resolve().parents[1] / "tools"))
    from select_study_witnesses import add_solution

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
    select(root / "certificates/toy.json", inventory["rows"])
    c = load_content(root)
    s = c.slices['toy']
    assert sparse.sparse_spaces(c, s) == ['s110']
    assert result_json(decide(c, s, 4))['expression'] == {'solution': 'TBE-OP-0001'}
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


def test_profile_dag_keeps_conditional_examples_out_of_zfc_seeds(tmp_path, monkeypatch):
    from topology_by_example.profile_dag import _collect_study_witness_bits

    _, c, _, _ = fixture(tmp_path, monkeypatch, conditional=True)
    s = c.slices["toy"]
    guarded = s.sparse.conditional_recipes[0]
    s.sparse.conditional_recipes = (guarded, guarded,
                                    sparse.ConditionalRecipe("s110", ("toy-axiom",)))
    assert _collect_study_witness_bits(c, s.properties, ()) == ({3}, {4})
    assert _collect_study_witness_bits(c, s.properties, ("extra",)) == (set(), set())


def test_solution_replay_reads_catalogue_once_per_batch(tmp_path, monkeypatch):
    from types import SimpleNamespace
    from topology_by_example import reconstruction
    from topology_by_example.profile_dag import _collect_study_witness_bits
    from topology_by_example.study_replay import replay

    root, c, _, _ = fixture(tmp_path, monkeypatch, allow_unresolved=True)
    s = c.slices["toy"]
    patterns = {"TBE-OP-0001": "001", "TBE-OP-0002": "110"}
    select(root / "certificates/toy.json", [
        {"pattern": pattern, "verified_witnesses": [f"solution({key.lower()})"]}
        for key, pattern in patterns.items()
    ])
    reads = []

    def read_catalogue(content):
        reads.append(content)
        rows = {key: sparse.solution_literals(s.properties, pattern) for key, pattern in patterns.items()}
        return rows, {key: SimpleNamespace(resolution="proved", lean_declaration="Example.result")
                      for key in patterns}

    monkeypatch.setattr(reconstruction, "catalogue_rows", read_catalogue)
    assert replay(c, s).unconditional == {3, 4}
    assert len(reads) == 1
    c = load_content(root)
    s = c.slices["toy"]
    reads.clear()
    assert _collect_study_witness_bits(c, s.properties, ()) == ({3, 4}, set())
    assert len(reads) == 1
    del patterns["TBE-OP-0002"]
    with pytest.raises(ValueError, match="not a proved single-carrier"):
        replay(c, s)
    assert len(reads) == 2
    with pytest.raises(ValueError, match="not a proved single-carrier"):
        _collect_study_witness_bits(c, s.properties, ())
    assert len(reads) == 3


def test_compose_proved_carriers_without_leaking_facts(tmp_path, monkeypatch):
    from types import SimpleNamespace
    from topology_by_example import reconstruction
    from topology_by_example.profile_seeds import compound_rows
    from topology_by_example.study_replay import replay

    root, c, _, _ = fixture(tmp_path, monkeypatch, allow_unresolved=True)
    records = {key: SimpleNamespace(resolution="proved", lean_declaration="Example.result")
               for key in ["TBE-OP-0001", "TBE-OP-0002"]}
    rows = {"TBE-OP-0001": [("gamma", False)], "TBE-OP-0002": [("beta", False)]}
    monkeypatch.setattr(reconstruction, "catalogue_rows", lambda _: (rows, records))
    recipe = "sum(solution(tbe-op-0001), sum(s001, solution(tbe-op-0002)))"
    select(root / "certificates/toy.json", [
        {"pattern": "000", "verified_witnesses": [recipe]},
    ])
    c = load_content(root)
    s = c.slices["toy"]
    original = set(c.spaces)
    assert replay(c, s).unconditional == {0}
    assert dict(compound_rows(c))[recipe] == dict.fromkeys(s.properties, False)
    assert result_json(decide(c, s, 0))["expression"] == {"recipe": recipe}
    assert set(c.spaces) == original
    assert sparse.sparse_spaces(c, s) == ["s001"]
    result = build_site(tmp_path / "site", root, SiteConfig(strict=True), with_sources=False)
    page = (result.out / "monographs/toy.html").read_text()
    assert all(key in page for key in records)
    records["TBE-OP-0001"].resolution = "disproved"
    with pytest.raises(ValueError, match="not a proved single-carrier"):
        list(compound_rows(c))
    with pytest.raises(ValueError, match="not a proved single-carrier"):
        replay(c, s)
    records["TBE-OP-0001"].resolution = "proved"
    rows["TBE-OP-0001"].clear()
    with pytest.raises(ValueError, match="unknown property"):
        replay(c, s)


@pytest.mark.parametrize("text", ["sum(foo, solution(nope))",
                                  "sum(solution(tbe-op-0001, foo), x)",
                                  "sum(foo, solution(TBE-OP-0001))"])
def test_invalid_solution_operand(text):
    with pytest.raises(ValueError, match="invalid solution recipe"):
        sparse.solution_ids(text)


def _install_parallel_sparse_study_tests() -> None:
    """Run independent non-parametrized (tmp_path, monkeypatch) tests across 4 forked workers
    during serial module runs."""
    import functools as _ft
    import inspect as _inspect
    import json as _json
    import os as _os
    import traceback as _tb

    g = globals()
    bg_funcs: dict[str, object] = {}
    for name, obj in list(g.items()):
        if not (name.startswith("test_") and callable(obj)):
            continue
        if hasattr(obj, "pytestmark"):
            continue
        if tuple(_inspect.signature(obj).parameters) == ("tmp_path", "monkeypatch"):
            bg_funcs[name] = obj

    bg_results: dict[str, tuple[bool, str]] | None = None

    for name, fn in bg_funcs.items():
        def _make_wrapper(_name, _fn):
            @_ft.wraps(_fn)
            def _wrapped(*args, **kwargs):
                if bg_results is not None and _name in bg_results:
                    ok, err = bg_results[_name]
                    if not ok:
                        raise AssertionError(err)
                    return None
                return _fn(*args, **kwargs)
            return _wrapped

        g[name] = _make_wrapper(name, fn)

    @pytest.fixture(scope="module", autouse=True)
    def _parallel_sparse_study_module_tests(request, tmp_path_factory):
        nonlocal bg_results
        selected = [
            item.originalname
            for item in request.session.items
            if item.fspath.basename == "test_sparse_studies.py" and item.originalname in bg_funcs
        ]
        n_workers = min(4, _os.process_cpu_count() or 1)
        if (
            len(selected) < 6
            or n_workers < 2
            or not hasattr(_os, "fork")
            or _os.environ.get("PYTEST_XDIST_WORKER")
        ):
            bg_results = None
            yield
            return
        # Pre-warm all commonly used read-only fixture templates before fork.
        for key in (
            (False, False, None),
            (True, False, None),
            (False, True, None),
            (False, True, True),
            (False, False, True),
        ):
            _cached_fixture_dir(*key)
        base = tmp_path_factory.mktemp("sparse_studies_par")
        buckets = [selected[i::n_workers] for i in range(n_workers)]
        children = []
        for wi, names in enumerate(buckets):
            if not names:
                continue
            r_fd, w_fd = _os.pipe()
            pid = _os.fork()
            if pid == 0:
                _os.close(r_fd)
                out = {}
                for name in names:
                    try:
                        tdir = base / f"w{wi}_{name}"
                        tdir.mkdir(parents=True, exist_ok=True)
                        with pytest.MonkeyPatch.context() as mp:
                            bg_funcs[name](tdir, mp)
                        out[name] = [True, ""]
                    except BaseException:
                        out[name] = [False, _tb.format_exc()]
                payload = _json.dumps(out).encode("utf-8")
                view = memoryview(payload)
                while view:
                    n = _os.write(w_fd, view)
                    view = view[n:]
                _os.close(w_fd)
                _os._exit(0)
            _os.close(w_fd)
            children.append((pid, r_fd, names))
        results: dict[str, tuple[bool, str]] = {}
        for pid, r_fd, names in children:
            parts = []
            while data := _os.read(r_fd, 65536):
                parts.append(data)
            _os.close(r_fd)
            _, status = _os.waitpid(pid, 0)
            raw = b"".join(parts).decode("utf-8", errors="replace")
            try:
                for k, v in _json.loads(raw).items():
                    results[k] = (v[0], v[1])
            except Exception:
                for k in names:
                    results[k] = (False, raw or f"worker exited with status {status}")
        bg_results = results
        try:
            yield
        finally:
            bg_results = None

    g["_parallel_sparse_study_module_tests"] = _parallel_sparse_study_module_tests


_install_parallel_sparse_study_tests()
