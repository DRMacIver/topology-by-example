---
name: A Kolmogorov quotient is regular iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: regular
status: lean
lean: TopologyByExample.KolmogorovQuotient.regularSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is regular](../properties/regular.md) if and only if $X$ does.

## Proof

Regularity passes back along inducing maps. Both $q : X \to \operatorname{KQ}(X)$ and any section $s : \operatorname{KQ}(X) \to X$ are continuous inducing maps. $\blacksquare$
