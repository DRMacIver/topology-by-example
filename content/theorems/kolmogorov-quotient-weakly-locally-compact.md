---
name: A Kolmogorov quotient is weakly locally compact iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: weakly-locally-compact
status: lean
lean: TopologyByExample.KolmogorovQuotient.weaklyLocallyCompactSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is weakly locally compact](../properties/weakly-locally-compact.md) if and only if $X$ does.

## Proof

Compact neighbourhoods correspond in both directions under $q$ and $q^{-1}$, because $q$ is an open inducing surjection preserving and reflecting compactness. $\blacksquare$
