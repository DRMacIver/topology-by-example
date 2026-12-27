---
name: Chain of complete bipartite orders
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BipartiteChain.Space
  module: TopologyByExample.Spaces.BipartiteChain
forms:
  subject: the chain of complete bipartite orders
---
## Definition

Take points $b_n$ for $n\in\mathbb N$. For each $n$, put $n+2$ points
$a_{n,0},\ldots,a_{n,n+1}$ below both $b_n$ and $b_{n+1}$.
These are the only strict comparisons. Give this partial order the
[Alexandrov](../../properties/alexandrov.md) topology of upper sets.

## Description

The space is [countable](countable.md),
[path connected](path-connected.md) and [submaximal](submaximal.md).
Each point has a finite least neighbourhood, and these form a
[locally finite base](locally-finite-base.md). Nevertheless the covering
dimension is [infinite](finite-dimensional.md), since the number of
closed points below $b_n$ grows without bound.

Each consecutive pair $b_n,b_{n+1}$ forms a
[pseudocircle](../pseudocircle/index.md) with the two points
$a_{n,0},a_{n,1}$. The resulting loops give a
[nonabelian](abelian-fundamental-group.md) fundamental group
that [is not finitely generated](finitely-generated-fundamental-group.md).
Even the [first integral homology group](results/first-homology.md)
requires infinitely many generators.
