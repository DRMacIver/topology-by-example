---
name: A σ-connectedness criterion for pseudonormal spaces under local countability
kind: implication
hypotheses: [pseudonormal, locally-relatively-compact, connected, locally-connected, locally-countable]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.QuotientPseudoNormal.sigma_local
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[connected](../properties/connected.md) and
[locally connected](../properties/locally-connected.md).
If $X$ is [locally countable](../properties/locally-countable.md),
then $X$ is [σ-connected](../properties/sigma-connected.md).

## Proof

Every point has a countable neighbourhood, and that neighbourhood
contains every point topologically indistinguishable from it. Thus
each fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is countable.
The [criterion for countable fibres](pseudonormal-countable-fibres-sigma-connected.md)
now gives σ-connectedness. $\blacksquare$
