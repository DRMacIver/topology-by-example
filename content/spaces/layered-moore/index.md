---
name: A layered Moore space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LayeredMoore.Space
  module: TopologyByExample.Spaces.RealAndMetric.Bundle09
forms:
  subject: the layered Moore space
---
## Definition

Write $C=\{0,1\}^{\mathbb N}$. At each level $n\in\mathbb Z$ take
vertices $v(n,x)$ for $x\in C$ and isolated edge points $d(n,x,y)$
for $x,y\in C$. Add two ends $+\infty$ and $-\infty$.
For $x\ne y$ the point $d(n,x,y)$ is incident with $v(n,x)$ and
$v(n+1,y)$. The points $d(n,x,x)$ have no incident vertices.

Use the following basic neighbourhoods $U_k(z)$, for $k\in\mathbb N$.

* At a vertex take the vertex itself and all incident edge points
  whose two labels agree in their first $k$ bits.
* At an edge point take its singleton.
* At $+\infty$ take that end, all vertices at levels $n\ge k+1$ and
  all edge points at levels $n\ge k$. At $-\infty$ take that end, all
  vertices at levels $n\le -k-1$ and all edge points at levels $n\le -k$.

These neighbourhoods decrease with $k$. Each tail contains all the
edge points incident with any of its vertices, so the neighbourhoods
form a base.

## Description

This [Moore space](moore-space.md) is
[not locally metrizable](locally-metrizable.md). Every continuous
real function [agrees at the two ends](results/equal-ends.md), so
the space is [not functionally Hausdorff](functionally-hausdorff.md).
