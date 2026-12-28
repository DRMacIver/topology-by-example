---
name: 'Small circles and total separation of the homeomorphism group'
kind: general
concerns: {properties: [normal, t2, dim-at-most-one, totally-separated]}
status: lean
lean: TopologyByExample.totallySeparatedSpace_homeomorphs_of_small_circles
---
## Statement

Let $X$ be a normal Hausdorff space of dimension at most one.
If every nonempty open subset of $X$ contains an embedded circle,
then the homeomorphism group of $X$ with the compact-open topology
is [totally separated](../properties/totally-separated.md).

## Proof

Given distinct homeomorphisms, choose a point where they differ.
It has a circle in every neighbourhood, so a
[clopen set in the mapping space](small-circles-clopen-maps.md)
contains the first homeomorphism and misses the second. Intersect
this set and its complement with the homeomorphism group. $\blacksquare$
