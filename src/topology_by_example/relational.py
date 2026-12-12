"""Compile map witnesses, transfer lemmas and facts about named spaces to Lean proposals.

An embedding transports a hereditary property from target to source. A continuous
surjection transports a preserved property from source to target. Either direction
can be used contrapositively. The fixed endpoint supplies a fact, and the other
endpoint is X. These are proposals only: the caller must check each proof in Lean.
"""
from dataclasses import dataclass
from typing import Literal

Sign = tuple[str, bool]
Kind = Literal['embedding', 'closed', 'image']


@dataclass(frozen=True)
class Map:
    """A map involving X. 'intro' binds f, hf and, for images, hsurj.

    A map available only under ¬P can turn a contradiction into a proof
    of P by specifying 'unless'. Variables for premises are h0, h1, ...
    """
    kind: Kind
    source: str
    target: str
    premises: tuple[Sign, ...]
    intro: str
    module: str
    unless: str | None = None


@dataclass(frozen=True)
class Fact:
    space: str
    prop: str
    sign: bool
    proof: str
    module: str


@dataclass(frozen=True)
class Transfer:
    """Lean term using hf (and hsurj for an image) and evidence hp."""
    kind: Kind
    premise: str
    conclusion: str
    proof: str
    module: str
    on_empty: str | None = None


@dataclass(frozen=True)
class Proposal:
    premises: tuple[Sign, ...]
    conclusion: Sign
    proof: str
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
            setup = ''
            justification = ''
            modules = (edge.module, rule.module)
            if edge.kind == 'closed' and rule.kind == 'embedding':
                setup = '  have hf := hf.isEmbedding\n'
            elif edge.kind == 'embedding' and rule.kind == 'closed':
                fixed = edge.target if edge.source == 'X' else edge.source
                required = 't2' if edge.source == 'X' else 'compact'
                evidence = index.get((fixed, required, True))
                if not evidence:
                    continue
                proof = evidence[0]
                guards = (('compact' if edge.source == 'X' else 't2', True),)
                setup = (f'  have hfixed := {proof.proof}\n'
                         '  have hf := hf.continuous.isClosedEmbedding hf.injective\n')
                modules += (proof.module,)
                justification = f' via {proof.proof}, Continuous.isClosedEmbedding'
            elif edge.kind != rule.kind:
                continue
            start, end = ((edge.source, edge.target) if rule.kind == 'image'
                          else (edge.target, edge.source))
            forward = end == 'X'
            key = ((start, rule.premise, True) if forward else (end, rule.conclusion, False))
            if edge.unless and forward:
                # Under ¬P a forward transport produces Q, not a contradiction.
                continue
            if '{empty}' in edge.intro and not rule.on_empty:
                continue
            intro = edge.intro.replace('{empty}', rule.on_empty or '')
            for fact in index.get(key, ()):
                premises = tuple(dict.fromkeys(edge.premises + guards))
                proof = 'by\n'
                if forward:
                    result = (rule.conclusion, True)
                    term = rule.proof.replace('{hp}', 'hp')
                    finish = f'  have hp := {fact.proof}\n  exact {term}'
                else:
                    if edge.unless:
                        result = (edge.unless, True)
                        premises += ((rule.premise, True),)
                        proof += '  by_contra hneg\n'
                        hp = f'h{len(premises) - 1}'
                    else:
                        result = (rule.premise, False)
                        proof += '  intro hp\n'
                        hp = 'hp'
                    term = rule.proof.replace('{hp}', hp)
                    finish = f'  exact {fact.proof} ({term})'
                if any(p == result[0] for p, _ in premises) or len(dict(premises)) != len(premises):
                    continue
                path = (f'{edge.source} -{edge.kind}-> {edge.target}{justification}: '
                        f'{intro.strip()} | {fact.proof} | {rule.proof}')
                yield Proposal(premises, result, proof + intro + setup + finish,
                               tuple(sorted(set((*modules, fact.module)))), path)


_DYADIC = 'TopologyByExample.Theorems.CompactHausdorffDyadicTheorems'
_POLISH = 'TopologyByExample.Theorems.PolishSpacesProperties'
_CANTOR = 'TopologyByExample.Spaces.CantorSet'
_CCC = 'TopologyByExample.Theorems.CountableChainCondition'
_STONE = 'TopologyByExample.Spaces.StoneCechNaturals'
_CH = 'TopologyByExample.CompactHausdorff.'
_BETA = 'TopologyByExample.StoneCechNaturals.'

_MAP = 'TopologyByExample.Theorems.MapConsequences'
_M = 'TopologyByExample.MapConsequences.'

