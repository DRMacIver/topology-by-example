---
name: Local injective path connectedness of an open extension
kind: transfer
operator: open-extension
clauses:
  - [~arg1.locally-injectively-path-connected, ~result.injectively-path-connected, result.locally-injectively-path-connected]
  - [~result.locally-injectively-path-connected, arg1.locally-injectively-path-connected]
  - [~result.locally-injectively-path-connected, result.injectively-path-connected]
status: lean
lean: TopologyByExample.OpenExtension.locallyInjectivelyPathConnectedSpace_iff
lean_proof: |
  ⟨fun hX hA ↦ TopologyByExample.OpenExtension.locallyInjectivelyPathConnectedSpace_iff.mpr ⟨hX, hA⟩,
   fun h ↦ (TopologyByExample.OpenExtension.locallyInjectivelyPathConnectedSpace_iff.mp h).1,
   fun h ↦ (TopologyByExample.OpenExtension.locallyInjectivelyPathConnectedSpace_iff.mp h).2⟩
---
## Statement

The [open extension](../operators/open-extension.md) of $X$ is [locally injectively path connected](../properties/locally-injectively-path-connected.md) if and only if $X$ is locally injectively path connected and the extension is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Write $X^*$ for the open extension of $X$ and $p$ for the added point.

*If $X$ is locally injectively path connected and $X^*$ is injectively path connected.* Let $y \in X^*$ and let $U \subseteq X^*$ be an open neighbourhood of $y$. If $y \in X$, then $U \cap X$ is an open neighbourhood of $y$ in $X$, so it contains an injectively path connected open neighbourhood $V$ of $y$ in $X$; since $X$ is an [open subspace of $X^*$](open-extension-open-subspace.md), $V$ is also open in $X^*$ and lies in $U$. If $y = p$, then the only open neighbourhood of $p$ is $U = X^*$, which is injectively path connected by hypothesis.

*If $X^*$ is locally injectively path connected.* Since $X$ embeds as an [open subspace of $X^*$](open-extension-open-subspace.md), $X$ is [locally injectively path connected](open-embedding-locally-injectively-path-connected.md). Moreover, $p$ has an injectively path connected open neighbourhood in $X^*$; because $X^*$ is the only open neighbourhood of $p$, the space $X^*$ itself is injectively path connected. $\blacksquare$
