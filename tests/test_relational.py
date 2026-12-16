"""Guards, variance and proof paths for compositional topology rules."""
from dataclasses import replace

import pytest

from topology_by_example.relational import FACTS, MAPS, TRANSFERS, Fact, Map, Transfer, compose, implications


def test_dyadic_cube_obstructions_and_fixed_codomain():
    rules = implications()
    assert {r.premises[1][0] for r in rules if r.premises[0] == ('dyadic', True)
            and r.conclusion == ('metrizable', True)} == {
        'countable-tightness', 'scattered', 'completely-normal', 'radial',
    }
    real = next(r for r in rules if r.premises == (('embeddable-in-real-line', True),)
                and r.conclusion == ('metrizable', True))
    assert 'hf.metrizableSpace' in real.transfer.reference
    assert 'real-line' in real.source
    assert all(r.transfer.reference and r.fact.reference and r.edge.reference for r in rules)


def test_closed_copy_uses_both_side_conditions():
    edge = next(e for e in MAPS if e.source == 'stone-cech-naturals')
    closed = [t for t in TRANSFERS if t.kind == 'closed']
    rule, = compose([edge], FACTS, closed)
    assert rule.premises == (('contains-beta-nat', True), ('t2', True))
    assert rule.conclusion == ('sequentially-compact', False)
    assert rule.closed_by_compactness
    assert not list(compose([edge], [f for f in FACTS if f.prop != 'compact'], closed))
    assert not list(compose([edge], [replace(f, space='other') if f.prop == 'compact' else f
                                     for f in FACTS], closed))
    direct, = compose([replace(edge, kind='closed')], FACTS, closed)
    assert direct.premises == edge.premises
    assert not direct.closed_by_compactness


def test_continuous_image_has_empty_branch_and_no_embedding_transfers():
    image = next(e for e in MAPS if e.kind == 'image')
    assert not list(compose([image], FACTS, [t for t in TRANSFERS if t.kind != 'image']))
    rules = list(compose([image], FACTS, TRANSFERS))
    assert {r.conclusion for r in rules} == {
        ('separable', True), ('countable-chain-condition', True), ('lindelof', True),
        ('cardinality-at-most-c', True),
    }
    assert all(r.edge.needs_nonempty and r.transfer.on_empty for r in rules)
    assert not list(compose([image], FACTS, [replace(t, on_empty=False) for t in TRANSFERS]))


def test_custom_transfer_uses_contrapositive_on_proper_endpoint():
    image = Map('image', 'X', 'fixed', (('p', True),), 'image-witness', 'A')
    rule = Transfer('image', 'q', 'r', 'lemma', 'B')
    failure = Fact('fixed', 'r', False, 'failure', 'C')
    proposal, = compose([image], [failure], [rule])
    assert proposal.conclusion == ('q', False)
    assert proposal.imports == ('A', 'B', 'C')
    assert proposal.fact == failure and proposal.transfer == rule
    for bad in [replace(failure, sign=True), replace(failure, prop='q'), replace(failure, space='other')]:
        assert not list(compose([image], [bad], [rule]))
    with pytest.raises(ValueError, match='one variable endpoint'):
        list(compose([replace(image, target='X')], [failure], [rule]))


def test_interval_witnesses_use_opposite_directions_and_distinct_guards():
    rules = [r for r in implications() if 'unit-interval' in r.source]
    small = {r.premises: r for r in rules if r.conclusion == ('cardinality-less-than-c', False)}
    assert len(small) == 2
    arc = small[(('t2', True), ('totally-path-disconnected', False))]
    assert arc.edge.reference.endswith('closedArc') and arc.transfer.kind == 'embedding'
    onto = small[(('functionally-hausdorff', True), ('totally-disconnected', False))]
    assert onto.edge.reference.endswith('ontoInterval') and onto.transfer.kind == 'image'
    assert all(r.edge.reference.endswith('closedArc') for r in rules if r.conclusion == ('anticompact', False))


def test_large_discrete_subspace_retains_closedness_for_lindelof():
    edge = next(e for e in MAPS if e.source == 'large-discrete-subspace')
    outcomes = {r.conclusion for r in compose([edge], FACTS, TRANSFERS)}
    assert outcomes == {('hereditarily-separable', False), ('cardinality-less-than-c', False),
                        ('lindelof', False)}
    ordinary = replace(edge, kind='embedding')
    assert ('lindelof', False) not in {r.conclusion for r in compose([ordinary], FACTS, TRANSFERS)}
