---
name: Complete Baireness of a Michael modification
order: 13
status: lean
lean: TopologyByExample.MichaelModification.completelyBaire_iff
---
## Statement

$M(D,L)$ is [completely Baire](../../../properties/completely-baire.md)
if and only if $D$ is completely Baire in its original subspace topology.

## Proof

The [retained subspace](retained.md) is closed and every other point
is isolated. Apply the [isolated complement criterion](../../../theorems/completely-baire-isolated-complement.md).
$\blacksquare$
