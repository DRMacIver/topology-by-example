---
property: finitely-many-orbits
value: false
when: [oscillating]
status: lean
lean: TopologyByExample.CWSquarePrisms.orbits
lean_proof: "fun h ↦ h_oscillating ((TopologyByExample.CWSquarePrisms.orbits a o).mp h)"
---
The gluing point is the unique *cut point*, a point whose removal
disconnects the space. Indeed, after deleting $(y,t)$ from the prism,
the remaining space is covered by the horizontal copies of $Y$ at
heights other than $t$ and the vertical intervals over $x\ne y$.
Both families are nonempty since $I$ and $Q$ each contain at least
two points. Each member is [connected](connected.md) and meets every member of the
other family. In the [oscillating cylinder](../../../spaces/oscillating-cylinder/index.md)
the positive-height rectangle remains path connected after at most
one deletion, by polygonal paths. It remains dense in the punctured
cylinder since the base map is onto. Thus each piece stays connected
after a deletion, and deleting their common point leaves exactly two
components.

Every homeomorphism fixes the cut point. If it sends one point of the
punctured cylinder to another, it preserves that component and its
closure, the full cylinder. The cylinder has
[infinitely many homeomorphism orbits](../../../spaces/oscillating-cylinder/finitely-many-orbits.md).
All but at most one meet the punctured cylinder, and points from
different such orbits remain inequivalent in the union. $\blacksquare$
