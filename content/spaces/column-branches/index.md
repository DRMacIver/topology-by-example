---
name: A branching fence over the column modification
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ColumnBranches.Space
  module: TopologyByExample.Spaces.BranchingLuzinFences
forms:
  subject: the branching fence over the column modification
---
## Definition

Take the [column modification of a Luzin Ψ-space](../luzin-columns/index.md)
as $X$, and let $V$ be the [branching fence](../luzin-branches/index.md)
with edges $e_n$, vertices $v_{n,w}$ and endpoint $t$.
Adjoin a point $a$ to $X\times V$. A set is open if its trace on the
product is open and it contains $a$ whenever it meets
$X\times\{e_0\}$. These conditions are preserved by arbitrary unions
and finite intersections.

## Description

The freedom to choose a separate height in each column of $X$
makes its compact subsets [finite](../luzin-columns/anticompact.md).
This gives the space with the fences a
[σ-locally finite $k$-network](sigma-locally-finite-k-network.md).
It is [σ-discrete](sigma-discrete.md) and
[pseudonormal](pseudonormal.md), but
[fails collectionwise Hausdorffness](collectionwise-hausdorff.md).
The [isolated points are dense](dense-isolated-points.md) and
[every continuous real function is constant](strongly-connected.md).
