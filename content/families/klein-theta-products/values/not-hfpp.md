---
property: homeomorphism-fixed-point-property
value: false
when: [prism]
status: lean
lean: TopologyByExample.KleinTheta.hfpp
lean_proof: "fun h ↦ h_prism ((TopologyByExample.KleinTheta.hfpp o a).mp h)"
---
Cycle the three edges of the [theta graph](../../../spaces/theta-graph/index.md)
while interchanging the two vertices. This homeomorphism fixes no point.
Apply it in the graph coordinate and reflect the prism interval, keeping
the order complex coordinate fixed. This exchanges the two marked points
and extends by exchanging any attached cylinders. $\blacksquare$
