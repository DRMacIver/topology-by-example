---
name: A Kolmogorov quotient is separable iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: separable
status: lean
lean: TopologyByExample.KolmogorovQuotient.separableSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is separable](../properties/separable.md) if and only if $X$ does.

## Proof

The image under $q$ of a countable dense set in $X$ is countable and dense in $\operatorname{KQ}(X)$. Conversely, the image under a section $s$ of a countable dense set in $\operatorname{KQ}(X)$ meets every nonempty open set of $X$ because open sets are saturated. $\blacksquare$
