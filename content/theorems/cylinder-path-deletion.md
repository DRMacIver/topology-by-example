---
name: 'Which punctured mapping cylinders are path connected'
kind: general
concerns: {properties: [path-connected, totally-disconnected, t2]}
status: lean
lean: TopologyByExample.IsMappingCylinder.isPathConnected_compl_iff
---
## Statement

Suppose a Hausdorff [mapping cylinder](cylinder-deformation.md)
has totally disconnected labels and path connected base with at least
two points. The complement of a singleton is path connected precisely
when the deleted point has height one.

## Proof

*At height one.* The slide to the base never passes through the
deleted point when started at any remaining point. Join the ends
of the resulting paths within the base.

*At lower heights.* If the deleted point is $q(t,s)$ with $t<1$,
choose a surviving point of the base. Any
[path from the top](cylinder-paths.md) $q(1,s)$ to that point
would pass through $q(t,s)$. $\blacksquare$
