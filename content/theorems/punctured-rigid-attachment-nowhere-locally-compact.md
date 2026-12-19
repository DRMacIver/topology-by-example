---
name: Punctured rigid attachments are nowhere locally compact
kind: transfer
operator: punctured-rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - result.nowhere-locally-compact
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.nowhereLocallyCompact_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). $\mathcal N(K)$ is [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Suppose that a point of $\mathcal N(K)$ has a compact neighbourhood $C$ in
$\mathcal N(K)$. The interior of $C$ in $\mathcal N(K)$ is
$W \cap \mathcal N(K)$ for a non-empty open set $W$ of $\mathcal R(K)$. The
[tips are dense](../operators/punctured-rigid-attachment.md) in $\mathcal R(K)$,
so $W$ contains a tip $t$. As $\mathcal N(K)$ is dense too, $t$ lies in the
closure of $W \cap \mathcal N(K)$, and hence in the closure of $C$. But $C$ is
compact, so it is closed in $\mathcal R(K)$. Thus $t \in C \subseteq \mathcal N(K)$,
which is impossible. $\blacksquare$
