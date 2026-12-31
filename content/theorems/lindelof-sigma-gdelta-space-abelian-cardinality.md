---
name: '$G_\delta$ Lindelöf Σ-spaces with an abelian homeomorphism group have size at most the continuum'
kind: implication
hypotheses: [gdelta-space, abelian-homeomorphism-group, lindelof-sigma]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.LindelofSigma.gdelta_abelian
---
## Statement

Every [$G_\delta$](../properties/gdelta-space.md)
[Lindelöf Σ-space](../properties/lindelof-sigma.md) with
[an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

There are [at most continuum many fibres](kolmogorov-lindelof-sigma-gdelta-space-cardinality.md)
of the Kolmogorov quotient map.
Every permutation within a fibre preserves all open sets.

If a fibre contained three points, two transpositions supported on
the three points would be noncommuting homeomorphisms. Hence every
fibre has at most two points.

Apply the [countable fibre bound](kolmogorov-countable-fibres-cardinality.md).
$\blacksquare$
