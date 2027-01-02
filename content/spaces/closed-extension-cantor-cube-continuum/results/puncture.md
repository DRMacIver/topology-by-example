---
name: 'Removing the added point leaves a totally disconnected space'
status: lean
lean: TopologyByExample.CantorCubeContinuum.closed_puncture
order: 1
---
## Statement

The singleton $\{p\}$ is dense in $C^+$. Its complement is
disconnected and [totally disconnected](../../../properties/totally-disconnected.md).

## Proof

Every nonempty open set contains $p$, so $\{p\}$ is dense.
The complement is the [original cube with its own topology](../../../theorems/closed-extension-closed-subspace.md).
It is [disconnected](../../cantor-cube-continuum/connected.md).
Any two distinct points of the cube differ at some coordinate.
The two values of that coordinate define disjoint open sets which
cover the cube and separate the points. Hence the cube is
[totally separated](../../../properties/totally-separated.md)
and [therefore totally disconnected](../../../theorems/totally-separated-implies-totally-disconnected.md).
$\blacksquare$
