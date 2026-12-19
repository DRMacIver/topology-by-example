---
name: Punctured rigid attachments and local connectedness
kind: transfer
operator: punctured-rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.locally-connected
  - result.locally-connected
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.locally-connected
  - arg1.locally-connected
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.locallyConnected_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). $\mathcal N(K)$ is [locally connected](../properties/locally-connected.md) if and only if $K$ is.

## Proof

Suppose $K$ is locally connected; then so is $\mathcal R(K)$. Every free end $t$ of an edge has arbitrarily small open neighbourhoods $W$ in $\mathcal R(K)$ such that $W \setminus \{\text{free ends}\}$ is connected, and $\mathcal N(K)$ is dense in $\mathcal R(K)$. It follows that for every connected open subset $U$ of $\mathcal R(K)$ the trace $U \cap \mathcal N(K)$ is connected, so $\mathcal N(K)$ has a base of connected open sets. Conversely the projection onto $K$ is a retraction, hence a quotient map, and local connectedness passes to quotients. $\blacksquare$
