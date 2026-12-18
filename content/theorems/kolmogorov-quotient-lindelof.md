---
name: A Kolmogorov quotient is Lindelöf iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: lindelof
status: lean
lean: TopologyByExample.KolmogorovQuotient.lindelofSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is Lindelöf](../properties/lindelof.md) if and only if $X$ does.

## Proof

Open covers of $X$ and of $\operatorname{KQ}(X)$ correspond bijectively via $q$ and $q^{-1}$ because open sets are saturated, preserving countable subcovers. $\blacksquare$
