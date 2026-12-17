---
name: A Kolmogorov quotient is countably compact iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: countably-compact
status: lean
lean: TopologyByExample.KolmogorovQuotient.countablyCompactSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is countably compact](../properties/countably-compact.md) if and only if $X$ does.

## Proof

Countable open covers of $X$ and of $\operatorname{KQ}(X)$ correspond bijectively via $q$ and $q^{-1}$ because open sets are saturated, preserving finite subcovers. $\blacksquare$
