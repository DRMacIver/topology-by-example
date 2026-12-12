---
name: Totally path disconnected spaces have finite fundamental groups
kind: implication
hypotheses: [totally-path-disconnected]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.TotallyPathDisconnectedSpace.finiteFundamentalGroupSpace
---
## Statement

At every basepoint of a [totally path disconnected](../properties/totally-path-disconnected.md)
space, the [fundamental group is finite](../properties/finite-fundamental-group.md).

## Proof

Every loop is a path, hence constant. The fundamental group is therefore
trivial and in particular finite. $\blacksquare$
