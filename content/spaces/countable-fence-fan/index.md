---
name: The countable fan of fences
construction: base
lean:
  type: TopologyByExample.Spaces.CountableFenceFan.X
  module: TopologyByExample.Spaces.CountableFenceFan
forms:
  subject: the countable fan of fences
---
## Definition

In the [fan of fences](../fence-fan/index.md), retain the apex and the arms
labelled by the singletons $\{m\}\subseteq\mathbb R$ for $m\in\mathbb N$.
Give the resulting set the subspace topology.

On arm $m$ write $v(m,n)$ and $e(m,n)$ for the vertex and edge at height
$n\in\mathbb N$. The vertices are isolated. The least open neighbourhood
of $e(m,n)$ consists of that edge and the two vertices $v(m,n)$ and
$v(m,n+1)$. The apex has a neighbourhood base consisting of the sets
$T_N$ formed by the apex and all points of height at least $N$.

## Description

The fan is [countable](countable.md), hence Lindelöf, and
[hereditarily paracompact](hereditarily-paracompact.md).
It [fails strong paracompactness](strongly-paracompact.md).
The obstruction comes from intersections along each arm, which propagate
finite coverage from a neighbourhood of the apex down to height zero.
