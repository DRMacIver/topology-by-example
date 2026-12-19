---
name: Punctured rigid attachments are rigid
kind: transfer
operator: punctured-rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - result.rigid
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.rigid_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). Then $\mathcal N(K)$ is [rigid](../properties/rigid.md).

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

Outside the base, deleting any point other than these branch points leaves
at most two components. Indeed, the paths towards the base and along the
remaining parts of an edge still avoid the deleted tips. Thus a
self-homeomorphism $g$ fixes each branch point whose image lies outside the
base, since $k$ determines that point uniquely among points off the base.

The branch points are dense. The complement of the base is therefore open
and dense, as is its preimage under $g$. The branch points in this preimage
are dense in $\mathcal N(K)$, so $g$ is the identity. $\blacksquare$
