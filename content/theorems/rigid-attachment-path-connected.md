---
name: "Rigid attachments and path connectedness"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.path-connected
  - result.path-connected
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.path-connected
  - arg1.path-connected
status: lean
lean: TopologyByExample.RigidAttachmentOp.pathConnected_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is [path connected](../properties/path-connected.md) if and only if $K$ is.

## Proof

Every point $(k, z)$ is joined to $(k, 0)$ by a path inside its branch, so paths in $K \times \{0\}$ give paths in $\mathcal R(K)$. Conversely the retraction $r$ maps a path between $(a, 0)$ and $(b, 0)$ to a path between $a$ and $b$. $\blacksquare$
