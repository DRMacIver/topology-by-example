---
property: finitely-many-orbits
value: false
when: [oscillating]
status: lean
lean: TopologyByExample.CWPerfect.orbits
lean_proof: "fun h ↦ h_oscillating ((TopologyByExample.CWPerfect.orbits odd torsion o hf).mp h)"
---
The [prism and the separate cylinders have no cut points](hfpp.md).
Consequently the cut points of the union are exactly the one or two
gluing points.

With one cylinder, deleting the gluing point leaves the punctured
cylinder as one component. Any homeomorphism taking one point of
this component to another preserves the component and hence its
closure, the cylinder. With two cylinders, after deleting either gluing point
the punctured cylinder there is the unique component missing the
other cut point. A homeomorphism therefore permutes these two punctured
cylinders. Again a homeomorphism taking one point of a punctured cylinder
to another in the same cylinder preserves its closure.

In either case points in distinct
[homeomorphism orbits of one cylinder](../../../spaces/oscillating-cylinder/finitely-many-orbits.md)
away from the gluing point remain in distinct orbits in the union.
Removing one point leaves representatives of infinitely many such
orbits. $\blacksquare$
