---
name: Two-chain Scott space with shrinking circles
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ScottCircles.Point
  module: TopologyByExample.Spaces.DomainTheory.Bundle05
forms:
  subject: the two-chain Scott space with shrinking circles
---
## Definition

Take two disjoint increasing chains $(x_n)_{n\in\mathbb N}$ and
$(y_n)_{n\in\mathbb N}$. Add a point $p$ above both chains, and
for each $n$ add a point $b_n$ above precisely the initial segments
$x_0,\ldots,x_n$ and $y_0,\ldots,y_n$. The points $p$ and $b_n$
are all maximal and pairwise incomparable.

Declare an upper set open if, whenever it contains $p$, it meets
both chains. This condition is preserved by arbitrary unions and
finite intersections, since an upper set meeting a chain contains a
tail of that chain. Both the empty set and the whole space are open.

## Description

This [countable](countable.md), [compact](compact.md) and
[path connected](path-connected.md) space is a [$d$-space](d-space.md)
with the [Scott topology](scott.md). Every neighbourhood of $p$
contains all sufficiently late [four-point circles](results/retracts.md),
each a retract. Their essential loops make the space
[fail semilocal simple connectivity](semilocally-simply-connected.md).
