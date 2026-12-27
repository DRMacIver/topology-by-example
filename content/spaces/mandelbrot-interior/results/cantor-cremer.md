---
name: 'Transcendental Cremer parameters in each boundary arc'
status: lean
lean: TopologyByExample.MandelbrotInterior.exists_cantor_cremer
order: 14
---
## Statement

For every component $V$ of $U$ and every open set meeting $\partial V$,
the intersection of the open set with $\partial V$ contains a Cantor set of transcendental
parameters with a Cremer cycle.

## Proof

The [boundary is a Jordan curve](jordan.md), so it is Polish and has
no isolated points. Its Cremer parameters are [residual](cremer.md).
Remove the countably many algebraic numbers, preserving residuality.
Apply the [Cantor subset theorem](../../../theorems/cantor-in-residual-sets.md)
to the remaining set. $\blacksquare$
