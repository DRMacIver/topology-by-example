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

The free ends of edges are dense in $\mathcal R(K)$: the attachment points are dense in $K$, every attached branch has free ends of edges close to its attachment point, and every point of a branch is a limit of free ends of edges attached near it. If a point of $\mathcal N(K)$ had a compact neighbourhood $C$ in $\mathcal N(K)$, the interior of $C$ would be the trace of an open set $W$ of $\mathcal R(K)$; $W$ contains a free end $t$, and $t$ lies in the closure of $W \cap \mathcal N(K) \subseteq C$. But $C$ is compact, hence closed in $\mathcal R(K)$, so $t \in C \subseteq \mathcal N(K)$, which is absurd. $\blacksquare$
