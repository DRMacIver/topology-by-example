---
name: A Kolmogorov quotient is hyperconnected iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: hyperconnected
status: lean
lean: TopologyByExample.KolmogorovQuotient.preirreducibleSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is hyperconnected](../properties/hyperconnected.md) if and only if $X$ does.

## Proof

Because open sets of $X$ are saturated, two nonempty open sets in $X$ meet if and only if their images under the open surjection $q$ meet in $\operatorname{KQ}(X)$. $\blacksquare$
