---
name: Isolated levels above the continuum with doubled limits
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.WideTailBridges.Space Bool
  module: TopologyByExample.Spaces.WideTailBridges
forms:
  subject: the space of isolated levels above the continuum with doubled limits
---
## Definition

Take $I=\mathcal P(\mathbb R)\times\mathbb N$. For each $i\in I$
take an isolated point $s_i$ and a pair $C_i=\{c_i^0,c_i^1\}$,
all points distinct. Put $p_m=s_{(\varnothing,m)}$ and
$P_k=\{p_m:m\ge k\}$.

At either point of $C_i$ take the neighbourhood base
$$
B_{i,k}=C_i\cup\{s_i\}\cup P_k,\qquad k\in\mathbb N.
$$
At each nonisolated point the basic sets containing it are nested.
At an isolated point its singleton suffices. This doubles the
nonisolated points of the
[space of isolated levels above the continuum](../wide-tail-bridges/index.md).

## Description

The space has [no closed point](has-closed-point.md).
The sequence $(p_m)$ converges to every nonisolated point. Each
neighbourhood of either member of $C_i$ contains $s_i$. This gives
[strong connectedness](strongly-connected.md) and the
[strong star-Lindelöf property](strongly-star-lindelof.md).
The [density exceeds the continuum](density-at-most-c.md)
despite [local countability](locally-countable.md).

The space is [first countable](first-countable.md) and
[countably metacompact](countably-metacompact.md), with
[dense isolated points](dense-isolated-points.md) and a
[σ-locally finite network](sigma-locally-finite-network.md).
