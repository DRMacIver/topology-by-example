"""Exhaustive small examples for the single and two-property audit."""

import csv
from contextlib import closing
from dataclasses import replace
from itertools import product
from pathlib import Path
from types import SimpleNamespace

import pytest

from topology_by_example.content import expand_rule, load_content
from topology_by_example.pair_coverage import (
    Answer, Theory, _ConditionalProfiles, _consistency, _extra_facts, _measurable_examples,
    _quasi_polish_products, _separable_dowker, _signed_solutions, assignments, canonical_rules, constructions,
    link_open_questions, named_profiles, recipes, record, write_csv,
)

VARS = {'a': 1, 'b': 2, 'c': 3}
A, B, C = ((p, True) for p in VARS)
NA, NB, NC = ((p, False) for p in VARS)


def test_every_assignment_once_even_if_nonminimal():
    cases = list(assignments(VARS))
    assert len(set(cases)) == len(cases) == 6 + 3 * 4
    assert set(cases[:6]) == {(lit,) for lit in (A, B, C, NA, NB, NC)}
    assert set(cases[6:10]) == set(product((A, NA), (B, NB)))


def test_closure_and_exclusions_match_exhaustive_truth_table():
    clauses = [('left', (-1, 2, 3)), ('right', (-1, -2, 3)), ('neg', (-3, -2))]
    models = [set(m) for m in product(*[(i, -i) for i in VARS.values()])
              if all(set(m).intersection(clause) for _, clause in clauses)]
    with closing(Theory(VARS, clauses)) as theory:
        exclusions = dict(theory.refutations(assignments(VARS)))
        for q in assignments(VARS):
            possible = [m for m in models if set(theory.encode(q)) <= m]
            if possible:
                forced = set.intersection(*possible)
                assert set(theory.encode(theory.consequences(q))) == forced
                assert q not in exclusions
            else:
                assert q in exclusions
                with pytest.raises(ValueError, match='Inconsistent'):
                    theory.consequences(q)
        assert set(exclusions[A, NC]) == {'left', 'right'}
    with pytest.raises(ValueError, match='Inconsistent'):
        Theory(VARS, [('a', [1]), ('not a', [-1])])


def test_profiles_cannot_be_combined_and_models_are_not_examples():
    answers = {q: Answer() for q in assignments(VARS)}
    with closing(Theory(VARS, [('a implies c', [-1, 3])])) as theory:
        record(answers, theory, {'one': {A}, 'two': {B}})
        assert answers[A, B].status == 'missing'
        assert answers[A, C].examples == {'': 'one'}
        assert answers[A, NC].refutations == {'': ('a implies c',)}
        record(answers, theory, {'three': {A, B}}, 'ch')
        assert answers[A, B].status == 'conditional witness'
        record(answers, theory, {'four': {A, B}}, '~ch')
        assert answers[A, B].status == 'witness by cases'
        assert answers[A, C].examples == {'': 'one'}
        assert answers[NA,].status == 'missing'


def test_ordinary_profiles_strengthened_under_other_axioms():
    # Neither guarded clause alone forces C from A. Together they do, by
    # a case split on B. Only use them jointly when the context permits it.
    left, right = ('left', [-1, 2, 3]), ('right', [-1, -2, 3])
    with closing(Theory(VARS, [])) as base:
        answers = {(A, C): Answer()}
        closed = {'ordinary': frozenset({A}), 'other': frozenset({NA})}
        _, support = record(answers, base, closed)
        index = _ConditionalProfiles(base, closed, support)
    for name, rules in [('l', [left]), ('r', [right]), ('both', [left, right]),
                        ('r-again', [right]), ('same', [right, left])]:
        with closing(Theory(VARS, rules)) as sub:
            stronger = index.strengthened(sub)
            assert 'other' not in stronger
            record(answers, sub, stronger, name)
    assert answers[A, C].examples == {'both': 'ordinary', 'same': 'ordinary'}


