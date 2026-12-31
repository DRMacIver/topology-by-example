---
name: Isolated levels with a common convergent sequence
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SharedTailBridges.Space Unit
  module: TopologyByExample.Spaces.SharedTailBridges
forms:
  subject: the space of isolated levels with a common convergent sequence
---
## Definition

Take a point $a$ and, for each $(r,n)\in\mathbb R\times\mathbb N$,
two points $s_{r,n}$ and $c_{r,n}$, all distinct. The points $s_{r,n}$
are isolated. Write $P_k=\{s_{0,m}:m\ge k\}$.

At $a$ take the neighbourhood base
$$
A_k=\{a\}\cup\{s_{r,m}:r\in\mathbb R,\ m\ge k\},
\qquad k\in\mathbb N.
$$
At $c_{r,n}$ take the neighbourhood base
$$
B_{r,n,k}=\{c_{r,n},s_{r,n}\}\cup P_k,
\qquad k\in\mathbb N.
$$
Together with the isolated singletons these sets form a base.
At a common nonisolated point of two basic sets the larger of the
two thresholds gives a basic neighbourhood inside their intersection.

## Description

The sequence $(s_{0,m})_{m\in\mathbb N}$ converges to every
nonisolated point. Also every neighbourhood of $c_{r,n}$ contains
$s_{r,n}$. This gives [strong connectedness](strongly-connected.md)
and the [strong star-Lindelöf property](strongly-star-lindelof.md).
Yet every neighbourhood of $a$ contains an uncountable level of
isolated points, so the space is [not locally ccc](locally-ccc.md).

The space is [first countable](first-countable.md),
[countably metacompact](countably-metacompact.md) and
[$T_{1/2}$](t-half.md). It has [dense isolated points](dense-isolated-points.md)
and a [σ-locally finite network](sigma-locally-finite-network.md).
One can also [double the points $c_{r,n}$](../shared-tail-bridges-doubled/index.md).
