---
property: p-space
value: false
status: lean
lean: TopologyByExample.RayPowers.not_p
lean_proof: 'TopologyByExample.RayPowers.not_p (I := I) (A := A)'
---
Choose $a<b$ and distinct indices $i_n$ for $n\in\mathbb N$.
The intersection of the open sets $\{x\mid x_{i_n}\ge b\}$
contains the constant point $b$. Each [basic neighbourhood](../results/cylinders.md)
of that point permits $a$ at some unrestricted $i_n$, so the
intersection is not open. $\blacksquare$
