---
name: A Kolmogorov quotient is locally connected iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: locally-connected
status: lean
lean: TopologyByExample.KolmogorovQuotient.locallyConnectedSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is locally connected](../properties/locally-connected.md) if and only if $X$ does.

## Proof

Open sets and connected open sets correspond under $q$ and $q^{-1}$ because $q$ is an open inducing surjection, so bases of connected open neighbourhoods transfer in both directions. $\blacksquare$
