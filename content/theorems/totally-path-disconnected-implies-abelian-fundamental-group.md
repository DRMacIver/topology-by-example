---
name: Totally path disconnected spaces have abelian fundamental groups
kind: implication
hypotheses: [totally-path-disconnected]
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.TotallyPathDisconnectedSpace.abelianFundamentalGroupSpace
---
## Statement

At every basepoint of a [totally path disconnected](../properties/totally-path-disconnected.md)
space, the [fundamental group is abelian](../properties/abelian-fundamental-group.md).

## Proof

Every loop is a path, hence constant. The fundamental group is therefore
trivial and in particular abelian. $\blacksquare$
