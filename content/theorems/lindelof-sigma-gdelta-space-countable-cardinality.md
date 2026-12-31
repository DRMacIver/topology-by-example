---
name: '$G_\delta$ Lindelöf Σ-spaces with countably many homeomorphisms have size at most the continuum'
kind: implication
hypotheses: [gdelta-space, countable-homeomorphism-group, lindelof-sigma]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.LindelofSigma.gdelta_countable
---
## Statement

Every [$G_\delta$](../properties/gdelta-space.md)
[Lindelöf Σ-space](../properties/lindelof-sigma.md) with
[countably many homeomorphisms](../properties/countable-homeomorphism-group.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

There are [at most continuum many fibres](kolmogorov-lindelof-sigma-gdelta-space-cardinality.md)
of the Kolmogorov quotient map.
Every permutation within a fibre preserves all open sets.

Fixing a point in a fibre and swapping it with each point of that
fibre in turn gives an injection of the fibre into the homeomorphism
group. Hence every fibre is countable.

Apply the [countable fibre bound](kolmogorov-countable-fibres-cardinality.md).
$\blacksquare$
