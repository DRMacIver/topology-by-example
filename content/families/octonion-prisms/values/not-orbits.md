---
property: finitely-many-orbits
value: false
when: [oscillating]
status: lean
lean: TopologyByExample.OctonionPrisms.orbits
lean_proof: "fun h ↦ h_oscillating ((TopologyByExample.OctonionPrisms.orbits circle o hf).mp h)"
---
The [prism and each individual cylinder have no cut points](hfpp.md).
It follows that the cut points are precisely the gluing points.

For one cylinder every homeomorphism fixes the gluing point.
Its deletion leaves two components. A homeomorphism carrying one
point of the punctured cylinder to another must preserve this
component. For two cylinders, deleting either gluing point leaves
the punctured cylinder there as the unique component missing the
other cut point. Thus homeomorphisms permute the two punctured
cylinders.

In either case a homeomorphism relating two points of the same
punctured cylinder preserves its closure, the entire cylinder.
The cylinder has [infinitely many homeomorphism orbits](../../../spaces/oscillating-cylinder/finitely-many-orbits.md),
and all but at most one meet the punctured cylinder. Points chosen
from distinct such orbits still lie in distinct orbits of the union. $\blacksquare$
