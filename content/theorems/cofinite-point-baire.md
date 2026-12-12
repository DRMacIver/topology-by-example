---
name: A cofinite-point extension is Baire iff the space is
kind: transfer
operator: cofinite-point
rule: iff-all
property: baire
status: lean
lean: TopologyByExample.CofinitePoint.baireSpace_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is
[Baire](../properties/baire.md) if and only if $X$ is Baire.

## Proof

The Baire property passes to the open subspace $X$. Conversely, suppose
$X$ is Baire and let $G_n$ be dense open subsets of $E(X)$. Their traces
on $X$ are dense open in $X$, since $X$ is open. Thus their intersection
meets every open set that meets $X$. The only other possible nonempty
open set is the singleton consisting of the extra point. If it is open,
each $G_n$ contains that point. $\blacksquare$
