---
property: finitely-many-orbits
value: false
when: [oscillating]
status: lean
lean: TopologyByExample.AsphericalWedges.orbits
lean_proof: "fun h ↦ h_oscillating ((TopologyByExample.AsphericalWedges.orbits m o).mp h)"
---
The [cylinder $C$](../../../spaces/oscillating-cylinder/index.md)
stays connected on deleting any one point. Deleting a positive-height
point leaves the image of a square minus a point, since the attaching
map covers the base interval. Deleting a base point leaves the
connected positive-height part dense.

Suppose a homeomorphism $h$ of $Z$ takes one point of
$C\setminus\{p\}$ to another. Then $h(C)\setminus\{p\}$ is connected
and meets $C\setminus\{p\}$, which is open and closed in the punctured
wedge. Hence $h(C)\subseteq C$. Applying the same argument to $h^{-1}$
gives equality. All the
[infinitely many orbits of $C$](../../../spaces/oscillating-cylinder/finitely-many-orbits.md)
that miss $p$ therefore stay distinct in $Z$. $\blacksquare$
