---
name: A σ-connectedness criterion for pseudonormal spaces with a countable dispersion set
kind: implication
hypotheses: [pseudonormal, locally-relatively-compact, connected, locally-connected, has-countable-dispersion-set]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.QuotientPseudoNormal.sigma_dispersion
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[connected](../properties/connected.md) and
[locally connected](../properties/locally-connected.md).
If $X$ has [a countable dispersion set](../properties/has-countable-dispersion-set.md),
then $X$ is [σ-connected](../properties/sigma-connected.md).

## Proof

Each fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) has at most one point outside
the dispersion set, since two distinct indistinguishable points would
form a connected pair there. Hence every fibre is countable.
The [criterion for countable fibres](pseudonormal-countable-fibres-sigma-connected.md)
now gives σ-connectedness. $\blacksquare$
