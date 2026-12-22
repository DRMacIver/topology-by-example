---
property: finitely-many-orbits
value: true
when: [plain]
status: lean
lean: TopologyByExample.CWSquarePrisms.orbits
lean_proof: "(TopologyByExample.CWSquarePrisms.orbits a o).mpr h_plain"
---
For each of $Q,K,D$, one representative per open simplex suffices.
Indeed, to move one interior point to another, cone the boundary of
the simplex from the two points and match corresponding radial
segments linearly. Fix all other simplices of that dimension or lower,
then extend over higher dimensional simplices in turn by coning the
boundary maps. This gives a homeomorphism of the finite complex.

Increasing homeomorphisms of $I$ act transitively on its interior,
so three representatives suffice for $I$. The
[product theorem for finitely many orbits](../../../theorems/product-finitely-many-orbits.md)
applies to all three prisms. $\blacksquare$
