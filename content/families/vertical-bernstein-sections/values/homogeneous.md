---
property: homogeneous
value: true
when: [controlled, stable]
status: lean
lean: TopologyByExample.VerticalBernstein.Managed.homogeneous
lean_proof: 'TopologyByExample.VerticalBernstein.Managed.homogeneous h_controlled h_stable'
---
Given $p,q\in Y_S$, use the [point requirement](../results/construction.md)
to send $p$ to $q$ by a vertical motion $g$ in the controlling group.
Its multiplier $c$ takes $z(p)$ to $z(q)$. Thus $cS=S$ by assumption,
and $g$ maps $X$ onto itself. Restrict $g$ to $Y_S$. $\blacksquare$
