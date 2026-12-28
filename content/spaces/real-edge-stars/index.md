---
name: Real edge stars
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RealStars.Space false
  module: TopologyByExample.Spaces.RealStars
forms:
  subject: the space of real edge stars
---
## Definition

For each $t\in\mathbb R$ take a point $r_t$, called a root,
and a private isolated point $p_t$. Use the directed edges
$$
e=(x,y,k,m),\qquad x,y\in\mathbb R,\quad k,m\in\mathbb N,\quad
|x-y|<\frac1{k+1}.
$$
Each edge has two more points $a_e,b_e$ and three rows
$L_e,M_e,R_e$ of isolated points indexed by $\mathbb N$.
All points with distinct labels are distinct.

Use the following basic neighbourhoods of depth $n\in\mathbb N$.

* At $r_t$, include the root itself, all $L_e$ with $x=t$
  and $k\ge n$, and all $R_e$ with $y=t$ and $m\ge n$.
* At $a_e$, include $a_e$ and the points of $L_e$ and $M_e$
  with indices at least $n$.
* At $b_e$, include $b_e$ and the points of $M_e$ and $R_e$
  with indices at least $n$.

Together with isolated singletons these sets form a base.
The neighbourhoods at a given point are nested, and intersections
of basic neighbourhoods centred at distinct points consist of
isolated points.

## Description

The two depths play different roles. The left depth controls
how close the endpoints must be. The right depth may be
arbitrarily large for fixed endpoints and left depth.
Consequently a continuous real-valued function can distinguish
the roots, but [no clopen set can do so](strongly-zero-dimensional.md).
The space is [$T_1$](t1.md) and [submaximal](submaximal.md) and
has a [σ-discrete base](sigma-discrete-base.md).
