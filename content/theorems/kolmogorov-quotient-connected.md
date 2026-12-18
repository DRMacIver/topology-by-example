---
name: A Kolmogorov quotient is connected iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: connected
status: lean
lean: TopologyByExample.KolmogorovQuotient.preconnectedSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is connected](../properties/connected.md) if and only if $X$ does.

## Proof

The continuous surjection $q$ carries connectedness from $X$ to $\operatorname{KQ}(X)$. Conversely, any separation of $X$ into two disjoint nonempty open sets pushes forward under the open map $q$ to a separation of $\operatorname{KQ}(X)$, because open sets are saturated. $\blacksquare$
