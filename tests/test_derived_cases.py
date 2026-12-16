"""Conditional transfer proofs stay derived, checked, and visible in publishing builds."""
import dataclasses
import re
import shutil
from pathlib import Path

import pytest
import study_fixtures as sf
from test_site import leanify
from topology_by_example.content import (derived_cases, facts, grid, load_content,
                                        space_row, validate_content)
from topology_by_example.site import SiteConfig, build_site
from topology_by_example.site.publish import lean_only, listed_spaces


@pytest.fixture
def conditional_sum(tmp_path):
    root = shutil.copytree(Path(__file__).parent / 'fixtures/content', tmp_path / 'content')
    sf.independent_study(root)
    sf.write(root / 'spaces/pair/index.md', '''---
name: Conditional sum
construction: {operator: sum, args: [s011, s001]}
lean: null
---
A sum whose second summand has an independent property.
''')
    for sid in ["s011", "s001"]:
        p = root / "spaces" / sid / "index.md"
        p.write_text(p.read_text().replace("construction: base", "forms: {subject: the toy space " + sid + "}\nconstruction: base"))
    return leanify(root)


def test_complementary_transfer_is_derived_and_cached(conditional_sum):
    c = load_content(conditional_sum)
    assert not validate_content(c)
    assert 'beta' not in c.spaces['pair'].values
    assert space_row(c, 'pair').get('beta') is None
    cases = derived_cases(c, 'pair', 'beta')
    assert [cs.value for cs in cases] == [False, True]
    assert cases is derived_cases(c, 'pair', 'beta')
    assert all(not cs.derivation.asserted for cs in cases)
    cell = next(x for x in grid(c) if x.space == 'pair' and x.property == 'beta')
    assert cell.value == 'independent' and cell.status == 'lean' and cell.cases == cases
    # Secondary properties use the same discovery, and explicit assumptions still resolve a branch.
    c.properties['beta'] = dataclasses.replace(c.properties['beta'], role='secondary')
    assert next(x for x in facts(c, 'pair') if x.property == 'beta').cases == cases
    assert next(x for x in facts(c, 'pair', ['toy-axiom']) if x.property == 'beta').value == 'false'


def test_missing_consistency_does_not_establish_independence(conditional_sum):
    c = load_content(conditional_sum)
    c.axioms['toy-axiom'] = dataclasses.replace(c.axioms['toy-axiom'], references=())
    assert not derived_cases(c, 'pair', 'beta')
    assert next(x for x in grid(c) if x.space == 'pair' and x.property == 'beta').value == 'unknown'


@pytest.mark.parametrize('status', ['lean', 'proved', 'mixed'])
def test_remaining_report_includes_derived_independence(conditional_sum, status):
    from topology_by_example import remaining as R
    from topology_by_example.frontier import Sources

    c = load_content(conditional_sum)
    if status == 'mixed':
        value = c.spaces['s001'].values['beta']
        value.cases = (dataclasses.replace(value.cases[0], status='proved'), *value.cases[1:])
        assert {cs.status for cs in derived_cases(c, 'pair', 'beta')} == {'lean', 'proved'}
        status = 'proved'
    else:
        c.theorems['sum-beta'] = dataclasses.replace(c.theorems['sum-beta'], status=status)
    idx = R.SourceIndex.build(c, Sources())
    target = R.Target('pair', 'Conditional sum', 'content')
    report = R.analyse(c, idx, target)
    cell = report.cells['beta']
    expected = next(x for x in grid(c) if x.space == 'pair' and x.property == 'beta')
    assert cell.ours == expected.value == 'independent'
    assert cell.status == expected.status == status
    assert cell.settled and cell.how == 'derived conditional cases'
    assert 'beta' not in c.spaces['pair'].values


