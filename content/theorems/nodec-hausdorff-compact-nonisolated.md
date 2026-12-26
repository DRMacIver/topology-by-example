---
name: 'Compact sets in Hausdorff nodec spaces'
kind: general
concerns:
  properties: [nodec, t2]
status: lean
lean: TopologyByExample.NodecSpace.finite_nonisolated
---
## Statement

In a [Hausdorff](../properties/t2.md) [nodec](../properties/nodec.md) space
$X$, each compact set contains only finitely many nonisolated points of $X$.

## Proof

Suppose the set $A$ of nonisolated points of $X$ in some compact set
were infinite. Any infinite Hausdorff space
contains an infinite discrete subset. Indeed, if it has only finitely many
isolated points, remove them. The remaining open subspace has no isolated
points, so one can recursively split a nonempty open set into two disjoint
nonempty open subsets, retaining one and continuing inside the other.
Choosing a point in each retained set gives a discrete set.

Apply this to $A$. The resulting infinite discrete set is
[closed in $X$](nodec-td-discrete-closed.md), since Hausdorff spaces
satisfy $T_D$. As a closed subset of a compact set it is compact, but
an infinite discrete space cannot be compact. $\blacksquare$
