---
name: 'Wild points in dimension at most one'
kind: general
concerns: {properties: [normal, t2, locally-path-connected, dim-at-most-one, semilocally-simply-connected]}
status: lean
lean: TopologyByExample.mem_circleAccumulation_iff
---
## Statement

Let $X$ be locally path connected and normal Hausdorff of dimension
at most one. A point $x$ is *wild*, meaning that each neighbourhood
contains a loop based at $x$ essential in $X$, if and only if each
neighbourhood of $x$ contains an embedded circle.

## Proof

If there is a neighbourhood without circles, every loop in it
[contracts in its image](no-circle-nearby-semilocally-simple.md).
Conversely, take a path connected open neighbourhood inside a given
neighbourhood of $x$. Join $x$ to a circle in the smaller neighbourhood,
go around it once and return along the joining path.
The inverse parametrisation of the circle
[extends over $X$](circle-extension-dimension-one.md).
The resulting circle-valued map takes the loop to one of winding number
one, proving that it is essential in $X$. $\blacksquare$
