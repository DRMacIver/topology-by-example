---
property: simply-connected
value: true
when: [simple]
status: lean
lean: TopologyByExample.DoubleRay.Walk.simplyConnected
lean_proof: "by have := h_simple; exact TopologyByExample.DoubleRay.Walk.simplyConnected A"
---
The space is [path connected](path-connected.md) and the
[open cover by the pole-free part and the caps](../index.md)
identifies its fundamental group with the trivial group of $X$. $\blacksquare$
