---
name: Local arc connectedness of an open extension
kind: transfer
operator: open-extension
clauses:
  - [~arg1.locally-arc-connected, ~result.arc-connected, result.locally-arc-connected]
  - [~result.locally-arc-connected, arg1.locally-arc-connected]
  - [~result.locally-arc-connected, result.arc-connected]
status: lean
lean: TopologyByExample.OpenExtension.locallyInjectivelyPathConnectedSpace_iff
lean_proof: |
  ⟨fun hX hA ↦ TopologyByExample.OpenExtension.locallyInjectivelyPathConnectedSpace_iff.mpr ⟨hX, hA⟩,
   fun h ↦ (TopologyByExample.OpenExtension.locallyInjectivelyPathConnectedSpace_iff.mp h).1,
   fun h ↦ (TopologyByExample.OpenExtension.locallyInjectivelyPathConnectedSpace_iff.mp h).2⟩
---
## Statement

The [open extension](../operators/open-extension.md) of $X$ is [locally arc connected](../properties/locally-arc-connected.md) if and only if $X$ is locally arc connected and the extension is [arc connected](../properties/arc-connected.md).

## Proof

Write $X^*$ for the open extension of $X$ and $p$ for the added point.

*If $X$ is locally arc connected and $X^*$ is arc connected.* Let $y \in X^*$ and let $U \subseteq X^*$ be an open neighbourhood of $y$. If $y \in X$, then $U \cap X$ is an open neighbourhood of $y$ in $X$, so it contains an arc-connected open neighbourhood $V$ of $y$ in $X$; since $X$ is an [open subspace of $X^*$](open-extension-open-subspace.md), $V$ is also open in $X^*$ and lies in $U$. If $y = p$, then the only open neighbourhood of $p$ is $U = X^*$, which is arc connected by hypothesis.

*If $X^*$ is locally arc connected.* Since $X$ embeds as an [open subspace of $X^*$](open-extension-open-subspace.md), $X$ is [locally arc connected](open-embedding-locally-arc-connected.md). Moreover, $p$ has an arc-connected open neighbourhood in $X^*$; because $X^*$ is the only open neighbourhood of $p$, the space $X^*$ itself is arc connected. $\blacksquare$
