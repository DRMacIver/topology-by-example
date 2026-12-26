---
property: finitely-many-orbits
value: true
when: [plain]
status: lean
lean: TopologyByExample.CWZeroExtension.orbits
lean_proof: "(TopologyByExample.CWZeroExtension.orbits m s o).mpr h_plain"
---
For [$F$](../../../spaces/four-square-suspension-wedge/finitely-many-orbits.md)
and [$T$](../../../spaces/suspended-projective-plane/finitely-many-orbits.md),
the homeomorphisms fixing the joining vertex have finitely many orbits.
The same holds on each finite order complex. Given two points of an
open simplex, subdivide at each in turn. Map the first subdivision to
the second linearly on each smaller simplex, fixing the original
boundary. Extend over all cofaces by joining with the opposite faces.
This fixes every vertex and is the identity off the star.

Both $P$ and $D$ are connected manifolds of dimension at least two.
Their punctured spaces are path connected, since paths can be detoured
around the missing point in a ball. Move a point along such a path
using a finite chain of open coordinate balls missing $q$.
Inside a ball a homeomorphism fixing the boundary moves one interior
point to another by mapping the cones on the boundary linearly along
each ray. Thus two orbits suffice in each manifold.

The homeomorphisms on each summand fixing the vertex extend by the
identity on the other summands. Together these give only finitely many
orbits, so the full homeomorphism group does too. $\blacksquare$
