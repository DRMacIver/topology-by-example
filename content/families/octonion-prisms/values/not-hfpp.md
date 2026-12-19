---
property: homeomorphism-fixed-point-property
value: false
when: [symmetric]
status: lean
lean: TopologyByExample.OctonionPrisms.hfpp
lean_proof: "fun h ↦ h_symmetric ((TopologyByExample.OctonionPrisms.hfpp circle o hf).mp h)"
---
Use the [homeomorphism $r$ of $Y$](../index.md) to send
$(z,t)$ to $(r(z),1-t)$. This homeomorphism of $P$ moves every
point because $r$ does. It exchanges $(x,0)$ and $(y,1)$.
When two cylinders are attached, exchange them by the identity
in cylinder coordinates. These maps agree at the gluing points,
as do their inverses. They give a homeomorphism of the quotient
and also move every point outside the prism. $\blacksquare$
