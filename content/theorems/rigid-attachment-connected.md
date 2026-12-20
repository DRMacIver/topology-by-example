---
name: "Rigid attachments are connected"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - result.connected
status: lean
lean: TopologyByExample.RigidAttachmentOp.connected_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is [connected](../properties/connected.md).

## Proof

Each point $(k, z)$ of $\mathcal R(K)$ is joined to $(k, 0)$ by an arc: if
$z = 0$ there is nothing to do, and otherwise $k = d_n$ and the arc is the one
from $(d_n, 0)$ to $(d_n, z)$ in $\{d_n\} \times T_n$. So $\mathcal R(K)$ is the
union of the connected set $K \times \{0\}$ and a family of arcs, each of which
meets it. $\blacksquare$
