---
name: Joining finite cell structures with several top cells
kind: general
concerns: {properties: [cw-complex, t2]}
status: lean
lean: TopologyByExample.CWConnectedSum.cw_of_endpoints
---
## Statement

Let $X,Y$ be Hausdorff spaces obtained by attaching an $n$-cell
to closed subspaces $A,B$ respectively, with $n\ge2$. Give
$A,B$ finite cell decompositions with characteristic disks.
Assume that each attaching map lands in cells of dimension
less than $n$, and that some common direction of the two
disks maps to a vertex at each end. Then the
[cylinder construction](cw-connected-sum-decomposition.md)
gives a CW complex. There is no dimension bound on the other
cells of $A,B$.

## Proof

Retain the exterior cells and add the edge in the marked
direction and the $n$-cell parametrising the rest of the
open cylinder, as in the
[construction with lower-dimensional ends](cw-connected-sum-decomposition.md).
The boundary of the edge maps to the two chosen vertices.
The boundary of the $n$-cell maps into the edge and the
images of the two attaching maps. All these cells have
dimension less than $n$. The topology is the weak topology
because the finite disjoint union of all characteristic disks
maps continuously onto a Hausdorff space and is compact.
$\blacksquare$
