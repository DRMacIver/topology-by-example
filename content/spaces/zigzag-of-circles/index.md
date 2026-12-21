---
name: Two-sided zigzag of circles
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.Zigzag.circle_nonempty}
lean:
  type: TopologyByExample.Zigzag.CircleChain
  module: TopologyByExample.Spaces.Zigzag.CircleChain
forms:
  subject: the two-sided zigzag of circles
---
## Definition

For each $i\in\mathbb Z$ take a vertex circle $V_i$ and an edge
circle $E_i$, with points denoted by $v_i(z)$ and $e_i(z)$ for
$z\in\mathbb S^1$. Declare a set $U$ open if its trace on each
circle is open and
$$
v_i(z)\in U\ \text{or}\ v_{i+1}(z^2)\in U
\quad\Longrightarrow\quad e_i(z)\in U.
$$
These conditions are preserved by arbitrary unions and finite
intersections, giving a topology on the disjoint union.

## Description

The zigzag is [aspherical](aspherical.md),
[locally compact](locally-compact.md) and
[locally contractible](locally-contractible.md).
It has [dimension at most three](results/dimension.md).
Its integral homology is [torsion-free](torsion-free-homology.md)
and [infinitely generated](finitely-generated-homology.md).
