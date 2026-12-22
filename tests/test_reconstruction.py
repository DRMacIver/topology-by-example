from pathlib import Path

import pytest

from topology_by_example.content import load_content
from topology_by_example.reconstruction import (
    Rule, canonical_rules, propagate, reconstruct, targets,
)


@pytest.fixture
def toy():
    return load_content(Path(__file__).parent / "fixtures/content")


def test_signed_replay_with_contradiction_and_negative_conclusion(toy):
    a, b, c = ('alpha', True), ('beta', True), ('gamma', False)
    edge = Rule('other', (b,), c, 'other h0', ('Toy.Other',))
    forward = reconstruct(toy, [a], [c], extra=[edge])
    assert 'Toy.Other' in forward.modules
    assert [lit for lit, _ in forward.steps] == [b, c]
    reverse = reconstruct(toy, [('gamma', True)], [('alpha', False)], extra=[edge])
    assert [lit for lit, _ in reverse.steps] == [('beta', False), ('alpha', False)]
    with pytest.raises(ValueError, match='No reconstruction'):
        reconstruct(toy, [b], [a])
    with pytest.raises(ValueError, match='Contradiction'):
        propagate([edge], [b, ('gamma', True)])


def test_guarded_and_unverified_rules_are_not_unconditional(toy):
    rule, = canonical_rules(toy)
    t = toy.theorems[rule.source]
    for attr, value in [('axioms', ('ch',)), ('conditions', ((None, 'nonempty'),)), ('status', 'proved')]:
        saved = getattr(t, attr)
        setattr(t, attr, value)
        assert not list(canonical_rules(toy))
        setattr(t, attr, saved)


def test_row_recognition_keeps_ambient_and_rejects_unknown_tail(toy):
    items = [{'lean_name': 'RowMUA1', 'id': 'q', 'locator': ''}]
    body = 'def RowMUA1 : Prop := ∃ (X : Type) (_ : TopologicalSpace X), ToyAlpha X ∧ ¬(ToyBeta X)'
    rows, _, _ = targets(toy, items, body)
    assert rows == {'q': [('alpha', True), ('beta', False)]}
    assert targets(toy, items, body + ' ∧ Hidden X')[2] == ['q']


def test_ranked_triple_recognition_preserves_all_signs(toy):
    items = [{'lean_name': 'FrontierMined.RankedTriple009', 'id': 'q', 'locator': ''}]
    body = """def RankedTriple009 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(ToyAlpha X) ∧
    ToyBeta X ∧
    ToyGamma X"""
    assert targets(toy, items, body) == (
        {'q': [('alpha', False), ('beta', True), ('gamma', True)]}, {}, [])
    assert targets(toy, items, body + ' ∧ Hidden X')[2] == ['q']


def test_partial_profile_tracks_which_inputs_were_used(toy):
    trace = reconstruct(toy, [('gamma', False), ('alpha', True)], [('beta', True)])
    assert trace.inputs == (('alpha', True),)


@pytest.mark.parametrize('sign', [False, True])
def test_failed_literal_proof_uses_only_the_conflict_core(toy, sign):
    from topology_by_example.reconstruction import failed_literal

    toy.theorems.clear()
    a, b, c = ('alpha', sign), ('beta', True), ('gamma', True)
    left = Rule('left', (a,), b, 'Toy.left h0', ('Toy.Left',))
    right = Rule('right', (a,), ('beta', False), 'Toy.right h0', ('Toy.Right',))
    goal = ('alpha', not sign)
    assert goal not in propagate([left, right], [c])
    assert failed_literal(toy, [c], goal, [left]) is None
    learned = failed_literal(toy, [c], goal, [left, right])
    assert learned.conclusion == goal and learned.premises == ()
    assert {'Toy.Left', 'Toy.Right'} <= set(learned.imports)
    assert set(learned.source.split(' / ')) == {'left', 'right'}


def test_consequences_trace_the_same_carrier(toy):
    from topology_by_example import consequences

    a, b = ('alpha', True), ('beta', True)
    rows = {'A': [a], 'B': [b]}
    report = dict(excluded=[], matches={'B': ['A']}, obligations=[])
    plans, unsupported = consequences.plan(toy, rows, {'B': {b}}, {'A': {a}}, report, [], limit=1)
    assert not any(unsupported.values())
    plan, = plans
    assert (plan['source'], plan['goal']) == ('A', 'B')
    assert plan['dependencies'] == ('alpha-implies-beta',)
