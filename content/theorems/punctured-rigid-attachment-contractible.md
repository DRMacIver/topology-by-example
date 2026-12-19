---
name: Punctured rigid attachments and contractibility
kind: transfer
operator: punctured-rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.contractible
  - result.contractible
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.contractible
  - arg1.contractible
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.contractible_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). $\mathcal N(K)$ is [contractible](../properties/contractible.md) if and only if $K$ is.

## Proof

Shrinking every branch along its arcs towards its attachment point deforms $\mathcal R(K)$ onto the copy of $K$, and a point that is not a free end of an edge never passes through one, so this is a deformation retraction of $\mathcal N(K)$ onto the copy of $K$. Hence $\mathcal N(K)$ is homotopy equivalent to $K$. Conversely $K$ is a retract of $\mathcal N(K)$, and a retract of a contractible space is contractible. $\blacksquare$
