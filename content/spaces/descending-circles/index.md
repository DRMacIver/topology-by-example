---
name: Descending circles
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DescendingCircles.Point
  module: TopologyByExample.Spaces.DescendingCircles
forms:
  subject: the space of descending circles
---
## Definition

Take two disjoint increasing chains $(r_n)$ and $(c_n)$, indexed
by $\mathbb N$, and a point $p$ below every $c_n$ and incomparable
with every $r_n$. Put $r_i<c_j$ exactly when $i<j$, with no $c_j$
below any $r_i$. For each $n$ add two maximal points $u_n,v_n$,
each above $p$ and precisely the points $r_i,c_i$ for $i\le n$.
There are no further strict comparisons.

Declare an upper set open if it meets the $r$-chain whenever it
contains $p$. This holds for the empty set and the whole space.
It is preserved by unions and finite intersections, since meeting
the chain forces an upper set to contain a tail.

The sets
$$
N_n=X\setminus\{r_i:i<n\}
$$
form a neighbourhood base at $p$. Every other point has its
principal upper set as a smallest open neighbourhood.

## Description

The space is [countable](countable.md), [compact](compact.md) and
[$T_0$](t0.md). Each $N_{n+1}$ [contracts inside $N_n$](lc.md).
Yet every neighbourhood of $p$ has a
[four-point circle as a retract](results/retracts.md), so
[none is simply connected](weakly-locally-simply-connected.md).
