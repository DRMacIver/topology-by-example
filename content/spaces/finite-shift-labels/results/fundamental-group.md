---
name: The fundamental group is the shift group
status: lean
lean: TopologyByExample.FiniteShiftLabels.fundamentalGroup
order: 1
---
## Statement

At each point the fundamental group is isomorphic to the
[shift group](../../shift-labels/index.md) $G$.

## Proof

The [covering space](../aspherical.md) is path connected and simply
connected. Its fibres are free transitive $G$-sets. Fix a lift of
the basepoint. The endpoint of a lifted loop gives a unique translate
of this lift. All translates occur, and the loops lifting to loops
are exactly those representing the identity. The
[endpoint argument](../../shift-labels/results/fundamental-group.md)
therefore gives the isomorphism. $\blacksquare$
