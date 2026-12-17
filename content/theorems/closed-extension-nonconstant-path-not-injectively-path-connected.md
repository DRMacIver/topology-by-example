---
name: A nonconstant path in a space obstructs injective path connectedness of its closed extension
kind: transfer
operator: closed-extension
clauses:
  - [~result.injectively-path-connected, arg1.totally-path-disconnected]
status: lean
lean: TopologyByExample.ClosedExtension.not_injectivelyPathConnectedSpace_of_not_totallyPathDisconnected
lean_proof: |
  fun h ↦ by
    by_contra hX
    exact TopologyByExample.ClosedExtension.not_injectivelyPathConnectedSpace_of_not_totallyPathDisconnected hX h
---
## Statement

If $X$ is [not totally path disconnected](../properties/totally-path-disconnected.md),
then its [closed extension](../operators/closed-extension.md) is not
[injectively path connected](../properties/injectively-path-connected.md).

## Proof

The hypothesis implies that $X$ is nonempty. Its closed extension is therefore
[not injectively path connected](closed-extension-not-injectively-path-connected.md). $\blacksquare$
