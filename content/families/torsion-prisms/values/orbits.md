---
property: finitely-many-orbits
value: true
when: [plain]
status: lean
lean: TopologyByExample.TorsionPrisms.orbits
lean_proof: "(TopologyByExample.TorsionPrisms.orbits m o).mpr h_plain"
---
In either finite order complex, two points of the same open simplex
are carried to each other by a homeomorphism. Cone the boundary of
the simplex from the first point and send each radial segment linearly
to the corresponding segment from the second. Extend over successively
higher dimensional simplices by coning the maps already defined on
their boundaries, fixing all other simplices of the initial dimension.
One representative per open simplex suffices.

The [suspension $T$](../../../spaces/suspended-projective-plane/finitely-many-orbits.md)
has finitely many orbits and the
[plane $P$](../../../spaces/complex-projective-plane/homogeneous.md)
is homogeneous. Increasing homeomorphisms act transitively on the
interior of $I$, leaving just the two endpoints to consider. Now apply
the [product theorem for finitely many orbits](../../../theorems/product-finitely-many-orbits.md).
$\blacksquare$
