---
property: finitely-many-orbits
value: true
when: [plain]
status: lean
lean: TopologyByExample.CWProducts.orbits
lean_proof: "(TopologyByExample.CWProducts.orbits m).mpr h_plain"
---
Each factor has a finite triangulation. In each factor subdivide to make the
marked coordinate a vertex. Within each open simplex, coning its boundary
from two different interior points gives a homeomorphism taking one to the
other and fixing the boundary. Extend successively across larger cofaces
by coning. The stabiliser of the vertex thus has finitely many orbits.
Product homeomorphisms give the conclusion for the prism and extend over
an attached arc, whose interior is transitive under endpoint-fixing reparametrisations. $\blacksquare$
