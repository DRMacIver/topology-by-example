---
name: "Rigid attachments have no isolated point"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.has-isolated-point
status: lean
lean: TopologyByExample.RigidAttachmentOp.hasIsolatedPoint_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ has no [isolated point](../properties/has-isolated-point.md).

## Proof

A connected $T_1$ space with two points has no open singleton, since an open singleton would be clopen. Both $K$ and every branch $T_n$ are such spaces, and every point of $\mathcal R(K)$ lies in a copy of one of them; the preimage of an open singleton under the inclusion of that copy would be an open singleton. $\blacksquare$
