---
name: "Pseudocircle"
aliases: []
cross_ids:
  pi-base: S000213
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Pseudocircle"
  module: TopologyByExample.Spaces.General.Bundle17
forms:
  subject: the pseudocircle
---
## Definition

The **pseudocircle** is the four-point set $X = \{a_0, a_1, b_0, b_1\}$ whose open sets are
$$\emptyset,\ \{b_0\},\ \{b_1\},\ \{b_0, b_1\},\ \{a_0, b_0, b_1\},\ \{a_1, b_0, b_1\},\ X.$$
This family is closed under unions and intersections, so it is a topology. The points $b_0$ and
$b_1$ are open, and the points $a_0$ and $a_1$ are closed.

Equivalently, order $X$ by $a_i < b_j$ for all $i, j$, with no other relations; the open sets are
then exactly the upper sets, the sets containing everything above each of their elements.

## Description

The space is a finite model of the circle:
[it is the quotient of the circle](results/quotient-of-circle.md) in which the open upper half
circle and the open lower half circle are each collapsed to a point, the two remaining points
becoming $a_0$ and $a_1$.

It is [finite](finite.md) and [T₀](t0.md), and so
[scattered](../../theorems/finite-t0-implies-scattered.md). It is [connected](connected.md), and
being [Alexandrov](alexandrov.md) it is path connected, since
[connected locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md).
But it is [not hyperconnected](hyperconnected.md), since $\{b_0\}$ and $\{b_1\}$ are disjoint open
sets, and [not normal](normal.md), since the closed points $a_0$ and $a_1$ have no disjoint
neighbourhoods. It is [not semiregular](semiregular.md): every neighbourhood of $a_0$ is dense.
