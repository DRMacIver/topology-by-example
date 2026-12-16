---
name: Symmetrizable fan with multiple limits
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SymmetricFan.Point
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle11
forms:
  subject: the symmetrizable fan with multiple limits
---
## Definition

The points are an apex $p$, intermediate points $b_{i,j}$ and row points
$a_{i,k}$, where $i,j,k\in\mathbb N$. For $n\in\mathbb N$ form an undirected
graph on these points with the following edges.

* Join $p$ to $b_{i,j}$ whenever $n\le j$.
* Join $b_{i,j}$ to $a_{i,k}$ whenever $n\le k$.

Let $B_n(x)$ consist of $x$ and its neighbours at level $n$. A set $U$ is
open if for every $x\in U$ some $B_n(x)$ lies in $U$. These balls decrease
with $n$, so taking the larger of two levels verifies closure under finite
intersections. Unions preserve the condition as well.

## Description

The fan is [countable](countable.md) and [symmetrizable](symmetrizable.md).
Each row converges to every intermediate point with the same first index
and also to the apex. Yet [no convergent set at the apex can meet infinitely
many rows](alpha-4.md).
