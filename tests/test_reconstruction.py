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
    imports, proof, deps = reconstruct(toy, [a], [c], extra=[edge])
    assert 'Toy.Other' in imports
    assert 'deriveProfileRule' in proof and len(deps) == 2
    _, reverse, _ = reconstruct(toy, [('gamma', True)], [('alpha', False)], extra=[edge])
    assert 'fun hx' in reverse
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


def test_partial_profile_retains_unused_inputs_in_catalogue_order(toy):
    _, proof, _ = reconstruct(toy, [('gamma', False), ('alpha', True)], [('beta', True)])
    assert '(_h0 :' in proof and '(h1 :' in proof and ' X t h1)' in proof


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
    assert ('Classical.byContradiction' in learned.proof) == (not sign)
    assert 'have deny' in learned.proof
    assert 'private theorem denyRule' in learned.preamble
    assert 'have denyRule' not in learned.proof
    rendered = learned.render(toy, 'r0')
    assert 'private theorem r0DenyRule' in rendered
    assert 'denyRule' not in rendered


def test_consequences_import_catalogue_modules_not_namespaces(toy, monkeypatch):
    from topology_by_example import consequences

    problems = {
        key: {'lean_name': f'Example.Questions.{key}', 'lean_module': f'Example.Group{key}'}
        for key in ('A', 'B')
    }
    seed = [('alpha', True), ('beta', True)]
    rows = {'A': seed, 'B': seed[::-1]}
    cert, _ = consequences.reduction(toy, seed, rows, ('A', 'B'), problems, [], 'reduction')
    assert {'Example.GroupA', 'Example.GroupB'} <= set(cert.imports)
    assert 'Example.Questions' not in cert.imports

    monkeypatch.setattr(consequences, 'existence_proof', lambda *a, **kw: ([], '', 'proof'))
    cert = consequences.witness(toy, 'A', seed, [], 'witness', problems['B'])
    assert cert.imports == ('Example.GroupB',)
    assert 'theorem result : Example.Questions.B' in cert.body
