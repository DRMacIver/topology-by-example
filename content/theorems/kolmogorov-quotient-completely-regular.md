---
name: A Kolmogorov quotient is completely regular iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: completely-regular
status: lean
lean: TopologyByExample.KolmogorovQuotient.completelyRegularSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is completely regular](../properties/completely-regular.md) if and only if $X$ does.

## Proof

Complete regularity passes back along inducing maps. Both $q : X \to \operatorname{KQ}(X)$ and any section $s : \operatorname{KQ}(X) \to X$ are continuous inducing maps. $\blacksquare$
