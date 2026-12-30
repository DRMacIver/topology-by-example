---
name: 'The compact-open spaces of maps to $\mathbb R$ and to itself have tightness $\mathfrak c$'
status: lean
lean: TopologyByExample.BranchHedgehog.self_and_real
---
## Statement

Let $X$ be the [hedgehog with branch-dependent neighbourhoods](../index.md).
Both $C(X,\mathbb R)$ and $C(X,X)$, with the compact-open topology, have
[tightness](../../../theorems/compact-open-tightness-characterization.md) $\mathfrak c$.

## Proof

In fact let $Y$ be any Hausdorff space of cardinality at most
$\mathfrak c$ containing a path with distinct endpoints. The
[compact-open tightness bound](../../../theorems/compact-open-tightness-lower.md)
applied to our [large $k$-cover](large-k-cover.md) gives
$t(C(X,Y))\geq\mathfrak c$. Here $X$ is completely regular
by [cosmicity](../cosmic.md), and an open set separating
the endpoints exists by the Hausdorff assumption.

The [countable network](../cosmic.md) gives a countable dense
subset of $X$. Each continuous map into $Y$ is determined by
its values on this subset. Thus there are at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ such maps, giving the
upper bound.

The real line qualifies, and so does $X$ since it is a
countable union of arms, each a copy of $[0,1]$.
$\blacksquare$
