---
name: A Kolmogorov quotient is compact iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: compact
status: lean
lean: TopologyByExample.KolmogorovQuotient.compactSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is compact](../properties/compact.md) if and only if $X$ does.

## Proof

Because every open set of $X$ is saturated under indistinguishability, open covers of $X$ correspond bijectively via $q$ and $q^{-1}$ to open covers of $\operatorname{KQ}(X)$, preserving finite subcovers. $\blacksquare$
