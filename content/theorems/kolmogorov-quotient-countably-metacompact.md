---
name: A Kolmogorov quotient is countably metacompact iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: countably-metacompact
status: lean
lean: TopologyByExample.KolmogorovQuotient.countablyMetacompactSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is countably metacompact](../properties/countably-metacompact.md) if and only if $X$ does.

## Proof

Countable open covers and point-finite open refinements transfer in both directions via $q$ and $q^{-1}$, because every open set of $X$ is saturated. $\blacksquare$