MAPS = (
    Map('embedding', 'cantor-cube-omega-one', 'X', (('dyadic', True),),
        f'  obtain ⟨f, hf⟩ := {_CH}dyadic_not_metrizable_contains_cantorCube_omegaOne (X := X) hneg\n',
        _DYADIC, unless='metrizable'),
    Map('embedding', 'stone-cech-naturals', 'X', (('contains-beta-nat', True),),
        '  obtain ⟨f, hf⟩ := h0.out\n', 'TopologyByExample.Theorems.CompactHausdorffProperties'),
    Map('embedding', 'X', 'real-line', (('embeddable-in-real-line', True),),
        '  obtain ⟨f, hf⟩ := h0.out\n', _POLISH),
    Map('image', 'cantor-set', 'X', (('compact', True), ('metrizable', True)),
        '  by_cases hempty : IsEmpty X\n'
        '  · exact {empty}\n'
        '  have : Nonempty X := not_isEmpty_iff.mp hempty\n'
        '  obtain ⟨f, hf, hsurj⟩ := TopologyByExample.CantorSet.exists_continuous_surjective_of_compactSpace X\n',
        _CANTOR),
    Map('closed', 'large-discrete-subspace', 'X', (('closed-discrete-continuum', True),),
        '  obtain ⟨s, hc, hd, hsize⟩ := h0\n'
        '  have : DiscreteTopology s := isDiscrete_iff_discreteTopology.mp hd\n'
        '  have hf := hc.isClosedEmbedding_subtypeVal\n', _MAP),
    Map('closed', 'unit-interval', 'X', (('t2', True), ('totally-path-disconnected', False)),
        f'  obtain ⟨f, hf⟩ := {_M}closedArc h1\n', _MAP),
    Map('image', 'X', 'unit-interval', (('functionally-hausdorff', True), ('totally-disconnected', False)),
        f'  obtain ⟨f, hf, hsurj⟩ := {_M}ontoInterval h1\n', _MAP),
)

_HEREDITARY = (('countable-tightness', 'countablyTight'), ('completely-normal', 'completelyNormal'),
               ('radial', 'radial'), ('scattered', 'scattered'))

FACTS = (
    Fact('large-discrete-subspace', 'cardinality-less-than-c', False, '(not_lt.mpr hsize)', _MAP),
    Fact('large-discrete-subspace', 'lindelof', False, _M + 'largeDiscreteNotLindelof hsize', _MAP),
    Fact('large-discrete-subspace', 'hereditarily-separable', False,
         _M + 'largeDiscreteNotHereditarySeparable hsize', _MAP),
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
             _M + 'hereditarySeparable hf {hp}', _MAP),
    Transfer('embedding', 'anticompact', 'anticompact',
             _M + 'anticompactOfInjection hf.continuous hf.injective {hp}', _MAP),
    Transfer('embedding', 'cardinality-less-than-c', 'cardinality-less-than-c',
             _M + 'smallOfInjective hf.injective {hp}', _MAP),
    Transfer('image', 'cardinality-less-than-c', 'cardinality-less-than-c',
             _M + 'smallOfSurjective hsurj {hp}', _MAP),
    Transfer('image', 'cardinality-at-most-c', 'cardinality-at-most-c',
             _M + 'boundedOfSurjective hsurj {hp}', _MAP,
             on_empty='by simp [Cardinal.mk_eq_zero]'),
    Transfer('image', 'lindelof', 'lindelof', 'LindelofSpace.of_continuous_surjective hf hsurj',
             'Mathlib.Topology.Compactness.Lindelof', on_empty='inferInstance'),
    Transfer('image', 'strongly-connected', 'strongly-connected',
             'TopologyByExample.stronglyConnectedSpace_of_surjective hsurj hf',
             'TopologyByExample.Theorems.ConnectednessExtremes'),
    *(Transfer('embedding', prop, prop, f'{_CH}{name}_of_isEmbedding hf', _DYADIC)
      for prop, name in _HEREDITARY),
    Transfer('embedding', 'metrizable', 'metrizable', 'hf.metrizableSpace', 'Mathlib.Topology.Metrizable.Basic'),
    Transfer('embedding', 'second-countable', 'second-countable', 'hf.secondCountableTopology',
             'Mathlib.Topology.Bases'),
    Transfer('closed', 'sequentially-compact', 'sequentially-compact', 'hf.seqCompactSpace',
             'TopologyByExample.Theorems.Compactness'),
    Transfer('image', 'separable', 'separable', 'hsurj.denseRange.separableSpace hf',
             'Mathlib.Topology.Bases', on_empty='inferInstance'),
    Transfer('image', 'countable-chain-condition', 'countable-chain-condition',
             'TopologyByExample.ccc_of_continuous_surjective hf hsurj {hp}', _CCC,
             on_empty='TopologyByExample.countableChainCondition_of_separableSpace'),
)


def implications() -> list[Proposal]:
    return list(compose(MAPS, FACTS, TRANSFERS))