def test_conditional_index_matches_full_reclosure():
    rows = {str(i): frozenset(q) for i, q in enumerate(assignments(VARS))}
    plain = [('A implies B', [-1, 2])]
    with closing(Theory(VARS, plain)) as base:
        closed = {k: base.consequences(q) for k, q in rows.items() if q != {A, NB}}
        _, support = record({}, base, closed)
        index = _ConditionalProfiles(base, closed, support)
    clauses = [('left', [-1, 2, 3]), ('right', [-1, -2, 3]), ('third', [1, -2, -3])]
    for flags in product((False, True), repeat=len(clauses)):
        rules = plain + [c for c, present in zip(clauses, flags) if present]
        with closing(Theory(VARS, rules)) as sub:
            try:
                expected = {k: sub.consequences(row) for k, row in closed.items()}
            except ValueError:
                with pytest.raises(ValueError, match='Inconsistent'):
                    index.strengthened(sub)
            else:
                assert closed | index.strengthened(sub) == expected


def test_assumptions_and_consistency_are_kept_separate():
    assert Answer({'x,y': 'one', '~x,y': 'two'}).status == 'conditional witness'
    assert Answer({'x': 'one'}, {'~x': ('rule',)}).status == 'both conditional'
    assert Answer({}, {'x': ('rule',), '~x': ('lemma',)}).status == 'impossible by cases'
    assert Answer({}, {'x': ('rule',)}).status == 'conditional exclusion'
    with closing(Theory(VARS, [('a implies c', [-1, 3])])) as theory:
        answers = {(A, B): Answer(), (A,): Answer(), (B, NC): Answer()}
        _consistency(answers, theory, {'space': set()},
                     {'first': ('space', {A}), 'second': ('space', {B})}, {'third': [-3]})
        assert answers[A, B].status == 'conditional exclusion'
        assert answers[B, NC].status == 'missing'
        assert answers[A,].status == 'both conditional'


def test_triples_require_every_literal_on_the_same_space():
    with closing(Theory(VARS, [])) as theory:
        answers = {(A, NB, C): Answer()}
        record(answers, theory, {'ac': {A, C}, 'ab': {A, NB}, 'bc': {NB, C}})
        assert answers[A, NB, C].status == 'missing'
        record(answers, theory, {'abc': {A, NB, C}})
        assert answers[A, NB, C].examples == {'': 'abc'}


def test_legacy_signs_include_consolidated_proofs_and_skip_ambiguity(tmp_path):
    old, new = tmp_path / 'Resolved', tmp_path / 'Solutions'
    old.mkdir()
    award = SimpleNamespace(lean_declaration='Example.answer', side='resolved')
    entries = {'id': SimpleNamespace(short_lean_name='Claim', awards=[award])}
    (old / 'Batch.lean').write_text('public theorem answer : ¬ Problems.Claim := by')
    assert _signed_solutions(entries, new, old) == {'id': 'disproved'}
    new.mkdir()
    (new / 'Elsewhere.lean').write_text('theorem answer : Claim := by')
    assert _signed_solutions(entries, new, old) == {}


def test_named_sum_without_a_carrier_uses_both_operands_and_their_requirements():
    c = load_content(Path(__file__).parent / 'fixtures/content')
    c.spaces['s110'].lean = {'type': 'First'}
    assert 'pair' not in dict(named_profiles(c))
    c.spaces['s001'].lean = {'type': 'Second'}
    assert 'pair' in dict(named_profiles(c))
    c.spaces['s001'].requires = ('ch',)
    assert 'pair' not in dict(named_profiles(c))
    c.spaces['s001'].requires = ()
    c.operators['sum'].stub = True
    assert 'pair' not in dict(named_profiles(c))


def test_extra_recipes_require_joint_consistency_and_stay_out_of_zfc():
    c = load_content(Path(__file__).parent / 'fixtures/content')
    c.slices.clear()
    refs = [SimpleNamespace(note='consistency'), SimpleNamespace(note='consistency of the negation')]
    for axiom in ('a', 'b'):
        c.axioms[axiom] = SimpleNamespace(id=axiom, references=refs)
    large = ('measurable cardinal',)
    expr = 'sum(first,second)'
    extra = [(('a',), expr), (('~a',), 'second'), (large, 'sum(first,large)')]
    assert recipes(c, extra) == {key: {value} for key, value in extra}
    for invalid in ((), ('bad',), ('a', 'a'), ('a', '~a'), ('a', 'b'), ('a', *large)):
        with pytest.raises(ValueError):
            recipes(c, [(invalid, expr)])
    with pytest.raises(ValueError, match='syntax'):
        recipes(c, [(('a',), 'sum(')])
    v, rules = canonical_rules(c)
    with closing(Theory(v, rules)) as theory:
        with pytest.raises(ValueError, match='No witness for operand first'):
            constructions(c, theory, {'second': set()}, [expr], ('~a',))


