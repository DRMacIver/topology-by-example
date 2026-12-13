"""Construction proof exports replay evidence and retain explicit assumptions."""
from dataclasses import replace
import hashlib
from pathlib import Path
import re

import pytest

from topology_by_example.construction_lean import SharedProof, render_witnesses
from topology_by_example.content import Axiom, Case, evaluate, load_content


@pytest.fixture
def toy():
    content = load_content(Path(__file__).parent / 'fixtures' / 'content')
    content.spaces = {key: value for key, value in content.spaces.items()
                      if key in ('s001', 's011', 's110')}
    content.theorems = {key: replace(value, status='lean', lean='Toy.' + key.replace('-', '_'))
                        for key, value in content.theorems.items() if value.kind == 'transfer'}
    rows = {'s001': (True, False, True), 's011': (False, True, True),
            's110': (True, True, False)}
    template = next(value for space in content.spaces.values() for value in space.values.values())
    for sid, bits in rows.items():
        space = content.spaces[sid]
        space.lean = {'type': 'Toy.' + sid, 'module': 'Toy'}
        space.values = {pid: replace(template, space=sid, property=pid,
                                     value=str(bit).lower(), status='lean',
                                     lean='Toy.' + sid + '_' + pid, lean_proof=None)
                        for pid, bit in zip(('alpha', 'beta', 'gamma'), bits)}
    return content


def witness(index=0, recipe='s001', assignment=(('alpha', True),)):
    return dict(query_index=index, recipe=recipe, assignment=assignment)


def axioms(content):
    for name in ('a', 'b'):
        content.axioms[name] = Axiom(name, name, name, 'cited', '', Path('/tmp/axiom'), lean='True')
    base = load_content(Path(__file__).parent / 'fixtures' / 'content').theorems['alpha-implies-beta']
    content.theorems['a-implies-b'] = replace(
        base, id='a-implies-b', kind='general', axioms=(), hypotheses=(), conclusion=None,
        axiom_implication=('a', 'b'), lean='Toy.a_implies_b', status='lean')


def test_heterogeneous_queries_share_facts_and_prove_actual_existence(toy):
    source, manifest = render_witnesses(toy, [
        witness(2), witness(7, assignment=(('beta', False), ('alpha', True), ('alpha', True))),
        witness(8, ' sum( s001, s011 ) ', (('gamma', True),)),
    ])
    assert manifest['status'] == 'generated-unchecked'
    assert manifest['assumptions'] == []
    assert [item['query_index'] for item in manifest['witnesses']] == [2, 7, 8]
    assert manifest['witnesses'][1]['assignment'] == [['beta', False], ['alpha', True]]
    assert manifest['witnesses'][2]['recipe'] == 'sum(s001, s011)'
    assert 'theorem witness2 : (ToyAlpha Toy.s001) := fact0' in source
    assert 'theorem witness7 : (¬(ToyBeta Toy.s001)) ∧ (ToyAlpha Toy.s001)' in source
    assert source.count('theorem fact0 :') == 1
    for index in (2, 7, 8):
        assert f'assert_standard_axioms witness{index}' in source
        assert f'assert_standard_axioms existsWitness{index}' in source
        assert f'theorem existsWitness{index} : ∃ (X : Type) (_t : TopologicalSpace X)' in source
    assert 'sorry' not in source and '\naxiom ' not in source
    assert manifest['source_sha256'] == hashlib.sha256(source.encode()).hexdigest()


@pytest.mark.parametrize('changes', [
    {'query_index': -1}, {'query_index': True}, {'recipe': None}, {'recipe': 's001!'},
    {'recipe': 'sum(s001)'}, {'recipe': 'S123'}, {'assignment': []},
    {'assignment': [('alpha', 'true')]}, {'assignment': [('alpha', 1)]},
    {'assignment': [('missing', True)]}, {'assignment': [('alpha', True), ('alpha', False)]},
    {'assignment': [('alpha', False)]}, {'assignment': ['alpha']},
])
def test_invalid_or_unsupported_claims_are_rejected(toy, changes):
    entry = witness()
    entry.update(changes)
    with pytest.raises(ValueError):
        render_witnesses(toy, [entry])


def test_duplicate_query_indices_rejected(toy):
    with pytest.raises(ValueError, match='unique nonnegative'):
        render_witnesses(toy, [witness(), witness()])


def test_empty_batch_has_no_witness_claims(toy):
    source, manifest = render_witnesses(toy, [])
    assert manifest['witnesses'] == []
    assert 'theorem witness' not in source
    assert 'theorem existsWitness' not in source


