"""Candidate rules on distinct carriers for research searches."""
from __future__ import annotations

from dataclasses import replace
from pathlib import Path

from .content import Property
from .content_lean import _lit
from .problem_dictionary import OP
from .reconstruction import Rule


def expressions(content):
    for operator, carrier, properties in (
        ('cp', OP + 'CpSpace X', ('lindelof', 'hereditarily-lindelof', 'second-countable',
                                   'separable', 'normal', 't2', 'metrizable', 'countable-tightness',
                                   'frechet-urysohn', 'metacompact', 'perfectly-normal')),
        ('square', 'X × X', ('lindelof', 'compact', 'normal', 't1', 't2', 'completely-normal',
                             'countably-paracompact', 'pseudocompact')),
    ):
        for p in properties:
            yield f'@{operator}/{p}', _lit(content, p, True, carrier)
    yield '@square/dowker', OP + 'IsDowkerSpace (X × X)'
    yield '@subspaces/lindelof', '∀ S : Set X, LindelofSpace S'
    yield '@dense/metric', '∃ S : Set X, Dense S ∧ MetrizableSpace S'
    yield '@dense/tight', '∃ S : Set X, Dense S ∧ TopologyByExample.CountablyTightSpace S'
    for name, guard in [('onto', ''), ('open-onto', 'IsOpenMap f ∧ ')]:
        yield '@map/' + name, ('∀ x y : X, ∃ f : X → X, Continuous f ∧ ' + guard +
                               'Function.Surjective f ∧ f x = y')
    for invariant in ('topCellularity', 'topWeight', 'topDensity', 'topPseudocharacter'):
        for bound, cardinal in (('omega', 'ℵ₀'), ('continuum', 'Cardinal.continuum')):
            yield f'@{invariant}/{bound}', f'{OP}{invariant} X ≤ {cardinal}'


def with_constructions(content):
    properties = dict(content.properties)
    for k, expr in expressions(content):
        properties[k] = Property(k, k[1:], (), {}, expr, '', Path(__file__), role='secondary')
    return replace(content, properties=properties)


def rules():
    def implication(source, target, *others):
        def lit(p):
            return p.removeprefix('~'), not p.startswith('~')
        premises = (source, *others) if source else ()
        name = 'construction/' + ','.join(premises) + '→' + target
        return Rule(name, tuple(map(lit, premises)), lit(target), '',
                    (), 'construction', True)

    for p in ('t1', 't2', 'compact'):
        yield implication(p, '@square/' + p)
    yield implication('@square/compact', 'compact')
    yield implication('@square/lindelof', 'lindelof')
    yield implication('@square/completely-normal', '@square/normal')
    yield implication('@square/dowker', '@square/normal')
    yield implication('@square/dowker', '@square/t1')
    yield implication('@square/dowker', '~@square/countably-paracompact')
    yield implication('@square/normal', '@square/dowker', '@square/t1', '~@square/countably-paracompact')

    yield implication('', '@cp/t2')
    yield implication('countable', '@cp/second-countable')
    for a, b in [('second-countable', 'hereditarily-lindelof'), ('second-countable', 'separable'),
                 ('hereditarily-lindelof', 'lindelof'), ('perfectly-normal', 'normal')]:
        yield implication('@cp/' + a, '@cp/' + b)

    yield implication('hereditarily-lindelof', '@subspaces/lindelof')
    yield implication('@subspaces/lindelof', 'hereditarily-lindelof')
    yield implication('metrizable', '@dense/metric')
    yield implication('homogeneous', '@map/open-onto')
    yield implication('@map/open-onto', '@map/onto')
    for inv in ('topCellularity', 'topWeight', 'topDensity', 'topPseudocharacter'):
        yield implication(f'@{inv}/omega', f'@{inv}/continuum')
    yield implication('countable-chain-condition', '@topCellularity/omega')
    yield implication('@topCellularity/omega', 'countable-chain-condition')
