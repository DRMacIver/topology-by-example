---
property: trivial-first-homology
value: true
when: [other]
status: lean
lean: TopologyByExample.AsphericalWedges.first
lean_proof: "(TopologyByExample.AsphericalWedges.first m o).mpr h_other"
---
The [four-square complex](../../../spaces/four-square-complex/simply-connected.md)
and the suspensions of the
[complex](../../../spaces/suspended-complex-projective-plane/simply-connected.md)
and [real](../../../spaces/suspended-projective-plane/simply-connected.md)
projective planes have trivial first homology by simple connectivity.
Their [replacements](../../../theorems/kan-thurston-finite-orders.md)
$A,B,T$ therefore have trivial first homology too.

At the joining vertex each open star contracts to that vertex with the
vertex fixed. The same holds for the union of the stars at each stage.
Thus the [direct sum formula](../../../theorems/wedge-positive-homology-sum.md)
gives trivial first homology on the wedge. Adding the cylinder leaves
the [homotopy type](aspherical.md) unchanged. $\blacksquare$
