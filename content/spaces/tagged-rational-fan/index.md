---
name: Tagged sum of the rationals and the sequential fan
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.TaggedRationalFan.Space
  module: TopologyByExample.Spaces.TaggedRationalFan
forms:
  subject: the tagged sum of the rationals and the sequential fan
---
## Definition

Let $K$ be the [sum of the rationals and the sequential fan](../rationals-plus-sequential-fan/index.md).
Choose a well-order $\le$ on $K$ of the least possible order type.
Add two tags $a_x,b_x$ for each $x\in K$ and a point $c_{xy}$ for
each pair $x\le y$. A set $U$ in the resulting space $X$ is open
if $U\cap K$ is open in $K$ and
$$
a_x\in U\ \Longrightarrow\ x\in U,\qquad
c_{xy}\in U\ \Longrightarrow\ a_x,b_y\in U.
$$
These conditions are preserved by arbitrary unions and finite
intersections. In particular, $K$ is an open subspace.

## Description

The comparison points $c_{xy}$ make the space [rigid](rigid.md).
The two open summands of $K$ witness the respective failures of the
[Baire property](baire.md) and [$\alpha_4$](alpha-4.md).
