---
name: 'Contractibility without local connectedness'
status: lean
lean: TopologyByExample.OrbitRepetition.fan_witness
order: 21
---
## Statement

For every infinite $J$, the space $R(F_J)$ fails local connectedness,
has open homeomorphism orbits and is semilocally contractible.

## Proof

The [cone](cones.md) is contractible and fails local connectedness.
Apply the [contraction criterion](contractions.md) and the
[local connectedness criterion](locally-connected.md). The repetition
space has just one orbit by [homogeneity](../values/homogeneous.md). $\blacksquare$
