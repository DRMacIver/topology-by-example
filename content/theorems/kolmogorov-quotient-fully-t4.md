---
name: A Kolmogorov quotient is fully T₄ iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: fully-t4
status: lean
lean: TopologyByExample.KolmogorovQuotient.fullyT4Space_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is fully T₄](../properties/fully-t4.md) if and only if $X$ does.

## Proof

Open covers and open point-star refinements correspond bijectively via $q$ and $q^{-1}$ because every open set of $X$ is saturated under indistinguishability. $\blacksquare$
