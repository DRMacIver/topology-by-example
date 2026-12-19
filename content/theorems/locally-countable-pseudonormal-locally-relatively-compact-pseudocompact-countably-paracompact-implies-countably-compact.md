---
name: A countable compactness criterion for pseudonormal spaces under local countability
kind: implication
hypotheses: [pseudonormal, locally-relatively-compact, pseudocompact, countably-paracompact, locally-countable]
conclusion: countably-compact
status: lean
lean: TopologyByExample.QuotientPseudoNormal.countablyCompact_local
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[pseudocompact](../properties/pseudocompact.md) and
[countably paracompact](../properties/countably-paracompact.md).
If $X$ is [locally countable](../properties/locally-countable.md),
then $X$ is [countably compact](../properties/countably-compact.md).

## Proof

Every point has a countable neighbourhood, and that neighbourhood
contains every point topologically indistinguishable from it. Thus
each fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is countable.
The [criterion for countable fibres](pseudonormal-countable-fibres-countably-compact.md)
now gives countable compactness. $\blacksquare$
