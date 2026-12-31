---
name: Rows joined by common limits with all nonisolated points doubled
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RowTailBridges.Space Bool
  module: TopologyByExample.Spaces.RowTailBridges
forms:
  subject: the space of rows joined by common limits with all nonisolated points doubled
---
## Definition

Take isolated points $s_{r,n}$ for $(r,n)\in\mathbb R\times\mathbb N$,
pairs $V_r=\{v_r^0,v_r^1\}$ for $r\in\mathbb R$ and pairs
$D_{r,t}=\{b_{r,t}^0,b_{r,t}^1\}$ for $(r,t)\in\mathbb R^2$,
all points distinct. Write $T_{r,k}=\{s_{r,n}:n\ge k\}$.

Both points of $V_r$ have the row $R_r=V_r\cup T_{r,0}$ as their
least neighbourhood. At both points of $D_{r,t}$ take the
neighbourhood base
$$
B_{r,t,k}=D_{r,t}\cup T_{r,k}\cup T_{t,k},
\qquad k\in\mathbb N.
$$
At each nonisolated point the displayed basic sets containing it
are nested. At an isolated point take its singleton. This doubles
each nonisolated point of the
[space of rows joined by common limits](../row-tail-bridges/index.md).

## Description

The pairs of indistinguishable points ensure that the space has
[no closed point](has-closed-point.md). It is
[strongly connected](strongly-connected.md) and
[countably metacompact](countably-metacompact.md), yet
[fails the star-Lindelöf property](star-lindelof.md).

The space is [locally countable](locally-countable.md) and
[first countable](first-countable.md), with
[dense isolated points](dense-isolated-points.md) and a
[σ-locally finite network](sigma-locally-finite-network.md).
