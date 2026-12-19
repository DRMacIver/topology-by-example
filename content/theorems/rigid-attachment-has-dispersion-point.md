---
name: "Rigid attachments have no dispersion point"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.has-dispersion-point
status: lean
lean: TopologyByExample.RigidAttachmentOp.hasDispersionPoint_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ has no [dispersion point](../properties/has-dispersion-point.md).

## Proof

For each $n$ the set $P_n$ of points of $\{d_n\} \times T_n$ other than the root is connected (the root is an endpoint of $T_n$) and has more than one point, and $P_0$, $P_1$ are disjoint. Removing a point $p$ leaves $P_0$ or $P_1$ intact, so $\mathcal R(K) \setminus \{p\}$ is not totally disconnected. $\blacksquare$
