---
name: 'Only the pole has a connected neighbourhood basis'
status: lean
lean: TopologyByExample.CantorFan.cone_hasConnectedBasisAt_iff
order: 1
---
## Statement

A point of the cone has a basis of connected neighbourhoods
if and only if it is the pole.

## Proof

Use the [mapping cylinder presentation](../contractible.md).
The base is a singleton. The cube is totally disconnected and has no
isolated points, since each basic neighbourhood leaves a coordinate
free. Apply the [criterion for connected neighbourhoods](../../../theorems/cylinder-connected-locus.md). $\blacksquare$
