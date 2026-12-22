---
property: finitely-many-orbits
value: true
when: [plain]
status: lean
lean: TopologyByExample.CWPerfect.orbits
lean_proof: "(TopologyByExample.CWPerfect.orbits odd torsion o hf).mpr h_plain"
---
Triangulate the [finite polyhedron](../index.md) $P$, subdividing
to make the attachment point a vertex if there is an arc. This can be
done by coning the boundary of the simplex containing the point in
its relative interior and extending the subdivision over its cofaces.
Include the attached arc as an edge.

Any two points in the relative interior of a simplex are related by
a homeomorphism fixing its boundary. Cone that boundary from one point
and carry each radial segment linearly to the corresponding segment
from the other. Extend over larger simplices in order of increasing
dimension by coning their boundary maps, keeping the other faces fixed.
The maps agree on common faces, so they give a homeomorphism of the
whole space. Each open simplex therefore lies in one orbit, and there
are only finitely many simplices. $\blacksquare$
