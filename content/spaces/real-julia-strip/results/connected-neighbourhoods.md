---
name: 'The points with connected neighbourhood bases'
status: lean
lean: TopologyByExample.RealJuliaStrip.hasConnectedBasisAt_iff
order: 3
---
## Statement

For $L>0$ a point $(b,x)\in S_L$ has a connected neighbourhood
basis if and only if $b=-2$.

## Proof

In the [mapping cylinder](cylinder.md) the base is a closed interval.
The sign space is totally disconnected without isolated points,
so the [connected neighbourhood criterion](../../../theorems/cylinder-connected-locus.md)
applies. $\blacksquare$