def test_unverified_branch_not_published(conditional_sum, tmp_path):
    p = conditional_sum / 'spaces/s001/beta.md'
    p.write_text(p.read_text().replace('value: true, status: lean, lean: Toy.decl',
                                      'value: true, status: proved'))
    c = load_content(conditional_sum)
    assert derived_cases(c, 'pair', 'beta')
    pub = lean_only(c)
    assert not derived_cases(pub, 'pair', 'beta')
    listed, _ = listed_spaces(pub, ['top','s011','s110','s001','pair'])
    assert 'pair' in listed and 's001' in listed
    for axiom in ('toy-axiom', '~toy-axiom'):
        assert space_row(pub, 'pair', [axiom]).get('beta') is None
    built = build_site(tmp_path / 'site', conditional_sum, with_sources=False)
    assert built.site.cell[('pair', 'beta')].value == 'unknown'
    page = (built.out / 'spaces/pair.html').read_text()
    sec = re.search(r'<section class="cell-detail" id="p-beta".*?</section>', page, re.S).group(0)
    assert 'Currently unknown here' in sec
    assert 'Independent of ZFC' not in sec and 'conditional-proof' not in sec


def test_branch_proofs_generated_and_rendered(conditional_sum, tmp_path):
    c = load_content(conditional_sum)
    result = build_site(tmp_path / 'site', conditional_sum, SiteConfig(strict=True), with_sources=False)
    html = (result.out / 'spaces/pair.html').read_text()
    assert 'Independent of ZFC. Its value in each case:' in html
    assert 'conditional-proof' in html and 'sum-beta' in html
    assert 'spaces/s001.html#p-beta' in html
    assert 'Not yet settled' not in html
    assert 'pair/beta' not in {str(x.relative_to(conditional_sum)) for x in conditional_sum.rglob('*.md')}


def test_nested_constructions_keep_branch_chains(conditional_sum):
    sf.write(conditional_sum / 'spaces/nested/index.md', '''---
name: Nested conditional sum
construction: {operator: sum, args: [s011, pair]}
lean: {type: Toy, module: Toy}
---
A second sum.
''')
    c = load_content(conditional_sum)
    cases = derived_cases(c, 'nested', 'beta')
    assert [cs.value for cs in cases] == [False, True]
    assert any(s == 'pair' for s, _, _ in cases[0].derivation.premises)
    # Re-deriving from the Lean-only view must not reuse a stale full-content cache.
    c.theorems['sum-beta'] = dataclasses.replace(c.theorems['sum-beta'], status='proved')
    pub = lean_only(c)
    assert not derived_cases(pub, 'nested', 'beta')


@pytest.mark.parametrize('required_space', ['pair', 's001'])
def test_conditional_existence_does_not_establish_zfc_independence(conditional_sum, required_space):
    c = load_content(conditional_sum)
    c.spaces[required_space].requires = ('toy-axiom',)
    assert not derived_cases(c, 'pair', 'beta')
    cell = next(x for x in grid(c) if x.space == 'pair' and x.property == 'beta')
    # The row describes the space under its construction assumption. It may use
    # that branch, but cannot advertise two consistent ZFC alternatives.
    assert cell.value == 'false'
    assert space_row(c, 'pair', ['~toy-axiom']).contradictions


def test_unverified_side_condition_not_published(conditional_sum, tmp_path):
    sf.write(conditional_sum / 'conditions.yaml', sf.NONEMPTY_CONDITION.replace('nonempty', 'pointed'))
    p = conditional_sum / 'spaces/s011/index.md'
    p.write_text(p.read_text().replace('construction: base',
        'conditions: [{condition: pointed, status: proved}]\nconstruction: base'))
    p = conditional_sum / 'theorems/sum-beta.md'
    p.write_text(p.read_text().replace('rule: iff-all', 'conditions: [arg1.pointed]\nrule: iff-all'))
    c = load_content(conditional_sum)
    assert len(derived_cases(c, 'pair', 'beta')) == 2
    assert all(cs.status == 'proved' for cs in derived_cases(c, 'pair', 'beta'))
    pub = lean_only(c)
    assert not pub.spaces['s011'].conditions
    assert not derived_cases(pub, 'pair', 'beta')
    listed, _ = listed_spaces(pub, ['top', 's011', 's110', 's001', 'pair'])
    assert 'pair' in listed and 's011' in listed
    for axiom in ('toy-axiom', '~toy-axiom'):
        assert space_row(pub, 'pair', [axiom]).get('beta') is None
    built = build_site(tmp_path / 'site', conditional_sum, with_sources=False)
    assert built.site.cell[('pair', 'beta')].value == 'unknown'
    page = (built.out / 'spaces/pair.html').read_text()
    sec = re.search(r'<section class="cell-detail" id="p-beta".*?</section>', page, re.S).group(0)
    assert 'Currently unknown here' in sec
    assert 'Independent of ZFC' not in sec and 'conditional-proof' not in sec