def test_nested_recipe_uses_theory_and_checks_arity_and_existence():
    c = load_content(Path(__file__).parent / 'fixtures/content')
    c.theorems = {k: t for k, t in c.theorems.items() if t.kind == 'transfer'}
    for t in c.theorems.values():
        t.status = 'lean'
    v, rules = canonical_rules(c)
    profiles = {'one': {('alpha', True)}, 'two': {('beta', True), ('alpha', False)}}
    rules.append(('alpha implies beta', [-v['alpha'], v['beta']]))
    with closing(Theory(v, rules)) as theory:
        key = 'sum(one, sum(one, two))'
        expected = {('beta', True), ('alpha', False)}
        assert expected <= constructions(c, theory, profiles, [key])[key]
        for bad in ['sum(one)', 'sum(one, unknown)', 'invalid(one)']:
            with pytest.raises(ValueError):
                constructions(c, theory, profiles, [bad])


def test_common_quotient_preserves_both_signs_inside_nested_recipes():
    from topology_by_example.profile_dag import SAME_QUOTIENT

    c = load_content(Path(__file__).parent / 'fixtures/content')
    c.operators['double'] = replace(c.operators['sum'], id='double', arity=1)
    c.properties['alpha'].lean_invariant = 'alpha_invariant'
    law = replace(c.theorems['sum-alpha'], status='lean', operator='kolmogorov-quotient',
                  clauses=expand_rule('iff-all', 'alpha', 1))
    bridge = replace(law, id=SAME_QUOTIENT, kind='general', rule=None, rule_property=None,
                     operator=None, lean='TopologyByExample.blowUps_separationQuotient',
                     concerns={'operators': ('kolmogorov-quotient', 'double')})
    c.theorems = {'law': law, SAME_QUOTIENT: bridge}
    v, rules = canonical_rules(c)
    inputs = {'one': {('alpha', True)}, 'two': {('alpha', False)}}
    yes, no = 'double(one)', 'double(double(two))'
    with closing(Theory(v, rules)) as theory:
        def replay(axioms=()):
            return constructions(c, theory, inputs, (yes, no), axioms)

        assert replay() == {yes: inputs['one'], no: inputs['two']}
        c.theorems['law'] = replace(law, rule=None, rule_property=None)
        assert replay() == {yes: inputs['one'], no: inputs['two']}
        for changes in ({'rule': 'all-implies', 'clauses': law.clauses[:1]},
                        {'conditions': (('arg1', 'nonempty'),)},
                        {'status': 'proved'}, {'axioms': ('ch',)}):
            c.theorems['law'] = replace(law, **changes)
            assert not any(replay().values())
        assert replay(('ch',))[no] == inputs['two']
        c.theorems['law'] = law
        for changes in ({'lean': 'other'}, {'status': 'proved'}, {'concerns': {}}):
            c.theorems[SAME_QUOTIENT] = replace(bridge, **changes)
            assert not any(replay().values())
        c.theorems[SAME_QUOTIENT] = bridge
        c.properties['alpha'].lean_invariant = None
        assert not any(replay().values())


def test_report_preserves_false_and_missing(tmp_path):
    file = tmp_path / 'results.csv'
    answers = {(NA,): Answer(), (NB, C): Answer({'ch': 'example'})}
    write_csv(file, answers)
    with file.open() as stream:
        rows = list(csv.DictReader(stream))
    assert rows[0]['a_true'] == '0' and rows[0]['b_true'] == ''
    assert rows[1]['examples_by_assumption'] == '{"ch": "example"}'
    write_csv(file, answers, missing_only=True)
    assert file.read_text().splitlines()[1:] == ['a,0,,,missing,{},{},,']


