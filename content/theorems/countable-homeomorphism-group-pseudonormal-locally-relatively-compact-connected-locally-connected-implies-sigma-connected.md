---
name: A σ-connectedness criterion for pseudonormal spaces with a countable homeomorphism group
kind: implication
hypotheses: [pseudonormal, locally-relatively-compact, connected, locally-connected, countable-homeomorphism-group]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.QuotientPseudoNormal.sigma_countable
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[connected](../properties/connected.md) and
[locally connected](../properties/locally-connected.md).
If $X$ has [a countable homeomorphism group](../properties/countable-homeomorphism-group.md),
then $X$ is [σ-connected](../properties/sigma-connected.md).

## Proof

Every permutation within one fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) fixes
all open sets. Each fibre is therefore contained in an orbit of the
countable homeomorphism group, so it is countable.
The [criterion for countable fibres](pseudonormal-countable-fibres-sigma-connected.md)
now gives σ-connectedness. $\blacksquare$
