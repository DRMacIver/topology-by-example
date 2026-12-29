---
name: The fan of fences with doubled edge points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Spaces.DoubledFenceEdges.Space
  module: TopologyByExample.Spaces.DoubledFenceEdges
forms:
  subject: the fan of fences with doubled edge points
---
## Definition

In the [fan of fences](../fence-fan/index.md) replace each edge point
$e(A,n)$ by two points $e_0(A,n)$ and $e_1(A,n)$. Keep the apex
$\infty$ and the vertices $v(A,n)$, where $A\subseteq\mathbb R$ and
$n\in\mathbb N$. Let $q$ map the resulting set $X$ onto the original
fan by identifying the two copies of each edge point. The open sets
of $X$ are the inverse images under $q$ of the open sets of the fan.

Thus vertices are isolated, and both copies of an edge point have
the same least open neighbourhood
$$
\{e_0(A,n),e_1(A,n),v(A,n),v(A,n+1)\}.
$$
At $\infty$ take the neighbourhood base consisting of $\infty$
together with all vertices and edge points at heights $n\ge N$,
for $N\in\mathbb N$.

## Description

The original fan [fails limit point compactness](../fence-fan/limit-point-compact.md)
because the edge points at height zero have no accumulation point.
Here each edge point is a limit point of the singleton consisting of
its other copy, and the space is [limit point compact](limit-point-compact.md).

The space is [paracompact](paracompact.md) and
[strongly connected](strongly-connected.md). Its
[σ-locally finite base](sigma-locally-finite-base.md) gives
[first countability](../../theorems/sigma-locally-finite-base-implies-first-countable.md).
The [isolated vertices are dense](dense-isolated-points.md).
Every neighbourhood of the apex contains
[uncountably many isolated vertices](locally-ccc.md), so the space
is [not locally separable](locally-separable.md).