def test_only_unresolved_exact_questions_are_linked(tmp_path):
    answers = {(A, B): Answer(), (A, NB): Answer(), (B, C): Answer({'ch': 'model'}),
               (NA, C): Answer(), (NB, C): Answer()}
    problems = [SimpleNamespace(id='first', combinations=[(B, A), (B, C)], status='open'),
                SimpleNamespace(id='second', combinations=[(A, B), (NA, C, B)], status='open'),
                SimpleNamespace(id='solved', combinations=[(NB, C)], status='solved-here')]
    link_open_questions(answers, problems)
    assert answers[A, B].status == 'open'
    assert answers[A, B].open_problems == ('first', 'second')
    assert answers[B, C].status == 'conditional witness'
    assert not answers[B, C].open_problems
    assert {q for q, a in answers.items() if a.status == 'missing'} == {(A, NB), (NA, C), (NB, C)}
    file = tmp_path / 'gaps.csv'
    write_csv(file, answers, missing_only=True)
    with file.open() as stream:
        rows = list(csv.DictReader(stream))
    assert len(rows) == 4 and rows[0]['open_problems'] == 'first second'


def test_literature_is_linked_without_counting_it_as_a_proof(tmp_path):
    answers = {(A, NB): Answer(), (A, C): Answer({'ch': 'model'}), (B, C): Answer()}
    link_open_questions(answers, [
        SimpleNamespace(id='paper', combinations=[(NB, A), (A, C), (B, C, A)],
                        status='solved-elsewhere'),
    ])
    assert answers[A, NB].status == 'literature only'
    assert not answers[A, NB].open_problems
    assert not answers[A, C].literature
    assert answers[B, C].status == 'missing'
    file = tmp_path / 'gaps.csv'
    write_csv(file, answers, missing_only=True)
    with file.open() as stream:
        rows = list(csv.DictReader(stream))
    assert [row['literature'] for row in rows] == ['paper', '']


def test_one_sided_result_requires_exact_evidence():
    r = SimpleNamespace(lean='TopologyByExample.BranchVectors.not_cozero',
                        axioms=('martins-axiom-aleph-one',), status='lean')
    space = SimpleNamespace(id='branch-vectors', results={'cozero': r})
    assert list(_extra_facts(space)) == [(r.axioms, ('cozero-complemented', False))]
    r.status = 'draft'
    assert not list(_extra_facts(space))
    r.status = 'lean'
    r.axioms = ()
    with pytest.raises(ValueError, match='signed conclusion'):
        list(_extra_facts(space))


def test_separable_dowker_needs_the_unconditional_solution():
    key = 'TBE-OP-0067'
    proof = SimpleNamespace(side='proved', lean_declaration='TopologyByExample.SeparableDowker.proved')
    entry = SimpleNamespace(lean_name='TopologyByExample.OpenProblems.SetTheoreticFlagship.SeparableDowkerSpaceZfc',
                            awards=[proof])
    assert _separable_dowker({key: entry}) == {
        key: {('normal', True), ('t1', True), ('countably-paracompact', False), ('separable', True)}}
    proof.side = 'consistent'
    assert not _separable_dowker({key: entry})
    proof.side = 'proved'
    proof.lean_declaration = 'DifferentTheorem'
    assert not _separable_dowker({key: entry})
    assert not _separable_dowker({})


def test_productive_quasi_polish_needs_the_unrestricted_product_model():
    key = 'TBE-OP-0006'
    prefix = 'TopologyByExample.OpenProblems.Resolved.TbeOp0006.'
    proof = SimpleNamespace(side='consistent_not', lean_declaration=prefix + 'disproved',
                            forcing_declaration=prefix + 'consistent')
    entry = SimpleNamespace(
        lean_name='TopologyByExample.OpenProblems.SetTheoreticFlagship.MichaelLindelofProductProblem',
        awards=[proof])
    theorem = SimpleNamespace(status='lean', axioms=(),
                              lean='TopologyByExample.QuasiPolishSpace.all_productivelyLindelof_iff_products')
    content = SimpleNamespace(theorems={'quasi-polish-productively-lindelof': theorem})
    variables = {'quasi-polish': 1, 'productively-lindelof': 2}
    exclusions = _quasi_polish_products(content, variables, {key: entry})
    assert exclusions == {key: [-1, 2]}
    q = (('quasi-polish', True), ('productively-lindelof', False))
    answers = {q: Answer()}
    with closing(Theory(variables, [])) as theory:
        _consistency(answers, theory, {}, {}, exclusions)
        assert answers[q].status == 'conditional exclusion'
        assert not list(theory.refutations([q]))
    proof.forcing_declaration = 'AnotherModel'
    assert not _quasi_polish_products(content, variables, {key: entry})
    proof.forcing_declaration = prefix + 'consistent'
    proof.lean_declaration = 'AnotherSolution'
    assert not _quasi_polish_products(content, variables, {key: entry})
    proof.lean_declaration = prefix + 'disproved'
    theorem.status = 'draft'
    assert not _quasi_polish_products(content, variables, {key: entry})


