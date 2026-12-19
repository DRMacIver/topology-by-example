---
property: finitely-many-orbits
value: false
when: [oscillating]
status: lean
lean: TopologyByExample.InfiniteSphereProducts.orbits
lean_proof: "fun h ↦ h_oscillating ((TopologyByExample.InfiniteSphereProducts.orbits b o a).mp h)"
---
The product and prism have no cut points, and deleting any one point of the
oscillating cylinder leaves a dense connected positive-height part. Thus
only the marked points are cut points. In the paired case, the punctured
cylinder at a cut point is the component missing the other cut point after
deletion. These components are permuted. In the single case the cut point
is fixed and the two components of its complement are permuted.
Consequently a homeomorphism taking a non-gluing point of a cylinder to
another in the same cylinder preserves its closure. Infinitely many of the
[cylinder's orbits](../../../spaces/oscillating-cylinder/finitely-many-orbits.md)
therefore remain distinct. $\blacksquare$
