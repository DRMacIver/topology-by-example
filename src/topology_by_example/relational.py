"""Search for implications using map witnesses, transfer lemmas and fixed spaces.

An embedding transports a hereditary property from target to source. A continuous
surjection transports a preserved property from source to target. Either direction
can be used contrapositively. The fixed endpoint supplies a fact, and the other
endpoint is X. These proposals carry their source references for review.
"""
from dataclasses import dataclass
from typing import Literal

Sign = tuple[str, bool]
Kind = Literal['embedding', 'closed', 'image']


@dataclass(frozen=True)
class Map:
    """A map involving X, possibly requiring a guard or a nonempty domain."""
    kind: Kind
    source: str
    target: str
    premises: tuple[Sign, ...]
    reference: str
    module: str
    unless: str | None = None
    needs_nonempty: bool = False


@dataclass(frozen=True)
class Fact:
    space: str
    prop: str
    sign: bool
    reference: str
    module: str


@dataclass(frozen=True)
class Transfer:
    kind: Kind
    premise: str
    conclusion: str
    reference: str
    module: str
    on_empty: bool = False


@dataclass(frozen=True)
class Proposal:
    premises: tuple[Sign, ...]
    conclusion: Sign
    edge: Map
    fact: Fact
    transfer: Transfer
    closed_by_compactness: bool
    imports: tuple[str, ...]
    source: str


def compose(maps, facts, transfers):
    """Join on both endpoints and property IDs, retaining each distinct proof path."""
    index = {}
    for fact in facts:
        index.setdefault((fact.space, fact.prop, fact.sign), []).append(fact)
    for edge in maps:
        if (edge.source == 'X') == (edge.target == 'X'):
            raise ValueError('Expected exactly one variable endpoint')
        for rule in transfers:
            # Closed embeddings forget to embeddings. The converse requires a
            # compact domain and a Hausdorff target, proved on these endpoints.
            guards = ()
            justification = ''
            modules = (edge.module, rule.module)
            upgrade = edge.kind == 'embedding' and rule.kind == 'closed'
            if upgrade:
                fixed = edge.target if edge.source == 'X' else edge.source
                required = 't2' if edge.source == 'X' else 'compact'
                evidence = index.get((fixed, required, True))
                if not evidence:
                    continue
                proof = evidence[0]
                guards = (('compact' if edge.source == 'X' else 't2', True),)
                modules += (proof.module,)
                justification = f' via {proof.reference}, Continuous.isClosedEmbedding'
            elif edge.kind != rule.kind and (edge.kind, rule.kind) != ('closed', 'embedding'):
                continue
            start, end = ((edge.source, edge.target) if rule.kind == 'image'
                          else (edge.target, edge.source))
            forward = end == 'X'
            key = ((start, rule.premise, True) if forward else (end, rule.conclusion, False))
            if edge.unless and forward:
                # Under ¬P a forward transport produces Q, not a contradiction.
                continue
            if edge.needs_nonempty and not rule.on_empty:
                continue
            for fact in index.get(key, ()):
                premises = tuple(dict.fromkeys(edge.premises + guards))
                if forward:
                    result = (rule.conclusion, True)
                elif edge.unless:
                    result = (edge.unless, True)
                    premises += ((rule.premise, True),)
                else:
                    result = (rule.premise, False)
                if any(p == result[0] for p, _ in premises) or len(dict(premises)) != len(premises):
                    continue
                path = (f'{edge.source} -{edge.kind}-> {edge.target}{justification}: '
                        f'{edge.reference} | {fact.reference} | {rule.reference}')
                yield Proposal(premises, result, edge, fact, rule, upgrade,
                               tuple(sorted(set((*modules, fact.module)))), path)


_DYADIC = 'TopologyByExample.Theorems.CompactHausdorffDyadicTheorems'
_POLISH = 'TopologyByExample.Theorems.PolishSpacesProperties'
_CANTOR = 'TopologyByExample.Spaces.CantorSet'
_CCC = 'TopologyByExample.Theorems.CountableChainCondition'
_STONE = 'TopologyByExample.Spaces.StoneCechNaturals'
_CH = 'TopologyByExample.CompactHausdorff.'
_BETA = 'TopologyByExample.StoneCechNaturals.'

_MAP = 'TopologyByExample.Theorems.General.Bundle19'
_M = 'TopologyByExample.MapConsequences.'

MAPS = (
    Map('embedding', 'cantor-cube-omega-one', 'X', (('dyadic', True),),
        _CH + 'dyadic_not_metrizable_contains_cantorCube_omegaOne', _DYADIC, unless='metrizable'),
    Map('embedding', 'stone-cech-naturals', 'X', (('contains-beta-nat', True),),
        'contains-beta-nat', 'TopologyByExample.Theorems.CompactHausdorffProperties'),
    Map('embedding', 'X', 'real-line', (('embeddable-in-real-line', True),),
        'embeddable-in-real-line', _POLISH),
    Map('image', 'cantor-set', 'X', (('compact', True), ('metrizable', True)),
        'TopologyByExample.CantorSet.exists_continuous_surjective_of_compactSpace',
        _CANTOR, needs_nonempty=True),
    Map('closed', 'large-discrete-subspace', 'X', (('closed-discrete-continuum', True),),
        'closed-discrete-continuum', _MAP),
    Map('closed', 'unit-interval', 'X', (('t2', True), ('totally-path-disconnected', False)),
        _M + 'closedArc', _MAP),
    Map('image', 'X', 'unit-interval', (('functionally-hausdorff', True), ('totally-disconnected', False)),
        _M + 'ontoInterval', _MAP),
)

