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

For each $n$ let $P_n = \{d_n\} \times (T_n \setminus \{0\})$. It is connected,
since $0$ is an endpoint of $T_n$, and it has more than one point; moreover
$P_0$ and $P_1$ are disjoint. A point $p$ lies in at most one of them, so
$\mathcal R(K) \setminus \{p\}$ contains $P_0$ or $P_1$ and is therefore not
totally disconnected. $\blacksquare$