@pytest.mark.integration
def test_shared_side_conditions_do_not_capture_consumer_locals():
    prover = SharedProof(load_content(), term_mode=True)
    prover.lines = ["-- consumer one"]
    first, typ = prover.condition('discrete-ordinal-limit-successors', 'nonempty')
    declarations = tuple(prover.declarations)
    prover.lines = ["-- consumer two"]
    second, next_typ = prover.condition('discrete-ordinal-limit-successors', 'nonempty')
    assert typ == next_typ and first != second
    assert tuple(prover.declarations) == declarations
    assert len(prover.lines) == 2
    assert all('consumer' not in declaration for declaration in declarations)
    assert 'condition' in prover.lines[-1]


def test_small_carrier_existence_transports_both_signs_without_larger_universe(toy):
    toy.spaces['s001'].lean['type'] = 'ULift.{1} Nat'
    for prop in ('alpha', 'beta'):
        toy.properties[prop] = replace(toy.properties[prop], lean_invariant='Toy.' + prop + '_iff')
    source, _ = render_witnesses(toy, [witness(assignment=(('alpha', True), ('beta', False)))])
    assert '∃ (X : Type) (_t : TopologicalSpace X)' in source
    assert 'let smallEquiv := (equivShrink.{0} (ULift.{1} Nat)).symm' in source
    assert 'let := smallEquiv.topologicalSpace' in source
    assert 'refine ⟨Shrink.{0} (ULift.{1} Nat), inferInstance, ?_⟩' in source
    assert '(Toy.alpha_iff smallEquiv.homeomorph).mpr fact0' in source
    assert '(not_congr (Toy.beta_iff smallEquiv.homeomorph)).mpr fact1' in source


def test_replay_ignores_lower_status_facts_and_original_caches(toy):
    space = toy.spaces['s001']
    space.values['alpha'] = replace(space.values['alpha'], status='proved')
    assert evaluate(toy, 's001').get('alpha') is True
    before = dict(toy._rows)
    with pytest.raises(ValueError, match='not verified'):
        render_witnesses(toy, [witness()])
    assert toy._rows == before
    assert space.values['alpha'].status == 'proved'


def test_registration_and_rendering_leave_original_inputs_unchanged(toy):
    spaces, rows, theorems = dict(toy.spaces), dict(toy._rows), dict(toy.theorems)
    render_witnesses(toy, [witness(recipe='sum(s001, s011)', assignment=(('gamma', True),))])
    assert toy.spaces == spaces and toy._rows == rows and toy.theorems == theorems
    assert 'sum(s001, s011)' not in toy.spaces


def test_local_derived_axiom_names_do_not_escape_shared_lemmas(toy):
    axioms(toy)
    space = toy.spaces['s001']
    for prop in ('alpha', 'gamma'):
        space.values[prop] = replace(space.values[prop], value='independent',
                                    cases=(Case(('b',), True, 'lean', 'Toy.under_b'),))
    prover = SharedProof(toy, ('a',))
    first = prover.prove('s001', 'alpha')
    second = prover.prove('s001', 'gamma')
    assert first == '(fact0 branchAxiom1)' and second == '(fact1 branchAxiom1)'
    assert prover.ax == {'a': 'branchAxiom1'}
    assert len(prover.declarations) == 2
    for declaration in prover.declarations:
        assert '(branchAxiom1 : True)' in declaration
        assert 'Toy.a_implies_b' in declaration
        assert 'Toy.under_b' in declaration
        # Every axiom proof local passed to under_b is declared in that lemma.
        local = re.search(r'\(Toy.under_b\) (h\d+)', declaration)[1]
        assert f'have {local} :' in declaration


def test_conditional_carrier_and_direct_proof_requirements_are_bound(toy):
    axioms(toy)
    space = toy.spaces['s001']
    space.requires = ('b',)
    space.lean = {'type': 'Toy.Conditional required_pos_b', 'module': 'Toy'}
    space.values['alpha'] = replace(space.values['alpha'], lean_proof='Toy.proof required_pos_b')
    with pytest.raises(ValueError, match='conditional seed'):
        render_witnesses(toy, [witness()])
    source, manifest = render_witnesses(toy, [witness()], assume=(a for a in ['a', 'a']))
    assert manifest['assumptions'] == ['a']
    assert manifest['assumption_closure'] == ['a', 'b']
    assert 'theorem contextAxiom0 (branchAxiom1 : True)' in source
    assert 'assert_standard_axioms contextAxiom0' in source
    assert 'required_pos_b' not in source
    assert 'Toy.Conditional (contextAxiom0 branchAxiom1)' in source
    assert 'Toy.proof (contextAxiom0 branchAxiom1)' in source
    assert space.lean['type'] == 'Toy.Conditional required_pos_b'
    assert space.values['alpha'].lean_proof == 'Toy.proof required_pos_b'


@pytest.mark.parametrize('assume', [('missing',), ('a', '~b')])
def test_invalid_axiom_context_is_rejected(toy, assume):
    axioms(toy)
    with pytest.raises(ValueError):
        render_witnesses(toy, [witness()], assume=assume)


