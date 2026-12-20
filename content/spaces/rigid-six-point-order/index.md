---
name: The rigid six-point order
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.RigidSixPointOrder.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.RigidSixPointOrder.nontrivial}
lean:
  type: TopologyByExample.RigidSixPointOrder.Space
  module: TopologyByExample.Spaces.RigidSixPointOrder
forms:
  subject: the rigid six-point order
---
## Definition

Take the six points $a_0,a_1,a_2,b_0,b_1,b_2$ with strict order relations
$$
a_i<b_j\quad\Longleftrightarrow\quad i+j\le 2
$$
and no others. Give the set the upper set topology. Thus an open set
containing $a_i$ must contain each $b_j$ with $i+j\le 2$.

## Description

This [finite](finite.md) [$T_0$ space](t0.md) is [rigid](rigid.md)
and has [vanishing Euler characteristic](euler-characteristic-zero.md).
