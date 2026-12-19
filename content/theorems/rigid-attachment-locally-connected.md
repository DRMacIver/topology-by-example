---
name: "Rigid attachments and local connectedness"
kind: transfer
operator: rigid-attachment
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
lean: TopologyByExample.RigidAttachmentOp.locallyConnected_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is [locally connected](../properties/locally-connected.md) if and only if $K$ is.

## Proof

If $K$ is locally connected, small connected neighbourhoods are built from those of $K$ together with the attached branches, which are locally connected and whose diameters tend to zero. Conversely the retraction $r$ is a quotient map, and local connectedness passes to quotients. $\blacksquare$
