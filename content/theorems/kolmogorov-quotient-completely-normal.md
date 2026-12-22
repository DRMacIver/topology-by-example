---
name: A Kolmogorov quotient is completely normal iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: completely-normal
status: lean
lean: TopologyByExample.KolmogorovQuotient.completelyNormalSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is completely normal](../properties/completely-normal.md) if and only if $X$ does.

## Proof

Complete normality passes back along inducing maps. Both $q : X \to \operatorname{KQ}(X)$ and any section $s : \operatorname{KQ}(X) \to X$ are continuous inducing maps. $\blacksquare$
