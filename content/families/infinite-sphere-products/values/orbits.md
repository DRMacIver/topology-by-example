---
property: finitely-many-orbits
value: true
when: [plain]
status: lean
lean: TopologyByExample.InfiniteSphereProducts.orbits
lean_proof: "(TopologyByExample.InfiniteSphereProducts.orbits b o a).mpr h_plain"
---
All factors have finite triangulations. Subdivide to include the marked
coordinates as vertices. The stabiliser of a vertex acts transitively
inside each open simplex, by coning a fixed boundary from a chosen interior
point and extending by coning over cofaces. Products of these actions give
finitely many orbits on $Y$ and on the prism. For an arc, extend by the
identity and add the action by interval homeomorphisms fixing the ends. $\blacksquare$
