---
name: 'A countable family of commuting involutions without a common fixed point'
order: 1
status: lean
lean: TopologyByExample.CantorUltrafilter.involutions
---
## Statement

There is a sequence of pairwise commuting homeomorphisms of $X$,
each its own inverse, with no common fixed point.

## Proof

Complement every bit of a Cantor point. This is a fixed-point-free
involution on $C$, continuous since it takes basic cylinders to basic
cylinders. Apply the [commuting involution construction](../../../theorems/ultrafilter-extension-commuting-involutions.md)
to this map. The $n$th involution also swaps $2n$ with $2n+1$ and
fixes the remaining natural numbers. $\blacksquare$
