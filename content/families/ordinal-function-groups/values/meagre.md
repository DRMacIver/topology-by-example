---
property: second-category
value: false
status: lean
lean: TopologyByExample.OrdinalFunction.meagre
lean_proof: 'not_not.mpr (TopologyByExample.OrdinalFunction.meagre α G)'
---
Use the sets $J_i$ of functions with a large jump at $i$ from the
[$\pi$-base construction](../results/pi-base.md). For each
$n\in\mathbb N$ the union of $J_m$ over finite ordinals $m>n$
is open and dense, since every nonempty open set meets all but
finitely many of these $J_m$. The intersection over $n$ is empty by
[finiteness of large jumps](../results/jumps.md). The closed
nowhere dense complements therefore cover the group. $\blacksquare$
