---
name: Isolated levels above the continuum with a common convergent sequence
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.WideTailBridges.Space Unit
  module: TopologyByExample.Spaces.WideTailBridges
forms:
  subject: the space of isolated levels above the continuum with a common convergent sequence
---
## Definition

Let $I=\mathcal P(\mathbb R)\times\mathbb N$. Take points $s_i,c_i$
for $i\in I$, all distinct. Write $p_m=s_{(\varnothing,m)}$ and
$P_k=\{p_m:m\ge k\}$.

The points $s_i$ are isolated. At $c_i$ take the neighbourhood base
$$
B_{i,k}=\{c_i,s_i\}\cup P_k,\qquad k\in\mathbb N.
$$
These sets and the isolated singletons form a base, since at any
nonisolated point the basic sets containing it are nested.

## Description

The countable set $P_0$ has full star for every open cover, giving
the [strong star-Lindelöf property](strongly-star-lindelof.md).
Yet any dense set must contain all $s_i$, so
[density exceeds the continuum](density-at-most-c.md).
The sequence $(p_m)$ converges to every $c_i$ and each neighbourhood
of $c_i$ contains $s_i$. Together these facts give
[strong connectedness](strongly-connected.md).

The space is [locally countable](locally-countable.md),
[first countable](first-countable.md),
[countably metacompact](countably-metacompact.md) and
[$T_{1/2}$](t-half.md). It has
[dense isolated points](dense-isolated-points.md) and a
[σ-locally finite network](sigma-locally-finite-network.md).
One can also [double the points $c_i$](../wide-tail-bridges-doubled/index.md).
