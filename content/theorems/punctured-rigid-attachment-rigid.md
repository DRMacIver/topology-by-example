---
name: Punctured rigid attachments of spaces without cut points are rigid
kind: transfer
operator: punctured-rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - arg1.has-cut-point
  - result.rigid
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.rigid_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). If $K$ has no [cut point](../properties/has-cut-point.md), then $\mathcal N(K)$ is [rigid](../properties/rigid.md).

## Proof

This is the argument for the
[rigid attachment](rigid-attachment-rigid.md), carried out inside
$\mathcal N(K)$. Let $b \in \mathcal R(K)$ be a point of a branch at which
$k + 1$ further edges start. It is not a tip, and $\mathcal R(K) \setminus \{b\}$
is the disjoint union of $k + 3$ non-empty open sets. Their traces on
$\mathcal N(K)$ are non-empty, since $\mathcal N(K)$ is
[dense](../operators/punctured-rigid-attachment.md), and still connected: the
paths towards the edges at $b$, or towards $K \times \{0\}$, used to connect them
pass through no tip. So $\mathcal N(K) \setminus \{b\}$ has exactly $k + 3$
components.

For every other point $x$ of $\mathcal N(K)$ the same description shows that
$\mathcal N(K) \setminus \{x\}$ has at most two components; here the absence of
cut points in $K$ covers the points of $K \times \{0\}$. Hence a self-homeomorphism of
$\mathcal N(K)$ fixes every point $b$ as above, since $k$ determines $b$. These
points are dense in $\mathcal N(K)$, so the homeomorphism is the identity.
$\blacksquare$
