---
name: Shrinking bouquet of four-point circles
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FiniteCircleEarring.Space
  module: TopologyByExample.Theorems.AlgebraicTopology.Bundle04
forms:
  subject: the shrinking bouquet of four-point circles
---
## Definition

Take a point $o$ and, for each $n\in\mathbb N$, points $p_n,a_n,b_n$.
A set $U$ is open if it satisfies both of the following conditions.

* If $o\in U$ or $p_n\in U$, then $a_n,b_n\in U$.
* If $o\in U$, then $U$ has finite complement.

Both conditions hold for the empty set and the whole space. They
are preserved by arbitrary unions and finite intersections.
Each subspace $\{o,p_n,a_n,b_n\}$ is a
[four-point circle](../pseudocircle/index.md) with two closed points
$o,p_n$ below two open points $a_n,b_n$. Every neighbourhood of $o$
contains all but finitely many of these circles.

## Description

This [countably infinite](countably-infinite.md) space is
[compact](compact.md) and has
[finite Cantor–Bendixson rank](finite-cantor-bendixson-rank.md).
It is [path connected](path-connected.md) but
[fails to be semilocally simply connected](semilocally-simply-connected.md).
