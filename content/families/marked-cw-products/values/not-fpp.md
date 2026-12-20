---
property: fixed-point-property
value: false
when: [sphere]
status: lean
lean: TopologyByExample.CWProducts.fpp
lean_proof: "fun h ↦ by have := (TopologyByExample.CWProducts.fpp m).mp h; simp [h_sphere] at this"
---
Retract to the sphere factor, apply the antipodal map and include the sphere
back into the space. A fixed point would have to lie on that sphere. $\blacksquare$
