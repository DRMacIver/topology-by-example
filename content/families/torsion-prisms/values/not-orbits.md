---
property: finitely-many-orbits
value: false
when: [oscillating]
status: lean
lean: TopologyByExample.TorsionPrisms.orbits
lean_proof: "fun h ↦ h_oscillating ((TopologyByExample.TorsionPrisms.orbits m o).mp h)"
---
The gluing point is the unique *cut point*, a point whose deletion
disconnects the space. Indeed, deleting $(y,t)$ from the prism leaves
the union of all $Y\times\{s\}$ with $s\ne t$ and all $\{x\}\times I$
with $x\ne y$. Both families are nonempty, their members are connected
and each member of one meets every member of the other. In the
[oscillating cylinder](../../../spaces/oscillating-cylinder/index.md)
the positive-height part is a rectangle $I\times(0,1]$. What remains
of it after one deletion is path connected by polygonal paths and
dense in the punctured cylinder, since the base map is onto. Thus each
piece stays connected after one deletion, and only deleting the gluing
point separates the two pieces.

Every homeomorphism fixes the cut point and permutes the two components
of its complement. If it sends a point of the punctured cylinder to
another such point it preserves that component and hence its closure,
the entire cylinder. The cylinder has
[infinitely many orbits](../../../spaces/oscillating-cylinder/finitely-many-orbits.md),
and all but at most one of them meet the punctured cylinder. Points from
different such orbits remain inequivalent in the union. $\blacksquare$
