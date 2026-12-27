---
name: "Topological sums of $\\Delta$-spaces"
kind: general
concerns: {properties: [delta-set-space]}
status: lean
lean: TopologyByExample.DeltaSetSpace.sigma
---
## Statement

An arbitrary topological sum of [$\Delta$-spaces](../properties/delta-set-space.md)
is a $\Delta$-space.

## Proof

Restrict a decreasing sequence with empty intersection to
each summand. In each summand $i$, expand the restricted sets
to open sets $U_{in}$ with empty intersection. For each $n$ use
the union of the $U_{in}$ over all summands. These open sets
give the required expansion since every point lies in one
summand and is missed at some stage there. $\blacksquare$
