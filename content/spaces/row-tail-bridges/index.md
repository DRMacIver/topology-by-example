---
name: Rows joined by common limits
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RowTailBridges.Space Unit
  module: TopologyByExample.Spaces.RowTailBridges
forms:
  subject: the space of rows joined by common limits
---
## Definition

Take distinct points $s_{r,n}$ for $(r,n)\in\mathbb R\times\mathbb N$
and $v_r$ for $r\in\mathbb R$. Add a distinct point $b_{r,t}$ for each
ordered pair $(r,t)\in\mathbb R^2$, including $r=t$.
Write $T_{r,k}=\{s_{r,n}:n\ge k\}$.

Each $s_{r,n}$ is isolated. The row $R_r=\{v_r\}\cup T_{r,0}$
is the least neighbourhood of $v_r$. At $b_{r,t}$ take the
neighbourhood base
$$
B_{r,t,k}=\{b_{r,t}\}\cup T_{r,k}\cup T_{t,k},
\qquad k\in\mathbb N.
$$
These sets, the rows and the isolated singletons form a base.
At each nonisolated point the basic sets containing it are nested.

## Description

The sequences in rows $r$ and $t$ converge to $b_{r,t}$.
Each neighbourhood of $v_r$ contains every isolated point of its
row. Together these facts force [strong connectedness](strongly-connected.md).
Yet every member of the displayed base meets at most two rows.
The rows and the sets $B_{r,t,0}$ witness
[failure of the star-Lindelöf property](star-lindelof.md).

The space is [locally countable](locally-countable.md),
[first countable](first-countable.md) and
[countably metacompact](countably-metacompact.md). It has
[dense isolated points](dense-isolated-points.md) and a
[σ-locally finite network](sigma-locally-finite-network.md).
Every nonisolated point is [closed](t-half.md).
One can also [double these points](../row-tail-bridges-doubled/index.md).
