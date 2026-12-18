---
name: A Kolmogorov quotient is locally relatively compact iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: locally-relatively-compact
status: lean
lean: TopologyByExample.KolmogorovQuotient.locallyRelativelyCompactSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is locally relatively compact](../properties/locally-relatively-compact.md) if and only if $X$ does.

## Proof

Because $q$ is an open inducing surjection, $q$ and $q^{-1}$ preserve openness, closures, and compactness, so open neighbourhoods with compact closure transfer in both directions. $\blacksquare$
