---
name: Finite-height prefix space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FinitePrefixBounds.Space
  module: TopologyByExample.Spaces.FinitePrefixBounds
forms:
  subject: the finite-height prefix space
---
## Definition

Write $A=\omega_1^{\mathbb N}$ for the sequences of
[countable ordinals](../omega-one/index.md), with coordinates numbered
from zero. Take the disjoint union of $A$ and $A\times\mathbb N$.
Call points of $A$ *branches*. Isolate each point $(b,m)$ of the
second summand and call $m$ its height.

At a branch $x$ take the following neighbourhoods $B(x,n)$, one for
each $n\in\mathbb N$. Include every branch agreeing with $x$ in the
first $n$ coordinates, and every $(b,m)$ satisfying
$$
m\ge n,\qquad x_i\le b_i\quad(i<n),\qquad b_i\le x_{i+1}\quad(i+1<n).
$$
These sets decrease with $n$. They are open since $B(y,n)=B(x,n)$
for every branch $y$ in $B(x,n)$.

## Description

The finite heights give a [development](developable.md) and a
[σ-locally countable base](sigma-locally-countable-base.md). The
space is [$T_1$](t1.md) but [not Hausdorff](t2.md).

As in the [bounded prefix space](../bounded-prefixes/index.md),
many neighbourhoods can pass through the same isolated point.
Here the [obstruction](results/finite-covers.md) rules out both
a [σ-point-finite base](sigma-point-finite-base.md) and a
[σ-locally finite $k$-network](sigma-locally-finite-k-network.md).