def test_measurable_examples_require_the_verified_declaration():
    key = 'existence-door-not-countable-dimensional'
    theorem = SimpleNamespace(status='lean', axioms=(),
                              lean='TopologyByExample.DoorSpace.exists_not_countableDimensional_iff')
    content = SimpleNamespace(theorems={key: theorem})
    assert _measurable_examples(content)[key] == {('door', True), ('countable-dimensional', False)}
    theorem.status = 'draft'
    assert key not in _measurable_examples(content)
    theorem.status = 'lean'
    theorem.axioms = ('ch',)
    assert key not in _measurable_examples(content)
    theorem.axioms = ()
    theorem.lean = 'DifferentTheorem'
    assert key not in _measurable_examples(content)


def test_measurable_witnesses_preserve_their_own_conjunctions():
    cube = 'existence-cube-above-measurable'
    rigid = 'existence-rigid-above-measurable'
    ultra = 'existence-ultrafilter-above-measurable'
    large = ('below-measurable', False)
    theorems = {
        cube: SimpleNamespace(status='lean', axioms=(), lean='TopologyByExample.BelowMeasurable.exists_cube'),
        rigid: SimpleNamespace(status='lean', axioms=(), lean='TopologyByExample.BelowMeasurable.exists_rigid'),
        ultra: SimpleNamespace(status='lean', axioms=(),
                               lean='TopologyByExample.BelowMeasurable.exists_ultrafilter'),
    }
    content = SimpleNamespace(theorems=theorems)
    assert _measurable_examples(content) == {
        cube: {large, ('compact', True), ('t2', True), ('path-connected', True)},
        rigid: {large, ('rigid', True)},
        ultra: {large, ('door', True), ('t1', True), ('hyperconnected', True),
                ('p-space', True), ('compact-bounded', True)},
    }
    theorems[cube].lean = theorems[rigid].lean
    assert cube not in _measurable_examples(content)
    theorems[rigid].axioms = ('ch',)
    theorems[ultra].status = 'draft'
    assert not _measurable_examples(content)


def test_focused_triples_equal_individual_queries_and_distinguish_pairs(tmp_path):
    from itertools import combinations
    from topology_by_example.triple_coverage import report, signed_triples

    variables = {**VARS, 'd': 4}
    rules = [('no AB', (-1, -2)), ('AC implies D', (-1, -3, 4))]
    profiles = {'ac': {A, C}, 'bc': {B, C}, 'ad': {A, ('d', False)}, 'cd': {C, ('d', False)}}
    focus = ['a', 'c', 'a']
    query = {tuple(zip(group, signs, strict=True)): Answer()
             for group in combinations(variables, 3) if set(group).intersection(focus)
             for signs in product((True, False), repeat=3)}
    pairs = {q: Answer() for q in assignments(variables)}
    with closing(Theory(variables, rules)) as theory:
        _, masks = record(pairs, theory, profiles)
        record(query, theory, profiles)
        expected = {frozenset(q): ans.status for q, ans in query.items()}
        actual = list(signed_triples(theory, masks, pairs, variables, focus))
        assert len(actual) == len(expected) == 32
        assert len({frozenset(q) for q, _, _ in actual}) == len(expected)
        for q, outcome, least in actual:
            category = 'impossible' if 'exclusion' in outcome else outcome.split()[0]
            assert category == expected[frozenset(q)]
            if outcome.startswith('missing'):
                assert least == min((masks[a] & masks[b]).bit_count() for a, b in combinations(q, 2))
        assert any(q == (A, C, ('d', False)) and status == 'triple exclusion'
                   for q, status, _ in actual)
        counts = report(tmp_path, theory, masks, pairs, variables, focus)
        assert counts['witness'] > 0 and counts['pair exclusion'] > 0
        assert counts['triple exclusion'] > 0 and counts['missing pair'] > 0
        with (tmp_path / 'triple-gaps.csv').open() as f:
            assert len(list(csv.DictReader(f))) == counts['missing'] + counts['missing pair']
        assert len(list(signed_triples(theory, masks, pairs, variables, ['a']))) == 24
        with pytest.raises(ValueError):
            list(signed_triples(theory, masks, pairs, variables, ['unknown']))
