---
name: A Kolmogorov quotient is ultraconnected iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: ultraconnected
status: lean
lean: TopologyByExample.KolmogorovQuotient.ultraconnectedSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is ultraconnected](../properties/ultraconnected.md) if and only if $X$ does.

## Proof

Because $q$ is a closed surjection whose closed sets are saturated, $q(\overline{\{x\}}) = \overline{\{q(x)\}}$, so the closures of two points meet in $X$ if and only if the closures of their classes meet in $\operatorname{KQ}(X)$. $\blacksquare$
