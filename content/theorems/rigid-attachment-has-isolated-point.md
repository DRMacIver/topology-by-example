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

Every point of $\mathcal R(K)$ lies in $K \times \{0\}$ or in some
$\{d_n\} \times T_n$. Each of these is a connected $T_1$ space with at least two
points, so none of them has an isolated point. An isolated point of
$\mathcal R(K)$ would be isolated in every subspace containing it. $\blacksquare$
