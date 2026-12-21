---
name: The fundamental group of the bounded rank quotient
status: lean
lean: TopologyByExample.RankAlternating.fundamentalGroup
order: 1
---
## Statement

The fundamental group at each point is isomorphic to $A_5$.

## Proof

The [covering space](../aspherical.md) is path connected and simply
connected. Each fibre consists of the translates of a lift, with
exactly one group element giving each translate. Thus the
[endpoint of a lifted loop](../../shift-labels/results/fundamental-group.md)
identifies the fundamental group with the group of even permutations.
$\blacksquare$
