---
name: The fundamental group of the incidence ray quotient
status: lean
lean: TopologyByExample.StageShiftLabels.fundamentalGroup
order: 1
---
## Statement

At every point the fundamental group is isomorphic to the [shift group](../../shift-labels/index.md).

## Proof

The [covering space](../aspherical.md) is path connected and
simply connected. Each fibre consists of the translates of a lift,
with a unique group element giving each translate. Thus the
[endpoint of a lifted loop](../../shift-labels/results/fundamental-group.md)
identifies the fundamental group with the group of translations.
$\blacksquare$
