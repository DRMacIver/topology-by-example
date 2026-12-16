---
name: Arc connectedness with a nonconstant path passes to the open extension
kind: transfer
operator: open-extension
clauses:
  - [~arg1.arc-connected, arg1.totally-path-disconnected, result.arc-connected]
status: lean
lean: TopologyByExample.OpenExtension.injectivelyPathConnectedSpace_of_not_totallyPathDisconnected
lean_proof: |
  fun _ ↦ by
    by_cases h : TopologyByExample.TotallyPathDisconnectedSpace X
    · exact Or.inl h
    · exact Or.inr (TopologyByExample.OpenExtension.injectivelyPathConnectedSpace_of_not_totallyPathDisconnected h)
---
## Statement

If $X$ is [arc connected](../properties/arc-connected.md) and [not totally path disconnected](../properties/totally-path-disconnected.md), then its [open extension](../operators/open-extension.md) is arc connected.

## Proof

Because $X$ is not totally path disconnected, it admits a nonconstant path and therefore has at least two distinct points. Its open extension is then arc connected by the [theorem for nontrivial arc connected spaces](open-extension-arc-connected.md). $\blacksquare$
