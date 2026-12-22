---
name: A Kolmogorov quotient is locally path connected iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: locally-path-connected
status: lean
lean: TopologyByExample.KolmogorovQuotient.locallyPathConnectedSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is locally path connected](../properties/locally-path-connected.md) if and only if $X$ does.

## Proof

A path in $X$ projects to a path in $\operatorname{KQ}(X)$, and any path in $\operatorname{KQ}(X)$ lifts continuously to $X$ with prescribed endpoints via a continuous section $s$, modifying only the two endpoints within their indistinguishability classes. Hence path-connected neighbourhood bases transfer in both directions. $\blacksquare$
