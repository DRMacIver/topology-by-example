"""Ground a finite set of typed construction and relation expressions at X.

The probes are elaborated with the catalogue. The carrier expression, its
topology and the quantifiers over subsets or maps are part of the match.
In particular Cp(X), X, and X × X have disjoint property coordinates.
"""
from __future__ import annotations

from dataclasses import replace
from pathlib import Path

from .content import Property
from .content_lean import _lit
from .harvesting import CATALOGUE_IMPORTS, certificate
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
    def implication(source, target, proof, *others):
        def lit(p):
            return p.removeprefix('~'), not p.startswith('~')
        premises = (source, *others) if source else ()
        name = 'construction/' + ','.join(premises) + '→' + target
        return Rule(name, tuple(map(lit, premises)), lit(target), proof,
                    CATALOGUE_IMPORTS, 'construction', True)

    for p in ('t1', 't2', 'compact'):
        yield implication(p, '@square/' + p, 'by have := h0; infer_instance')
    yield implication('@square/compact', 'compact',
                      'by\n  have := h0\n  exact Function.Surjective.compactSpace '
                      'continuous_fst (fun x => ⟨(x, x), rfl⟩)')
    yield implication('@square/lindelof', 'lindelof',
                      'by\n  have := h0\n  exact LindelofSpace.of_continuous_surjective '
                      'continuous_fst (fun x => ⟨(x, x), rfl⟩)')
    yield implication('@square/completely-normal', '@square/normal', 'by have := h0; infer_instance')
    yield implication('@square/dowker', '@square/normal', 'h0.1')
    yield implication('@square/dowker', '@square/t1', 'h0.2.1')
    yield implication('@square/dowker', '~@square/countably-paracompact', 'h0.2.2')
    yield implication('@square/normal', '@square/dowker', '⟨h0, h1, h2⟩',
                      '@square/t1', '~@square/countably-paracompact')

    yield implication('', '@cp/t2', 'by unfold ' + OP + 'CpSpace; infer_instance')
    yield implication('countable', '@cp/second-countable',
                      'secondCountableTopology_induced _ (X → ℝ) '
                      '(fun g : TopologyByExample.OpenProblems.CpSpace X => g.val)')
    for a, b in [('second-countable', 'hereditarily-lindelof'), ('second-countable', 'separable'),
                 ('hereditarily-lindelof', 'lindelof'), ('perfectly-normal', 'normal')]:
        yield implication('@cp/' + a, '@cp/' + b, 'by have := h0; infer_instance')

    yield implication('hereditarily-lindelof', '@subspaces/lindelof',
                      'by\n  have := h0\n  intro S\n  infer_instance')
    yield implication('@subspaces/lindelof', 'hereditarily-lindelof',
                      'HereditarilyLindelofSpace.of_forall_isOpen fun s _ => '
                      'isLindelof_iff_lindelofSpace.mpr (h0 s)')
    yield implication('metrizable', '@dense/metric',
                      'by\n  have := h0\n  exact ⟨Set.univ, dense_univ, inferInstance⟩')
    yield implication('homogeneous', '@map/open-onto', """by
  intro x y
  obtain ⟨e, he⟩ := h0.out x y
  exact ⟨e, e.continuous, e.isOpenMap, e.surjective, he⟩""")
    yield implication('@map/open-onto', '@map/onto', """by
  intro x y
  obtain ⟨f, hc, _, hs, hf⟩ := h0 x y
  exact ⟨f, hc, hs, hf⟩""")
    for inv in ('topCellularity', 'topWeight', 'topDensity', 'topPseudocharacter'):
        yield implication(f'@{inv}/omega', f'@{inv}/continuum', 'h0.trans Cardinal.aleph0_le_continuum')
    yield implication('countable-chain-condition', '@topCellularity/omega', """by
  refine csSup_le' ?_
  rintro κ ⟨U, ho, hd, rfl⟩
  exact Cardinal.mk_le_aleph0_iff.mpr (h0 U ho hd).to_subtype""")
    yield implication('@topCellularity/omega', 'countable-chain-condition', """by
  intro U ho hd
  apply Set.countable_coe_iff.mp
  apply Cardinal.mk_le_aleph0_iff.mp
  refine le_trans ?_ h0
  unfold TopologyByExample.OpenProblems.topCellularity
  refine le_csSup ?_ ⟨U, ho, hd, rfl⟩
  refine ⟨#(Set X), ?_⟩
  rintro κ ⟨V, _, _, rfl⟩
  exact Cardinal.mk_set_le V""")


def check_constructions(content, checker):
    view = with_constructions(content)
    proposals = [(r, certificate(view, r)) for r in rules()]
    checker.check([c for _, c in proposals], 'Constructions')
    accepted = [r for r, c in proposals if c.label in checker.files]
    proofs = {r.source: checker.files[c.label] for r, c in proposals if c.label in checker.files}
    return view, accepted, proofs
