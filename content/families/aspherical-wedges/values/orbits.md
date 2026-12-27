---
property: finitely-many-orbits
value: true
when: [plain]
status: lean
lean: TopologyByExample.AsphericalWedges.orbits
lean_proof: "(TopologyByExample.AsphericalWedges.orbits m o).mpr h_plain"
---
Without the cylinder, $Z$ is a finite simplicial complex.
Take two points in the interior of the same simplex. For a vertex
there is nothing to prove. In higher dimension cone the boundary
to each point in turn, and map the first cone to the second by
matching points on corresponding segments at the same parameter.

This homeomorphism fixes the boundary. On every larger simplex
containing the given one, extend by the join with the identity on the
opposite face. These maps agree on overlaps and extend by the identity
on all remaining simplices. Thus one orbit representative per open
simplex suffices. $\blacksquare$
