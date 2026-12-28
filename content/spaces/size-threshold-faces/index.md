---
name: Finite faces with size thresholds
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LargeFaces.Space true
  module: TopologyByExample.Spaces.LargeFaces
forms:
  subject: the space of finite faces with size thresholds
---
## Definition

Let $A=\mathcal P(\mathbb R)$. The points are the nonempty finite subsets
of $A$, called faces. Give $F$ the basic neighbourhoods
$$
B_n(F)=\{F\}\cup\{G:F\subseteq G,\ |G|\ge n\},
\qquad n\in\mathbb N.
$$
They decrease with $n$ and are open, since $G\in B_n(F)$ implies
$B_n(G)\subseteq B_n(F)$. At $n=0$ these sets are the cones of
the [upper topology](../large-upper-faces/index.md). Put
$S_a=B_0(\{a\})$ for $a\in A$.

## Description

The space is [$T_1$](t1.md) and [hyperconnected](hyperconnected.md).
Grouping neighbourhoods by threshold gives a
[σ-point-finite base](sigma-point-finite-base.md), while grouping
faces by size shows that the space is [σ-closed-discrete](sigma-closed-discrete.md).
Its [density exceeds the continuum](density-at-most-c.md).
