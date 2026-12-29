---
name: Isolated levels with a common sequence and doubled limits
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SharedTailBridges.Space Bool
  module: TopologyByExample.Spaces.SharedTailBridges
forms:
  subject: the space of isolated levels with a common sequence and doubled limits
---
## Definition

Take a point $a$, isolated points $s_{r,n}$ and two-point sets
$C_{r,n}=\{c^0_{r,n},c^1_{r,n}\}$ for
$(r,n)\in\mathbb R\times\mathbb N$, with all points distinct.
Write $P_k=\{s_{0,m}:m\ge k\}$. At $a$ take the neighbourhood base
$$
A_k=\{a\}\cup\{s_{r,m}:r\in\mathbb R,\ m\ge k\},
\qquad k\in\mathbb N.
$$
At either point of $C_{r,n}$ take the neighbourhood base
$$
B_{r,n,k}=C_{r,n}\cup\{s_{r,n}\}\cup P_k,
\qquad k\in\mathbb N.
$$
At a nonisolated point common to two basic sets, the set with
larger threshold lies in both. At any isolated point its singleton
suffices. This doubles each $c_{r,n}$ of the
[space with a common convergent sequence](../shared-tail-bridges/index.md).

## Description

The two points of $C_{r,n}$ have identical neighbourhoods, each of
which contains $s_{r,n}$. This gives
[limit point compactness](limit-point-compact.md). The space is
[strongly connected](strongly-connected.md) and
[strongly star-Lindelöf](strongly-star-lindelof.md), yet
[fails local ccc](locally-ccc.md) at $a$.

It is [first countable](first-countable.md) and
[countably metacompact](countably-metacompact.md), with
[dense isolated points](dense-isolated-points.md) and a
[σ-locally finite network](sigma-locally-finite-network.md).
