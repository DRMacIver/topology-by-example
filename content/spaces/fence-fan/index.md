---
name: The fan of fences
construction: base
lean:
  type: TopologyByExample.Spaces.FenceFan.Space
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
forms:
  subject: the fan of fences
---
## Definition

The points are a single apex together with, for every subset $A \subseteq \mathbb{R}$ and every $n \in \mathbb{N}$, a *vertex* $v(A,n)$ and an *edge point* $e(A,n)$. The set of points with a given $A$ is the *arm* indexed by $A$: a sequence of vertices with an edge point between consecutive ones.

The points $v(A,n)$ and $e(A,n)$ have *height* $n$. Write $S(A,n) = \{e(A,n), v(A,n), v(A,n+1)\}$, and let $T_N$ consist of the apex and all points of height at least $N$.

A set $U$ is open if it satisfies two conditions. First, whenever $e(A,n) \in U$, both vertices $v(A,n)$ and $v(A,n+1)$ lie in $U$. Second, if the apex lies in $U$, then $T_N \subseteq U$ for some $N$. These conditions are preserved by finite intersections (take the larger $N$) and arbitrary unions, so they define a topology. The sets $\{v(A,n)\}$, $S(A,n)$ and $T_N$ are open.

## Description

The vertices are isolated points, every neighbourhood of an edge point contains both of its endpoints, and a neighbourhood of the apex contains a uniform tail of every arm. Every continuous real function is constant, so the space is [strongly connected](strongly-connected.md) and hence [pseudocompact](pseudocompact.md), and it is [hereditarily paracompact](hereditarily-paracompact.md) with a [σ-locally finite base](sigma-locally-finite-base.md). It is nevertheless [not countably compact](countably-compact.md), [not Lindelöf](lindelof.md) and [not weakly locally compact](weakly-locally-compact.md): the edge points of a fixed height form an uncountable closed set with no accumulation point.