_HEREDITARY = (('countable-tightness', 'countablyTight'), ('completely-normal', 'completelyNormal'),
               ('radial', 'radial'), ('scattered', 'scattered'))

FACTS = (
    Fact('large-discrete-subspace', 'cardinality-less-than-c', False, '(not_lt.mpr hsize)', _MAP),
    Fact('large-discrete-subspace', 'lindelof', False, _M + 'largeDiscreteNotLindelof', _MAP),
    Fact('large-discrete-subspace', 'hereditarily-separable', False,
         _M + 'largeDiscreteNotHereditarySeparable', _MAP),
    Fact('unit-interval', 'cardinality-less-than-c', False, _M + 'intervalNotSmall', _MAP),
    Fact('unit-interval', 'anticompact', False, _M + 'intervalNotAnticompact', _MAP),
    Fact('unit-interval', 'strongly-connected', False, _M + 'intervalNotStronglyConnected', _MAP),
    Fact('stone-cech-naturals', 'hereditarily-separable', False, _M + 'betaNotHereditarySeparable', _MAP),
    Fact('stone-cech-naturals', 'anticompact', False, _M + 'betaNotAnticompact', _MAP),
    Fact('cantor-set', 'lindelof', True, '(inferInstance : LindelofSpace (ℕ → Bool))', _CANTOR),
    Fact('cantor-set', 'cardinality-at-most-c', True,
         '(show #(ℕ → Bool) ≤ 𝔠 by simp)', _CANTOR),
    *(Fact('cantor-cube-omega-one', prop, False, f'{_CH}not_{name}_cantorCube_omegaOne', _DYADIC)
      for prop, name in _HEREDITARY),
    Fact('stone-cech-naturals', 'compact', True, '(inferInstance : CompactSpace (Ultrafilter ℕ))', _STONE),
    Fact('stone-cech-naturals', 'sequentially-compact', False, _BETA + 'not_seqCompactSpace', _STONE),
    Fact('stone-cech-naturals', 'completely-normal', False, _BETA + 'not_completelyNormalSpace', _STONE),
    Fact('stone-cech-naturals', 'scattered', False, _BETA + 'not_scatteredSpace', _STONE),
    Fact('stone-cech-naturals', 'countable-tightness', False, _CH + 'not_countablyTight_ultrafilter_nat',
         _DYADIC),
    Fact('real-line', 'second-countable', True, '(inferInstance : SecondCountableTopology ℝ)', _POLISH),
    Fact('real-line', 'metrizable', True, '(inferInstance : TopologicalSpace.MetrizableSpace ℝ)', _POLISH),
    Fact('cantor-set', 'separable', True, '(inferInstance : TopologicalSpace.SeparableSpace (ℕ → Bool))',
         _CANTOR),
    Fact('cantor-set', 'countable-chain-condition', True,
         '(TopologyByExample.countableChainCondition_of_separableSpace (X := ℕ → Bool))', _CCC),
)

TRANSFERS = (
    Transfer('closed', 'lindelof', 'lindelof', 'hf.LindelofSpace',
             'Mathlib.Topology.Compactness.Lindelof'),
    Transfer('embedding', 'hereditarily-separable', 'hereditarily-separable',
             _M + 'hereditarySeparable', _MAP),
    Transfer('embedding', 'anticompact', 'anticompact',
             _M + 'anticompactOfInjection', _MAP),
    Transfer('embedding', 'cardinality-less-than-c', 'cardinality-less-than-c',
             _M + 'smallOfInjective', _MAP),
    Transfer('image', 'cardinality-less-than-c', 'cardinality-less-than-c',
             _M + 'smallOfSurjective', _MAP),
    Transfer('image', 'cardinality-at-most-c', 'cardinality-at-most-c',
             _M + 'boundedOfSurjective', _MAP,
             on_empty=True),
    Transfer('image', 'lindelof', 'lindelof', 'LindelofSpace.of_continuous_surjective hf',
             'Mathlib.Topology.Compactness.Lindelof', on_empty=True),
    Transfer('image', 'strongly-connected', 'strongly-connected',
             'TopologyByExample.stronglyConnectedSpace_of_surjective',
             'TopologyByExample.Theorems.ConnectednessExtremes'),
    *(Transfer('embedding', prop, prop, f'{_CH}{name}_of_isEmbedding', _DYADIC)
      for prop, name in _HEREDITARY),
    Transfer('embedding', 'metrizable', 'metrizable', 'hf.metrizableSpace', 'Mathlib.Topology.Metrizable.Basic'),
    Transfer('embedding', 'second-countable', 'second-countable', 'hf.secondCountableTopology',
             'Mathlib.Topology.Bases'),
    Transfer('closed', 'sequentially-compact', 'sequentially-compact', 'hf.seqCompactSpace',
             'TopologyByExample.Theorems.Compactness'),
    Transfer('image', 'separable', 'separable', 'hsurj.denseRange.separableSpace',
             'Mathlib.Topology.Bases', on_empty=True),
    Transfer('image', 'countable-chain-condition', 'countable-chain-condition',
             'TopologyByExample.ccc_of_continuous_surjective hf', _CCC,
             on_empty=True),
)


def implications() -> list[Proposal]:
    return list(compose(MAPS, FACTS, TRANSFERS))
