---
name: A Kolmogorov quotient is coherent iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: coherent
status: lean
lean: TopologyByExample.KolmogorovQuotient.coherentSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is coherent](../properties/coherent.md) if and only if $X$ does.

## Proof

Open sets and saturated sets correspond bijectively under $q^{-1}$ and $q$, and a set in $\operatorname{KQ}(X)$ is compact if and only if its preimage in $X$ is compact. Hence binary intersections of compact saturated sets are compact in $\operatorname{KQ}(X)$ if and only if they are in $X$. $\blacksquare$
