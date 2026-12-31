---
name: Levels of pairs with two end points and an isolated point for each pair
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TwinApex.Full
  module: TopologyByExample.Spaces.TwinApex
forms:
  subject: the space of pairs with two end points and an isolated point for each pair
---
## Definition

Take a two-point set $A$. For each $(r,n)\in\mathbb R\times\mathbb N$,
take a two-point set $C_{r,n}$ and an isolated point $s_{r,n}$.
All points are distinct. Write $B_{r,n}=C_{r,n}\cup\{s_{r,n}\}$
and $d_n=s_{0,n}$. At either point of $C_{r,n}$ use the neighbourhood base
$$
B_{r,n}\cup\{d_m:m\ge k\},\qquad k\in\mathbb N.
$$
At either end point in $A$ use the neighbourhood base
$$
A\cup\bigcup_{m\ge k}\bigcup_{r\in\mathbb R}B_{r,m},
\qquad k\in\mathbb N.
$$
These sets decrease as $k$ increases. If a basic end point
neighbourhood with threshold $k$ contains $C_{r,n}$, it contains
the basic neighbourhood of that pair with threshold $k$.
Together with the open singletons these sets form a basis.

## Description

The common sequence $(d_n)$ converges to every nonisolated point.
Its range has [full star for every open cover](strongly-star-lindelof.md),
even though each neighbourhood of an end point contains uncountably
many open singletons. Thus [local ccc fails](locally-ccc.md).

The space is [star-compact](star-compact.md),
[strongly connected](strongly-connected.md),
[limit point compact](limit-point-compact.md) and
[countably metacompact](countably-metacompact.md).
It is [σ-discrete](sigma-discrete.md) and has a
[σ-locally finite network](sigma-locally-finite-network.md),
but is [not locally Lindelöf](locally-lindelof.md).
