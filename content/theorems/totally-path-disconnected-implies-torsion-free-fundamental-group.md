---
name: Totally path disconnected spaces have torsion-free fundamental groups
kind: implication
hypotheses: [totally-path-disconnected]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.TotallyPathDisconnectedSpace.torsionFreeFundamentalGroupSpace
---
## Statement

At every basepoint of a [totally path disconnected](../properties/totally-path-disconnected.md)
space, the [fundamental group is torsion-free](../properties/torsion-free-fundamental-group.md).

## Proof

Every loop is a path, hence constant. The fundamental group is therefore
trivial and in particular torsion-free. $\blacksquare$
