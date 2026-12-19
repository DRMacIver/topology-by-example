---
name: "Rigid attachments and σ-compactness"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.sigma-compact
  - result.sigma-compact
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.sigma-compact
  - arg1.sigma-compact
status: lean
lean: TopologyByExample.RigidAttachmentOp.sigmaCompact_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is [σ-compact](../properties/sigma-compact.md) if and only if $K$ is.

## Proof

*Only if.* σ-compactness passes to closed subspaces, and $K \times \{0\}$ is
closed in $\mathcal R(K)$.

*If.* Write $K = \bigcup_m C_m$ with each $C_m$ compact. Since $\mathcal R(K)$ is
[closed](../operators/rigid-attachment.md) in $K \times [0, 1]^{\mathbb N}$, the
sets $(C_m \times [0, 1]^{\mathbb N}) \cap \mathcal R(K)$ are compact, and they
cover $\mathcal R(K)$. $\blacksquare$
