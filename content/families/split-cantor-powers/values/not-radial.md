---
property: radial
value: false
when: [uncountable]
status: lean
lean: TopologyByExample.MartinPower.split_no_radial
lean_proof: 'TopologyByExample.MartinPower.split_no_radial A I'
---
Choose $\aleph_1$ distinct coordinates and two points of $X$.
Use the points as binary values on the chosen coordinates and
keep the others constant. This embeds the
[Cantor cube of weight $\aleph_1$](../../../spaces/cantor-cube-omega-one/index.md)
since the cube is compact and the product is [Hausdorff](t2.md).
Radiality passes to subspaces by lifting a closure point and
using the same convergent transfinite sequence. But
[that cube is not radial](../../../spaces/cantor-cube-omega-one/radial.md). $\blacksquare$
