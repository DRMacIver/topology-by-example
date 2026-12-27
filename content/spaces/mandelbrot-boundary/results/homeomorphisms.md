---
name: 'A totally separated homeomorphism group'
status: lean
lean: TopologyByExample.MandelbrotBoundary.totallySeparated_homeomorphs
order: 29
---
## Statement

The homeomorphism group of $B$ with its compact-open topology is
totally separated.

## Proof

Apply the [small circles criterion](../../../theorems/small-circles-homeomorphisms.md).
The boundary is metrisable and of [dimension at most one](../dim-at-most-one.md),
and [embedded circles](small-circles.md) occur in every nonempty open set. $\blacksquare$
