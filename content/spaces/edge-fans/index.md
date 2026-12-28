---
name: Two sequences on each edge
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.EdgeFans.Space
  module: TopologyByExample.Spaces.EdgeFans
forms:
  subject: the space of two sequences on each edge
---
## Definition

Take a vertex for each subset of $\mathbb N$. For each ordered pair
$(x,y)$ of vertices, allowing $x=y$, and each height $m\in\mathbb N$,
take an edge $e=(m,x,y)$. Give $e$ a centre $p_e$ and two sequences
of isolated points $u_{e,k}$ and $v_{e,k}$, $k\in\mathbb N$. All these
points are distinct from one another and from the vertices.

A basic neighbourhood of $p_e$ consists of the centre and the terms of
both sequences from some index $n$ onwards. A basic neighbourhood
$B(x,n)$ of the vertex $x$ consists of $x$ and the following points
on edges of height at least $n$.

* Include every $u_{e,k}$ if $x$ is the first endpoint of $e$.
* Include every $v_{e,k}$ if $x$ is the second endpoint of $e$.

## Description

The vertex neighbourhoods $B(x,0)$ are pairwise disjoint. Their
closures, however, meet at the centres of the edges joining the
vertices. This [Hausdorff space](t2.md) has a
[σ-locally finite base](sigma-locally-finite-base.md) but
[no σ-discrete base](sigma-discrete-base.md).
