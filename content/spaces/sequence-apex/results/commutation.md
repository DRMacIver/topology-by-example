---
name: 'The nonconstant continuous self-maps commute'
order: 10
status: lean
lean: TopologyByExample.SequenceApex.commute
---
## Statement

Any two nonconstant continuous maps $X\to X$ commute.

## Proof

By the [description of the maps](maps.md), each fixes the apex
and sends every point either to itself or to the apex.
In either order the composite keeps precisely the common fixed
points and sends all other points to the apex. $\blacksquare$
