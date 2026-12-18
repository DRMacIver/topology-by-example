---
name: A Kolmogorov quotient is perfectly normal iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: perfectly-normal
status: lean
lean: TopologyByExample.KolmogorovQuotient.perfectlyNormalSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is perfectly normal](../properties/perfectly-normal.md) if and only if $X$ does.

## Proof

Normality transfers between $X$ and $\operatorname{KQ}(X)$, and closed $G_\delta$ sets transfer in both directions via $q^{-1}$ and $s^{-1}$ for a continuous section $s$. $\blacksquare$
