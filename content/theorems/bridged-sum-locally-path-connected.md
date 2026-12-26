---
name: A bridged sum is locally path connected iff both summands are
kind: transfer
operator: bridged-sum
rule: iff-all
property: locally-path-connected
status: lean
lean: TopologyByExample.BridgedSum.locallyPathConnected_iff
---
## Statement

The [bridged sum](../operators/bridged-sum.md) $\operatorname{Br}(X,Y)$ is
[locally path connected](../properties/locally-path-connected.md) if and only if $X$ and $Y$
are both locally path connected.

## Proof

For a quotient map $q\colon Z\to W$, the inverse image of a path
component of an open set $U\subseteq W$ is a union of path components
of $q^{-1}(U)$. Indeed, every path in the latter set projects to a
path in $U$. If $Z$ is locally path connected, these path components are
open. By the quotient topology the path components of $U$ are open too,
so $W$ is locally path connected.

Apply this first to the quotient of the disjoint sum of $X$, $[0,1]$
and $Y$, which is locally path connected when $X$ and $Y$ are. For the
converse, apply it to the retractions onto the nonempty summands. These
are quotient maps because they have continuous sections. An empty
summand is locally path connected. $\blacksquare$
