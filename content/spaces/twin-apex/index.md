---
name: Levels of pairs with two end points and a dense sequence
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TwinApex.Sparse
  module: TopologyByExample.Spaces.TwinApex
forms:
  subject: the space of pairs with two end points and a dense sequence
---
## Definition

Take a two-point set $A$, two-point sets $C_{r,n}$ for
$(r,n)\in\mathbb R\times\mathbb N$, and isolated points $d_n$
for $n\in\mathbb N$, with all points distinct. Put
$$
B_{0,n}=C_{0,n}\cup\{d_n\},\qquad
B_{r,n}=C_{r,n}\quad(r\ne 0).
$$
At either point of $C_{r,n}$ use the neighbourhood base
$$
B_{r,n}\cup\{d_m:m\ge k\},\qquad k\in\mathbb N.
$$
At either end point in $A$ use the neighbourhood base
$$
A\cup\bigcup_{m\ge k}\bigcup_{r\in\mathbb R}B_{r,m},
\qquad k\in\mathbb N.
$$
The sets at each point decrease as $k$ increases. A pair $C_{r,n}$
in a basic end point neighbourhood with threshold $k$ has its own
basic neighbourhood with the same threshold inside it. These sets
and the isolated singletons therefore form a basis.

## Description

The sequence $(d_n)$ is [dense](separable.md) and converges to
every nonisolated point. Every continuous real-valued function is
[constant](strongly-connected.md). The space is
[star-compact](star-compact.md), yet neither end point has a
[Lindelöf neighbourhood](locally-lindelof.md).

The pairs of indistinguishable points give
[limit point compactness](limit-point-compact.md). The finite blocks
$A$ and $B_{r,n}$ give [countable metacompactness](countably-metacompact.md),
[σ-discreteness](sigma-discrete.md) and a
[σ-locally finite network](sigma-locally-finite-network.md).
