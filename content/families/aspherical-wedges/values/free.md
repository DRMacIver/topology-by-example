---
property: torsion-free-homology
value: true
when: [bare]
status: lean
lean: TopologyByExample.AsphericalWedges.free
lean_proof: "(TopologyByExample.AsphericalWedges.free m o).mpr h_bare"
---
The [four-square complex](../../../spaces/four-square-complex/torsion-free-homology.md)
and the [suspended complex projective plane](../../../spaces/suspended-complex-projective-plane/torsion-free-homology.md)
have torsion-free integral homology. By the
[comparison maps](../../../theorems/kan-thurston-finite-orders.md),
so do $A$ and $B$. As in the [first homology calculation](first.md),
the positive homology groups of $F$ split as direct sums of those
of its five summands, and adding the cylinder preserves these groups.
In degree zero the group is infinite cyclic by
[path connectedness](connected.md). $\blacksquare$
