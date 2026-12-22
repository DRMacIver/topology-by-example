---
name: A compactness criterion for pseudonormal spaces under local countability
kind: implication
hypotheses: [pseudonormal, locally-relatively-compact, pseudocompact, metacompact, locally-countable]
conclusion: compact
status: lean
lean: TopologyByExample.QuotientPseudoNormal.compact_local
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[pseudocompact](../properties/pseudocompact.md) and
[metacompact](../properties/metacompact.md).
If $X$ is [locally countable](../properties/locally-countable.md),
then $X$ is [compact](../properties/compact.md).

## Proof

Every point has a countable neighbourhood, and that neighbourhood
contains every point topologically indistinguishable from it. Thus
each fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is countable.
The [criterion for countable fibres](pseudonormal-countable-fibres-compact.md)
now gives compactness. $\blacksquare$
