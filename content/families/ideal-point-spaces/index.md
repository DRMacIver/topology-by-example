---
name: Spaces with a point adjoined by an ideal
aliases: [Ideal spaces, One-point ideal extensions]
parameters: 'an infinite set $D$ and an ideal $\mathcal I$ of countable subsets containing the finite sets'
conditions:
  - id: proper
    statement: '$D\notin\mathcal I$'
    lean: '¬ I.Small Set.univ'
  - id: countable
    statement: '$D$ is countable'
    lean: 'Countable D'
  - id: uncountable
    statement: '$D$ is uncountable'
    lean: 'Uncountable D'
    implies: [proper]
    implies_proof: 'I.no_small_univ'
  - id: continuum
    statement: '$|D|=\mathfrak c$'
    lean: '#D = 𝔠'
    implies: [uncountable]
    implies_proof: 'TopologyByExample.IdealPoint.System.uncountable_of_continuum h_continuum'
  - id: tall
    statement: 'every infinite subset of $D$ contains an infinite member of $\mathcal I$'
    lean: 'I.Tall'
  - id: harmonic
    statement: '$\mathcal I$ is the summable ideal up to relabelling'
    lean: '(I.Relabel TopologyByExample.IdealPoint.harmonic)'
    implies: [countable, proper, tall]
    implies_proof: 'by first | exact h_harmonic.countable | exact h_harmonic.proper TopologyByExample.IdealPoint.harmonic_proper | exact h_harmonic.tall TopologyByExample.IdealPoint.harmonic_tall'
  - id: rational
    statement: '$\mathcal I$ is the nowhere dense ideal of the rational line up to relabelling'
    lean: '(I.Relabel TopologyByExample.IdealPoint.rational)'
    implies: [countable, proper, tall]
    implies_proof: 'by first | exact h_rational.countable | exact h_rational.proper TopologyByExample.IdealPoint.nowhere_proper | exact h_rational.tall TopologyByExample.IdealPoint.rational_tall'
  - id: ranked
    statement: '$\mathcal I$ is the ranked support ideal up to relabelling'
    lean: '(I.Relabel TopologyByExample.IdealPoint.Ranked.family)'
    implies: [continuum]
    implies_proof: 'h_ranked.card.trans TopologyByExample.IdealPoint.Ranked.index_card'
lean:
  binders: '(D : Type) [Infinite D] (I : TopologyByExample.IdealPoint.System D)'
  space: 'I.Domain'
  module: TopologyByExample.Spaces.IdealPointStudy
forms:
  subject: 'a space with a point adjoined by an ideal'
references:
  - source: uzcategui-aylwin-2019-ideals
    locator: 'Sections 2–3, pp. 2–4, and Section 9, pp. 17–18'
    note: 'For the space associated to an ideal on a countable set, the two countable examples and the orthogonality test. Here the underlying set may also be uncountable.'
---
## Definition

Let $D$ be infinite. An *ideal* $\mathcal I$ on $D$ contains the
finite subsets of $D$ and is closed under subsets and finite unions.
Here every member of $\mathcal I$ must be countable. Call the members
*small* and the other subsets of $D$ *positive*.

In $Z(\mathcal I)=D\cup\{p\}$ each point of $D$ is isolated. The
neighbourhoods of the extra point $p$ are the sets
$$
\{p\}\cup(D\setminus A),\qquad A\in\mathcal I.
$$
They are open. The ideal laws give closure under finite intersections
and enlargement. If $D$ itself is small, the space is discrete.
Otherwise $p$ is the unique nonisolated point.

Write $\mathcal I^\perp$ for the family of sets meeting each small
set in finitely many points. An ideal is *tall* if every infinite set
contains an infinite small subset. Relabelling means applying a
bijection of the underlying sets which carries one ideal onto the
other. It [preserves the topology](results/trace.md).

## Description

The small sets determine [closure at $p$](results/closure.md).
Their orthogonal family determines the [compact sets](results/compact.md)
and decides [whether sequences detect closure](results/frechet.md).

Two tall ideals illustrate distinct selection properties. The
[summable ideal](../../spaces/harmonic-ideal-point/index.md) gives
countable fan tightness without the Pytkeev property. The
[nowhere dense ideal on the rationals](../../spaces/rational-ideal-point/index.md)
gives the Pytkeev property without countable fan tightness.
For the [ranked support ideal](../../spaces/ranked-ideal-point/index.md)
there are both a sequence converging to $p$ and a countable set
accumulating at $p$ from which no such sequence can be chosen.
