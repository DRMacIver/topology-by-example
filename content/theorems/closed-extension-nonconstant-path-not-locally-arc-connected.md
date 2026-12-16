---
name: A nonconstant path in a space obstructs local arc connectedness of its closed extension
kind: transfer
operator: closed-extension
clauses:
  - [~result.locally-arc-connected, arg1.totally-path-disconnected]
status: lean
lean: TopologyByExample.ClosedExtension.not_locallyInjectivelyPathConnectedSpace_of_not_totallyPathDisconnected
lean_proof: |
  fun h ↦ by
    by_contra hX
    exact TopologyByExample.ClosedExtension.not_locallyInjectivelyPathConnectedSpace_of_not_totallyPathDisconnected hX h
---
## Statement

If $X$ is [not totally path disconnected](../properties/totally-path-disconnected.md),
then its [closed extension](../operators/closed-extension.md) is not
[locally arc connected](../properties/locally-arc-connected.md).

## Proof

The hypothesis implies that $X$ is nonempty. Its closed extension is therefore
[not locally arc connected](closed-extension-not-locally-arc-connected.md).
$\blacksquare$