def test_negative_assumption_is_an_explicit_proposition_hypothesis(toy):
    axioms(toy)
    source, manifest = render_witnesses(toy, [witness()], assume=('~a',))
    assert '(branchAxiom1 : ¬(True))' in source
    assert manifest['assumptions'] == ['~a']


def test_missing_lean_metadata_fails_before_emission(toy):
    toy.spaces['s001'].lean = None
    with pytest.raises(ValueError, match='lacks a Lean type'):
        render_witnesses(toy, [witness()])
    toy.properties['alpha'].lean = None
    with pytest.raises(ValueError, match='lacks a Lean expression'):
        render_witnesses(toy, [witness()])


@pytest.mark.integration
def test_real_conditional_carriers_and_characterisation_templates_render():
    content = load_content()
    source, manifest = render_witnesses(content, [
        witness(0, 'nyikos-diamond-dowker', (('normal', True),)),
        witness(3, 'generic-luzin-set', (('metrizable', True),)),
    ], assume=('diamond',))
    assert manifest['assumptions'] == ['diamond']
    assert 'ch' in manifest['assumption_closure']
    assert 'required_pos_' not in source
    assert 'TopologyByExample.NyikosDowker.Space branchAxiom1' in source
    assert 'assert_standard_axioms existsWitness3' in source


def characterisation(content):
    base = load_content(Path(__file__).parent / 'fixtures' / 'content').theorems['alpha-implies-beta']
    content.properties['alpha'].lean_invariant = 'Toy.alpha_invariant'
    content.theorems['toy-characterisation'] = replace(
        base, id='toy-characterisation', kind='characterisation',
        hypotheses=(('gamma', True),), conclusion=None, spaces=('s001',),
        lean='Toy.characterisation', status='lean')
    content.spaces['s011'].values.pop('alpha')


def test_induced_characterisation_facts_use_existing_uniform_proofs(toy):
    characterisation(toy)
    source, _ = render_witnesses(toy, [witness(recipe='s011')])
    assert 'private theorem «construction_induced.toy-characterisation.alpha.True»' in source
    assert 'Toy.characterisation (X := X)' in source
    assert 'Toy.alpha_invariant h.some' in source
    assert 'assert_standard_axioms existsWitness0' in source


def test_unused_induced_rules_are_not_reconstructed(toy, monkeypatch):
    from topology_by_example import construction_lean

    characterisation(toy)

    def unsupported(*args):
        raise AssertionError('unused characterisation proof was reconstructed')

    monkeypatch.setattr(construction_lean, '_induced', unsupported)
    # s001 is an asserted witness, even though an induced implication is available.
    source, _ = render_witnesses(toy, [witness()])
    assert 'construction_induced' not in source
    empty, _ = render_witnesses(toy, [])
    assert 'construction_induced' not in empty


def test_discovered_rules_and_named_facts_are_scoped_to_one_replay(toy):
    from topology_by_example.reconstruction import Rule

    del toy.spaces['s001'].values['beta']
    edge = Rule('toy', (('alpha', True),), ('beta', False), 'Toy.other h0', ('Toy.Other',))
    request = [witness(assignment=(('beta', False),))]
    source, _ = render_witnesses(toy, request, checked_rules=[edge],
                                 cell_modules={('s001', 'alpha'): 'Toy.Solved',
                                               ('s011', 'alpha'): 'Toy.Unused'})
    assert 'import Toy.Solved' in source
    assert 'import Toy.Other' in source
    assert 'Toy.Unused' not in source
    assert 'DiscoveryRule0 _ inferInstance' in source
    assert 'discovery.0' not in toy.theorems
    with pytest.raises(ValueError):
        render_witnesses(toy, request)


def test_order_topology_uses_the_quantified_order_on_concrete_carriers(toy):
    pid = 'complete-linearly-orderable'
    original = '∃ o : CompleteLinearOrder X, letI := o; OrderTopology X'
    toy.properties[pid] = replace(toy.properties['alpha'], id=pid, lean=original)
    values = toy.spaces['s001'].values
    values[pid] = replace(values['alpha'], property=pid)
    source, _ = render_witnesses(toy, [witness(assignment=((pid, True),))])
    assert '@OrderTopology Toy.s001 inferInstance o.toLinearOrder.toPartialOrder.toPreorder' in source
    assert 'first | exact Toy.s001_alpha | exact ⟨inferInstance, inferInstance⟩' in source
    assert toy.properties[pid].lean == original


def test_conditional_tactic_has_a_type_before_axiom_application(toy):
    axioms(toy)
    space = toy.spaces['s001']
    case = Case(('a',), True, 'lean', 'Toy.under_a', 'by exact Toy.under_a')
    space.values['alpha'] = replace(space.values['alpha'], value='independent', cases=(case,))
    prover = SharedProof(toy, ('a',))
    prover.prove('s001', 'alpha')
    declaration, = prover.declarations
    assert '(show (True) → (' in declaration
    assert 'from by exact Toy.under_a) branchAxiom1' in declaration