def test_contextual_backward_transfer_is_not_advertised(conditional_sum):
    c = load_content(conditional_sum)
    base = c.theorems['sum-beta']
    for prop in ('forwarded', 'extra'):
        c.properties[prop] = dataclasses.replace(c.properties['beta'], id=prop)
    for tid, clauses in [
        ('factor-forward', ((('arg2','beta',False),('arg1','forwarded',True)),
                            (('arg2','beta',True),('arg1','forwarded',False)))),
        ('result-back', ((('arg1','forwarded',False),('result','extra',True)),
                         (('arg1','forwarded',True),('result','extra',False))))]:
        c.theorems[tid] = dataclasses.replace(base,id=tid,rule=None,rule_property=None,clauses=clauses)
    assert space_row(c,'pair',['toy-axiom']).get('extra') is False
    assert space_row(c,'pair',['~toy-axiom']).get('extra') is True
    assert not derived_cases(c,'pair','extra')


def test_missing_argument_is_left_for_validation(conditional_sum):
    c = load_content(conditional_sum)
    c.spaces['pair'].args = ('missing', 's001')
    derived_cases(c,'pair','beta')
    assert any('missing' in problem for problem in validate_content(c))


def test_nested_contradiction_blocks_independence(conditional_sum):
    c = load_content(conditional_sum)
    base = c.theorems['alpha-implies-beta']
    c.theorems['contradict-branch'] = dataclasses.replace(base,id='contradict-branch',
        hypotheses=(('delta',True),),conclusion=('beta',True),axioms=('toy-axiom',))
    assert space_row(c,'s001',['toy-axiom']).contradictions
    assert not derived_cases(c,'pair','beta')


def test_iterable_assumptions_and_published_split_identity(conditional_sum):
    from topology_by_example.content import Case
    c = load_content(conditional_sum)
    c.properties['beta'] = dataclasses.replace(c.properties['beta'],role='secondary')
    assert facts(c,'pair',iter(())) == facts(c,'pair')
    assert facts(c,'pair',iter(['toy-axiom'])) == facts(c,'pair',['toy-axiom'])
    original = c.axioms['toy-axiom']
    c.axioms['a-draft'] = dataclasses.replace(original,id='a-draft')
    c.axioms['z-lean'] = dataclasses.replace(original,id='z-lean')
    v = c.spaces['s001'].values['beta']
    c.spaces['s001'].values['beta'] = dataclasses.replace(v,status='proved',cases=(
        Case(('a-draft',),False,'proved'),Case(('~a-draft',),True,'lean','Toy.yes')))
    c.spaces['s001'].values['delta'] = dataclasses.replace(v,property='delta',status='lean',cases=(
        Case(('z-lean',),False,'lean','Toy.no'),Case(('~z-lean',),True,'lean','Toy.yes')))
    base = c.theorems['alpha-implies-beta']
    c.theorems['delta-beta'] = dataclasses.replace(base,id='delta-beta',hypotheses=(('delta',True),))
    c.theorems['not-delta-not-beta'] = dataclasses.replace(base,id='not-delta-not-beta',
        hypotheses=(('delta',False),),conclusion=('beta',False))
    c._rows.clear()
    full = derived_cases(c,'pair','beta')
    pub = derived_cases(lean_only(c),'pair','beta')
    assert full[0].axioms == pub[0].axioms == ('z-lean',)
