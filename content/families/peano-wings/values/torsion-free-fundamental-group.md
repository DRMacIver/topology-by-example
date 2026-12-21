---
property: torsion-free-fundamental-group
value: true
when: [group-tf]
status: lean
lean: TopologyByExample.DoubleRay.Walk.torsionFreePiOne
lean_proof: "by have := h_group_tf; exact TopologyByExample.DoubleRay.Walk.torsionFreePiOne A"
---
By [van Kampen](../index.md) the fundamental group is isomorphic to
that of $X$, which is torsion-free. $\blacksquare$
