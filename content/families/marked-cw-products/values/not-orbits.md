---
property: finitely-many-orbits
value: false
when: [oscillating]
status: lean
lean: TopologyByExample.CWProducts.orbits
lean_proof: "fun h ↦ h_oscillating ((TopologyByExample.CWProducts.orbits m).mp h)"
---
Each gluing point is a cut point. There are no others, since the product,
prism and oscillating cylinder all stay connected on deleting one point.
For a single cylinder a homeomorphism carrying one point of the punctured
cylinder to another preserves that component of the punctured space.
For a pair, deleting one cut point singles out the punctured cylinder as the
component missing the other cut point. Thus the two punctured cylinders are permuted.
In either case a homeomorphism carrying a non-gluing point of a given
cylinder to another such point restricts to a homeomorphism of that cylinder
by taking closures. Its [infinitely many orbits](../../../spaces/oscillating-cylinder/finitely-many-orbits.md)
therefore give infinitely many in the union. $\blacksquare$
