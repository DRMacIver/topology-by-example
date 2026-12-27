---
property: torsion-free-homology
value: false
when: [torsion]
status: lean
lean: TopologyByExample.AsphericalWedges.free
lean_proof: "fun h ↦ h_torsion ((TopologyByExample.AsphericalWedges.free m o).mp h)"
---
The [comparison maps](../../../theorems/kan-thurston-finite-orders.md)
give $H_1(P;\mathbb Z)\cong\mathbb Z/2$ by the calculation for
[the plane](../../../spaces/real-projective-plane/trivial-first-homology.md)
and $H_2(T;\mathbb Z)\cong\mathbb Z/2$ by that for
[its suspension](../../../spaces/suspended-projective-plane/torsion-free-homology.md).
Whichever summand is added, collapsing all others retracts $Z$ onto
it. Thus the element of order two survives in $Z$. $\blacksquare$
